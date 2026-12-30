#include <stdint.h>
#include "../inazuma/ie4fs.h"

/** @brief Identifier of the SD card archive */
#define ARCHIVE_SDMC 9

/** @brief Result of a mount that found nothing, as nn::fs reports it */
#define RESULT_NOT_FOUND 0xC8804478

/* Request headers of the fs:USER service, same layouts as libctru */
#define FSUSER_OPEN_FILE   0x080201C2
#define FSUSER_DELETE_FILE 0x08040142
#define FSUSER_RENAME_FILE 0x08050244
#define FSFILE_WRITE       0x08030102
#define FSFILE_CLOSE       0x08080000

#define PATH_UTF16       4
#define WRITE_FLUSH      1
#define DESC_STATIC(size, id) (((size) << 14) | ((id) << 10) | 2)
/** @brief Descriptor of a buffer the service reads */
#define DESC_INPUT(size) (((size) << 4) | 0xA)

enum {
    SD_NOT_MOUNTED,
    SD_MOUNTING,
    SD_READY,
    SD_FAILED
};

static uint32_t g_sdState = SD_NOT_MOUNTED;
static uint64_t g_sdArchive = 0;

/* ---- SD card ---- */

static bool mountSd(void) {
    void *archive = 0;

    if (nn__fs__CTR__MPCore__detail__OpenSpecialArchiveRaw(&archive, ARCHIVE_SDMC) < 0 || archive == 0) {
        return false;
    }

    if (nn__fs__CTR__MPCore__detail__RegisterArchive(IE4_SD_MOUNT, archive) < 0) {
        // Release the object the way nn::fs::Unmount does
        uint32_t vtable = *(uint32_t *)archive;
        (*(void (**)(void *))(vtable + 0x28))(archive);
        return false;
    }

    g_sdArchive = ((uint32_t *)archive)[2] | (uint64_t)((uint32_t *)archive)[3] << 32;
    return true;
}

int ie4SdReady(void) {
    uint32_t expected = SD_NOT_MOUNTED;
    uint32_t state = __atomic_load_n(&g_sdState, __ATOMIC_ACQUIRE);

    if (state == SD_READY) {
        return 1;
    }
    if (state == SD_FAILED) {
        return 0;
    }

    // The first caller mounts the card, the others wait for the outcome
    if (__atomic_compare_exchange_n(&g_sdState, &expected, SD_MOUNTING, false, __ATOMIC_ACQ_REL, __ATOMIC_ACQUIRE)) {
        state = mountSd() ? SD_READY : SD_FAILED;
        __atomic_store_n(&g_sdState, state, __ATOMIC_RELEASE);
        return state == SD_READY;
    }

    while ((state = __atomic_load_n(&g_sdState, __ATOMIC_ACQUIRE)) == SD_MOUNTING) {
        svcSleepThread(1000000);
    }

    return state == SD_READY;
}

uint64_t ie4SdArchive(void) {
    return g_sdArchive;
}

/* ---- Raw fs:USER requests ---- */

/** @brief Command buffer of the calling thread, 0x80 bytes into its TLS */
static uint32_t *commandBuffer(void) {
    uint32_t tls;

    __asm__ volatile("mrc p15, 0, %0, c13, c0, 3" : "=r"(tls));
    return (uint32_t *)(tls + 0x80);
}

static uint32_t fsSession(void) {
    return *(volatile uint32_t *)FS_SESSION_OFFSET;
}

static int32_t sendRequest(uint32_t handle) {
    int32_t result = svcSendSyncRequest(handle);

    return result < 0 ? result : (int32_t)commandBuffer()[1];
}

/** @brief Size in bytes of a UTF-16 path, terminator included */
static uint32_t pathSize(const uint16_t *path) {
    uint32_t length = 0;

    while (path[length]) {
        length++;
    }

    return (length + 1) * 2;
}

int32_t ie4FsOpenFile(uint64_t archive, const uint16_t *path, uint32_t flags, uint32_t *file) {
    uint32_t *command = commandBuffer();
    uint32_t size = pathSize(path);
    int32_t result;

    command[0] = FSUSER_OPEN_FILE;
    command[1] = 0;
    command[2] = (uint32_t)archive;
    command[3] = (uint32_t)(archive >> 32);
    command[4] = PATH_UTF16;
    command[5] = size;
    command[6] = flags;
    command[7] = 0;
    command[8] = DESC_STATIC(size, 0);
    command[9] = (uint32_t)path;
    result = sendRequest(fsSession());
    *file = result < 0 ? 0 : commandBuffer()[3];
    return result;
}

