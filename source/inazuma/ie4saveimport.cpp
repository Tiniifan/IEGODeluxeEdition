#include <stdint.h>
#include "../inazuma/ie4fs.h"
#include "../inazuma/ie4io.h"
#include "../inazuma/ie4save.h"
#include "../inazuma/ie4saveimport.h"
#include "../inazuma/ie4sdsave.h"
#include "../inazuma/ie4std.h"

/** @brief Size in characters of the buffers holding a path of the original save */
#define ORIGINAL_PATH_SIZE (sizeof(IE4_ORIGINAL_SAVE_MOUNT "/") + 16)

static const char *const IMPORTED_FILES[] = { IE4_SAVE_GAME_NAME, IE4_SAVE_HEAD_NAME };

#define IMPORTED_FILE_COUNT (sizeof(IMPORTED_FILES) / sizeof(IMPORTED_FILES[0]))

/** @brief Method reading a SaveHead from a decrypted payload */
typedef int (*ReadHeadMethod)(uint32_t *head, uint8_t *data, uint32_t size, uint8_t **cursor, uint32_t *unk);

/* ---- Import mark ---- */

static void buildMarkPath(uint16_t *path) {
    ie4PathAppend16(path, 0, sizeof(IE4_SAVE_IMPORT_MARK) - 1, IE4_SAVE_IMPORT_MARK);
}

static bool isImportDone(void) {
    uint16_t path[sizeof(IE4_SAVE_IMPORT_MARK)];

    buildMarkPath(path);
    return ie4FsFileExists(ie4SdArchive(), path);
}

static bool markImportDone(void) {
    uint16_t path[sizeof(IE4_SAVE_IMPORT_MARK)];
    uint32_t file;

    buildMarkPath(path);
    if (ie4FsOpenFile(ie4SdArchive(), path, IE4_FS_OPEN_WRITE | IE4_FS_OPEN_CREATE, &file) < 0) {
        return false;
    }

    ie4FsWriteFile(file, 0, "1", 1);
    ie4FsCloseFile(file);
    return true;
}

static void clearImportDone(void) {
    uint16_t path[sizeof(IE4_SAVE_IMPORT_MARK)];

    buildMarkPath(path);
    ie4FsDeleteFile(ie4SdArchive(), path);
}

/* ---- Original save ---- */

static bool mountOriginalSave(void) {
    return ie4MountSaveDataOriginal(IE4_ORIGINAL_SAVE_MOUNT, 0, 0, 0) >= 0;
}

static void unmountOriginalSave(void) {
    ie4UnmountArchiveOriginal(IE4_ORIGINAL_SAVE_MOUNT);
}

/** @brief Whether the original save, which must be mounted, holds this file */
static bool originalFileExists(const char *name) {
    uint16_t path[ORIGINAL_PATH_SIZE];
    uint32_t file = 0;
    uint32_t length = ie4PathAppend16(path, 0, ORIGINAL_PATH_SIZE - 1, IE4_ORIGINAL_SAVE_MOUNT "/");

    if (ie4PathAppend16(path, length, ORIGINAL_PATH_SIZE - 1, name) == IE4_PATH_TOO_LONG) {
        return false;
    }
    if (nn__fs__TryOpenFile(&file, path, IE4_FS_OPEN_READ) < 0) {
        return false;
    }

    if (file & ~1u) {
        nn__fs__CloseFile(file & ~1u);
    }
    return true;
}

/** @brief Copies one file of the original save, which must be mounted */
static bool copyOriginalFile(uint8_t *manager, const char *name) {
    char path[ORIGINAL_PATH_SIZE];
    unsigned int heap = (uint32_t)(manager + GAME_MANAGER_HEAP) & ~3u;
    uint32_t handle[4];
    uint32_t size = 0;
    uint32_t length = ie4PathAppend(path, 0, ORIGINAL_PATH_SIZE - 1, IE4_ORIGINAL_SAVE_MOUNT "/");
    void *data = 0;
    bool success;

    if (ie4PathAppend(path, length, ORIGINAL_PATH_SIZE - 1, name) == IE4_PATH_TOO_LONG) {
        return false;
    }

    initSaveFileHandle((int)handle, &heap);
    success = readWholeFile(path, &data, &size, handle, 0) != 0;
    clearSaveFileHandle((int)handle);
    if (!success || data == 0) {
        return false;
    }

    success = size > IE4_SAVE_FOOTER_SIZE && size <= IE4_SAVE_DATA_SIZE && ie4SdSaveWrite(name, data, size);
    allocatorFree((int *)(manager + GAME_MANAGER_HEAP), (uint32_t)data, 1);
    return success;
}

/* ---- Commands ---- */

