#ifndef IE4SDSAVE_H
#define IE4SDSAVE_H

#include <stdint.h>
#include "ie4fs.h"

#ifdef __cplusplus
extern "C" {
#endif

/**
 * @brief Folder of the SD card holding the save files of the mod
 * @details The game keeps a single SaveObject, whose methods mount, format, write
 * and commit the save data designated by its prefix, "data:/" in retail. The mod
 * gives it IE4_SD_SAVE_PREFIX instead and replaces the methods that would touch
 * the real save data, so the save of the original game is never written to.
 */
#define IE4_SD_SAVE_DIR "/iegodx/saves"

/** @brief Prefix given to the SaveObject in place of "data:/" */
#define IE4_SD_SAVE_PREFIX IE4_SD_MOUNT IE4_SD_SAVE_DIR "/"

/** @brief SaveObject::flags: the prefix is set */
#define SAVE_FLAG_PREFIX 1
/** @brief SaveObject::flags: the save data is mounted */
#define SAVE_FLAG_MOUNTED 2

/** @brief SaveObject::state: an operation is running */
#define SAVE_STATE_BUSY 1
/** @brief SaveObject::state: the save data has to be formatted */
#define SAVE_STATE_NEEDS_FORMAT 2
/** @brief SaveObject::state: the format info is not the one the game expects */
#define SAVE_STATE_FORMAT_DIFFERS 4

/**
 * @brief The object the game goes through for every save data access
 */
typedef struct
{
    /** @brief Virtual table */
    uint32_t vtable;
    /** @brief Prefix of the save files, "data:/" in retail */
    char prefix[128];
    /** @brief SAVE_FLAG_* bits */
    uint8_t flags;
    uint8_t Unk1[3];
    /** @brief Format info read from the mounted save data */
    uint32_t formatCurrent[2];
    /** @brief Format info the game expects */
    uint32_t formatExpected[2];
    /** @brief SAVE_STATE_* bits */
    uint8_t state;
} SaveObject;

/**
 * @brief The game's initialisation of a SaveObject
 * @param object Object to initialise
 * @param prefix Prefix of the save files, only "xxx:/" is accepted
 * @param formatInfo Format info the save data is expected to have
 * @return int 1 on success, 0 on failure
 */
int saveObjectInit(SaveObject *object, const char *prefix, uint64_t formatInfo);

/* ---- Original methods, reached through ie4sdsave_asm.s ---- */

int ie4SaveObjectMountOriginal(SaveObject *object, int formatIfNeeded);
int ie4SaveObjectFormatOriginal(SaveObject *object);
int ie4SaveObjectWriteOriginal(SaveObject *object, const char *name, const void *data, uint32_t size, int commit);

/* ---- Save files on the SD card ---- */

/**
 * @brief Writes a save file of the SD card so that a power cut cannot corrupt it
 * @param name Name of the file, e.g. IE4_SAVE_GAME_NAME
 * @param data Content of the file
 * @param size Size of the content in bytes
 * @return int 1 on success, 0 on failure
 * @details The content goes to `<name>.tmp`, which then takes the place of the
 * previous file. See recoverSaves for what happens after an interruption.
 */
int ie4SdSaveWrite(const char *name, const void *data, uint32_t size);

/** @brief Deletes a save file of the SD card, along with its temporary file */
void ie4SdSaveDelete(const char *name);

/** @brief 1 if the SD card holds this save file, 0 otherwise */
int ie4SdSaveExists(const char *name);

/* ---- Hooks ---- */

/**
 * @brief Sends the game's SaveObject to the SD card
 * @note Replaces the call to saveObjectInit made at 0x0051F688
 */
int ie4SaveObjectInit(SaveObject *object, const char *prefix, uint64_t formatInfo);

/**
 * @brief Mounts the save data, which never needs formatting on the SD card
 * @note Hooked at 0x00478CC4
 */
int ie4SaveObjectMount(SaveObject *object, int formatIfNeeded);

/**
 * @brief Only mounts the SD card: formatting would wipe the original save
 * @note Hooked at 0x00478E54
 */
int ie4SaveObjectFormat(SaveObject *object);

/**
 * @brief Writes one save file
 * @note Hooked at 0x0049C194
 */
int ie4SaveObjectWrite(SaveObject *object, const char *name, const void *data, uint32_t size, int commit);

#ifdef __cplusplus
}
#endif

#endif // IE4SDSAVE_H
