#include <stdint.h>
#include "../inazuma/ie4fs.h"
#include "../inazuma/ie4save.h"
#include "../inazuma/ie4sdsave.h"

/** @brief Longest path the game can convert to UTF-16, terminator excluded */
#define GAME_PATH_MAX 63

/** @brief Size in characters of the buffers holding a path of the save folder */
#define SAVE_PATH_SIZE (sizeof(IE4_SD_SAVE_DIR "/") + 40)

static const char *const SAVE_FILES[] = { IE4_SAVE_GAME_NAME, IE4_SAVE_HEAD_NAME };

static uint32_t g_recovered = 0;

static bool isSdSave(const SaveObject *object) {
    return ie4StartsWith(object->prefix, IE4_SD_SAVE_PREFIX);
}

/** @brief Builds "/iegodx/saves/<name><suffix>", false if it is too long */
static bool buildSavePath(uint16_t *path, const char *name, const char *suffix) {
    uint32_t length = ie4PathAppend16(path, 0, SAVE_PATH_SIZE - 1, IE4_SD_SAVE_DIR "/");

    length = ie4PathAppend16(path, length, SAVE_PATH_SIZE - 1, name);
    length = ie4PathAppend16(path, length, SAVE_PATH_SIZE - 1, suffix);
    return length != IE4_PATH_TOO_LONG;
}

/**
 * @brief Finishes or discards the writes a power cut interrupted
 * @details A write fills the temporary file, deletes the final one, then renames
 * the temporary file. So a temporary file found alone is complete and only has to
 * be renamed, whereas one found next to the final file may be partial.
 */
static void recoverSaves(void) {
    uint16_t temporary[SAVE_PATH_SIZE];
    uint16_t final[SAVE_PATH_SIZE];
    uint64_t sd = ie4SdArchive();
    uint32_t i;

    for (i = 0; i < sizeof(SAVE_FILES) / sizeof(SAVE_FILES[0]); i++) {
        if (!buildSavePath(temporary, SAVE_FILES[i], ".tmp") || !buildSavePath(final, SAVE_FILES[i], "")) {
            continue;
        }
        if (!ie4FsFileExists(sd, temporary)) {
            continue;
        }

        if (ie4FsFileExists(sd, final)) {
            ie4FsDeleteFile(sd, temporary);
        } else {
            ie4FsRenameFile(sd, temporary, final);
        }
    }
}

/** @brief Leaves the object in the state a successful retail mount does */
static int mountSdSave(SaveObject *object) {
    object->formatCurrent[0] = 0;
    object->formatCurrent[1] = 0;
    object->state &= ~SAVE_STATE_FORMAT_DIFFERS;

    if (!ie4SdReady()) {
        return 0;
    }

    if (!__atomic_exchange_n(&g_recovered, 1, __ATOMIC_ACQ_REL)) {
        recoverSaves();
    }

    // The SD card has no format info: report the expected one, otherwise the game
    // asks to format the save data
    object->formatCurrent[0] = object->formatExpected[0];
    object->formatCurrent[1] = object->formatExpected[1];

    if (object->flags & SAVE_FLAG_PREFIX) {
        object->flags |= SAVE_FLAG_MOUNTED;
    }

    return 1;
}

int ie4SdSaveWrite(const char *name, const void *data, uint32_t size) {
    char path[GAME_PATH_MAX + 1];
    uint16_t temporary[SAVE_PATH_SIZE];
    uint16_t final[SAVE_PATH_SIZE];
    uint32_t length;
    uint64_t sd;

    if (name == 0 || !ie4SdReady()) {
        return 0;
    }

    length = ie4PathAppend(path, 0, GAME_PATH_MAX, IE4_SD_SAVE_PREFIX);
    length = ie4PathAppend(path, length, GAME_PATH_MAX, name);
    length = ie4PathAppend(path, length, GAME_PATH_MAX, ".tmp");
    if (length == IE4_PATH_TOO_LONG || !buildSavePath(temporary, name, ".tmp") || !buildSavePath(final, name, "")) {
        return 0;
    }

    // Opening a file does not truncate it, so clear any interrupted write first
    sd = ie4SdArchive();
    ie4FsDeleteFile(sd, temporary);
    if (!writeWholeFile(path, data, size, 0)) {
        ie4FsDeleteFile(sd, temporary);
        return 0;
    }

    // Deleting fails when there is no previous file, which is fine. Should it fail
    // for any other reason, the rename fails too
    ie4FsDeleteFile(sd, final);
    return ie4FsRenameFile(sd, temporary, final) >= 0;
}

void ie4SdSaveDelete(const char *name) {
    uint16_t path[SAVE_PATH_SIZE];
    uint64_t sd = ie4SdArchive();

    if (!ie4SdReady()) {
        return;
    }

    if (buildSavePath(path, name, "")) {
        ie4FsDeleteFile(sd, path);
    }
    if (buildSavePath(path, name, ".tmp")) {
        ie4FsDeleteFile(sd, path);
    }
}

int ie4SdSaveExists(const char *name) {
    uint16_t path[SAVE_PATH_SIZE];

    return ie4SdReady() && buildSavePath(path, name, "") && ie4FsFileExists(ie4SdArchive(), path);
}

/* ---- Hooks ---- */

int ie4SaveObjectInit(SaveObject *object, const char *prefix, uint64_t formatInfo) {
    int result = saveObjectInit(object, prefix, formatInfo);

    // saveObjectInit refuses a prefix with a folder, so it is set afterwards
    if (result && prefix != 0 && ie4StartsWith(prefix, "data:")) {
        ie4PathAppend(object->prefix, 0, sizeof(object->prefix) - 1, IE4_SD_SAVE_PREFIX);
    }

    return result;
}

int ie4SaveObjectMount(SaveObject *object, int formatIfNeeded) {
    if (!isSdSave(object)) {
        return ie4SaveObjectMountOriginal(object, formatIfNeeded);
    }

    return mountSdSave(object);
}

int ie4SaveObjectFormat(SaveObject *object) {
    if (!isSdSave(object)) {
        return ie4SaveObjectFormatOriginal(object);
    }

    object->state &= ~SAVE_STATE_NEEDS_FORMAT;
    return mountSdSave(object);
}

int ie4SaveObjectWrite(SaveObject *object, const char *name, const void *data, uint32_t size, int commit) {
    if (!isSdSave(object)) {
        return ie4SaveObjectWriteOriginal(object, name, data, size, commit);
    }

    if ((object->state & SAVE_STATE_BUSY) || !(object->flags & SAVE_FLAG_MOUNTED)) {
        return 0;
    }

    // Nothing to commit on the SD card
    return ie4SdSaveWrite(name, data, size);
}