int32_t ie4FsDeleteFile(uint64_t archive, const uint16_t *path) {
    uint32_t *command = commandBuffer();
    uint32_t size = pathSize(path);

    command[0] = FSUSER_DELETE_FILE;
    command[1] = 0;
    command[2] = (uint32_t)archive;
    command[3] = (uint32_t)(archive >> 32);
    command[4] = PATH_UTF16;
    command[5] = size;
    command[6] = DESC_STATIC(size, 0);
    command[7] = (uint32_t)path;
    return sendRequest(fsSession());
}

int32_t ie4FsRenameFile(uint64_t archive, const uint16_t *from, const uint16_t *to) {
    uint32_t *command = commandBuffer();
    uint32_t fromSize = pathSize(from);
    uint32_t toSize = pathSize(to);

    command[0] = FSUSER_RENAME_FILE;
    command[1] = 0;
    command[2] = (uint32_t)archive;
    command[3] = (uint32_t)(archive >> 32);
    command[4] = PATH_UTF16;
    command[5] = fromSize;
    command[6] = (uint32_t)archive;
    command[7] = (uint32_t)(archive >> 32);
    command[8] = PATH_UTF16;
    command[9] = toSize;
    command[10] = DESC_STATIC(fromSize, 1);
    command[11] = (uint32_t)from;
    command[12] = DESC_STATIC(toSize, 2);
    command[13] = (uint32_t)to;
    return sendRequest(fsSession());
}

int32_t ie4FsWriteFile(uint32_t file, uint32_t offset, const void *data, uint32_t size) {
    uint32_t *command = commandBuffer();
    int32_t result;

    command[0] = FSFILE_WRITE;
    command[1] = offset;
    command[2] = 0;
    command[3] = size;
    command[4] = WRITE_FLUSH;
    command[5] = DESC_INPUT(size);
    command[6] = (uint32_t)data;
    result = sendRequest(file);
    if (result < 0) {
        return result;
    }

    return commandBuffer()[2] == size ? 0 : -1;
}

void ie4FsCloseFile(uint32_t file) {
    commandBuffer()[0] = FSFILE_CLOSE;
    sendRequest(file);
    svcCloseHandle(file);
}

int ie4FsFileExists(uint64_t archive, const uint16_t *path) {
    uint32_t file;

    if (ie4FsOpenFile(archive, path, IE4_FS_OPEN_READ, &file) < 0) {
        return 0;
    }

    ie4FsCloseFile(file);
    return 1;
}

/* ---- Path helpers ---- */

int ie4StartsWith(const char *text, const char *prefix) {
    for (; *prefix; text++, prefix++) {
        if (*text != *prefix) {
            return 0;
        }
    }

    return 1;
}

__attribute__((optimize("no-tree-loop-distribute-patterns")))
uint32_t ie4PathAppend(char *path, uint32_t length, uint32_t capacity, const char *text) {
    if (length == IE4_PATH_TOO_LONG) {
        return IE4_PATH_TOO_LONG;
    }

    for (; *text; text++) {
        if (length >= capacity) {
            return IE4_PATH_TOO_LONG;
        }
        path[length++] = *text;
    }

    path[length] = 0;
    return length;
}

__attribute__((optimize("no-tree-loop-distribute-patterns")))
uint32_t ie4PathAppend16(uint16_t *path, uint32_t length, uint32_t capacity, const char *text) {
    if (length == IE4_PATH_TOO_LONG) {
        return IE4_PATH_TOO_LONG;
    }

    for (; *text; text++) {
        if (length >= capacity) {
            return IE4_PATH_TOO_LONG;
        }
        path[length++] = (uint8_t)*text;
    }

    path[length] = 0;
    return length;
}

/* ---- Hooks ---- */

static bool isSdMount(const char *name) {
    return name != 0 && ie4StartsWith(name, IE4_SD_MOUNT);
}

int32_t ie4MountSaveData(const char *name, uint32_t unk1, uint32_t unk2, uint32_t unk3) {
    if (isSdMount(name)) {
        return ie4SdReady() ? 0 : (int32_t)RESULT_NOT_FOUND;
    }

    return ie4MountSaveDataOriginal(name, unk1, unk2, unk3);
}

int32_t ie4CommitSaveData(const char *name) {
    if (isSdMount(name)) {
        return 0;
    }

    return ie4CommitSaveDataOriginal(name);
}

int32_t ie4UnmountArchive(const char *name) {
    if (isSdMount(name)) {
        return 0;
    }

    return ie4UnmountArchiveOriginal(name);
}