static bool isImportAvailable(void) {
    bool available = true;
    uint32_t i;

    if (!ie4SdReady() || isImportDone()) {
        return false;
    }

    for (i = 0; i < IMPORTED_FILE_COUNT; i++) {
        if (ie4SdSaveExists(IMPORTED_FILES[i])) {
            return false;
        }
    }

    // Mounting fails when the original game has never been saved
    if (!mountOriginalSave()) {
        return false;
    }
    for (i = 0; available && i < IMPORTED_FILE_COUNT; i++) {
        available = originalFileExists(IMPORTED_FILES[i]);
    }
    unmountOriginalSave();

    return available;
}

static void rollbackImport(void) {
    uint32_t i;

    for (i = 0; i < IMPORTED_FILE_COUNT; i++) {
        ie4SdSaveDelete(IMPORTED_FILES[i]);
    }
    clearImportDone();
}

static bool copyOriginalSave(void) {
    uint8_t *manager = getGameManager();
    bool success = true;
    uint32_t i;

    if (manager == 0 || !isImportAvailable() || !mountOriginalSave()) {
        return false;
    }

    for (i = 0; success && i < IMPORTED_FILE_COUNT; i++) {
        success = copyOriginalFile(manager, IMPORTED_FILES[i]);
    }
    unmountOriginalSave();

    success = success && markImportDone();
    if (!success) {
        rollbackImport();
    }

    return success;
}

/** @brief Reads head.ie4 into memory, the way the title setup does (0x002856F0) */
static bool reloadHead(void) {
    uint8_t *manager = getGameManager();
    uint8_t *holder = *(uint8_t *volatile *)SAVE_HEAD_HOLDER_OFFSET;
    uint32_t *head = holder != 0 ? *(uint32_t **)(holder + 0x10) : 0;
    uint32_t handle[4];
    unsigned int heap;
    uint32_t unk = 0;
    unsigned int data = 0;
    int size = 0;
    bool success;

    if (manager == 0 || head == 0) {
        return false;
    }

    heap = (uint32_t)(manager + GAME_MANAGER_HEAP) & ~3u;
    initSaveFileHandle((int)handle, &heap);
    success = openSaveDataFile((int)manager, (char *)IE4_SAVE_HEAD_NAME, &data, &size, (char *)handle);
    clearSaveFileHandle((int)handle);
    if (!success || data == 0) {
        return false;
    }

    success = false;
    lockAllocator();
    if ((uint32_t)size > IE4_SAVE_FOOTER_SIZE) {
        uint8_t *payload = (uint8_t *)data;
        uint32_t payloadSize = (uint32_t)size - IE4_SAVE_FOOTER_SIZE;
        SaveFooter footer;
        uint32_t i;

        // Nothing guarantees that the footer is aligned
        for (i = 0; i < sizeof(footer); i++) {
            ((volatile uint8_t *)&footer)[i] = payload[payloadSize + i];
        }

        if (saveChecksumIsValid(footer.crc32, payload, payloadSize)
            && ie4SaveDecrypt(footer.seed, (char *)payload, payloadSize)) {
            uint8_t *cursor = payload;
            ReadHeadMethod readHead = ((ReadHeadMethod *)head[0])[3];

            success = readHead(head, payload, payloadSize, &cursor, &unk) != 0;
        }
    }
    unlockAllocator();

    allocatorFree((int *)(manager + GAME_MANAGER_HEAP), data, 1);
    return success;
}

/** @brief Returns the game manager with its save error bits cleared, or NULL */
static uint8_t *prepareManager(void) {
    uint8_t *manager = getGameManager();

    if (manager != 0) {
        *(uint32_t *)(manager + GAME_MANAGER_SAVE_ERRORS) &= ~3u;
    }

    return manager;
}

static bool runCommand(uint32_t command) {
    uint8_t *manager;

    switch (command) {
        case SAVE_IMPORT_AVAILABLE:
            return isImportAvailable();
        case SAVE_IMPORT_COPY:
            return copyOriginalSave();
        case SAVE_IMPORT_LOAD:
            manager = prepareManager();
            return manager != 0 && startLoadGame(manager) != 0;
        case SAVE_IMPORT_SAVE:
            manager = prepareManager();
            return manager != 0 && startSaveGame(manager, 1) != 0;
        case SAVE_IMPORT_RELOAD_HEAD:
            return reloadHead();
        case SAVE_IMPORT_ROLLBACK:
            rollbackImport();
            return true;
    }

    return false;
}

int ie4TitleCommand(void *context, void *result, void *vm, void *args, uint32_t argc, uint32_t command) {
    if (command < SAVE_IMPORT_AVAILABLE || command > SAVE_IMPORT_ROLLBACK) {
        return ie4TitleCommandOriginal(context, result, vm, args, argc, command);
    }

    setMenuIntResult(result, runCommand(command));
    return 1;
}
