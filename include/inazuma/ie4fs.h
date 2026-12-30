#ifndef IE4FS_H
#define IE4FS_H

#include <stdint.h>

#ifdef __cplusplus
extern "C" {
#endif

/**
 * @brief Mount name the SD card is registered under inside the game
 */
#define IE4_SD_MOUNT "dxsd:"

/** @brief Value returned by the path helpers when the result does not fit */
#define IE4_PATH_TOO_LONG 0xFFFFFFFFu

/** @brief Flags of ie4FsOpenFile and nn__fs__TryOpenFile */
#define IE4_FS_OPEN_READ   1
#define IE4_FS_OPEN_WRITE  2
#define IE4_FS_OPEN_CREATE 4

/**
 * @brief Memory offset of the fs:USER session handle opened by the game
 */
#define FS_SESSION_OFFSET 0x5B0520

/* ---- Game functions ---- */

/**
 * @brief Creates the archive object of a special archive
 * @param archive Output pointer to the created object, which holds the 64 bit FS
 * handle of the archive at offset 8
 * @param archiveId Archive to open, 9 for the SD card
 * @return int32_t Negative on failure
 */
int32_t nn__fs__CTR__MPCore__detail__OpenSpecialArchiveRaw(void **archive, uint32_t archiveId);

/**
 * @brief Binds a mount name to an archive object
 * @param name Mount name, colon included ("xxx:")
 * @param archive Object created by OpenSpecialArchiveRaw
 * @return int32_t Negative on failure
 */
int32_t nn__fs__CTR__MPCore__detail__RegisterArchive(const char *name, void *archive);

/**
 * @brief Opens a file of any mounted archive
 * @param file Output file object, its bit 0 is a flag
 * @param path UTF-16 path, mount name included
 * @param mode IE4_FS_OPEN_* flags
 * @return int32_t Negative on failure
 */
int32_t nn__fs__TryOpenFile(uint32_t *file, const uint16_t *path, uint32_t mode);

/**
 * @brief Closes a file object returned by nn__fs__TryOpenFile
 * @param file File object, with its bit 0 cleared
 */
void nn__fs__CloseFile(uint32_t file);

/**
 * @brief Reads a whole file, without decompressing it
 * @param path Path of the file, mount name included
 * @param out Output pointer to the buffer, to release with allocatorFree
 * @param size Output size of the file in bytes
 * @param handle Allocation handle, see initSaveFileHandle
 * @param mode Unknown, 0 works for a plain read
 * @return int 1 on success, 0 on failure
 */
int readWholeFile(const char *path, void **out, uint32_t *size, void *handle, uint32_t mode);

/**
 * @brief Writes a whole file, creating it and its parent folders when needed
 * @param path Path of the file, mount name included
 * @param data Data to write
 * @param size Size of the data in bytes
 * @param skipIfExists Whether to leave an existing file alone
 * @return int 1 on success, 0 on failure
 * @warning The game converts the path into a 64 character buffer
 */
int writeWholeFile(const char *path, const void *data, uint32_t size, uint32_t skipIfExists);

/* ---- Original nn::fs functions, reached through ie4fs_asm.s ---- */

/** @brief The game's nn::fs::MountSaveData, bypassing the hook */
int32_t ie4MountSaveDataOriginal(const char *name, uint32_t unk1, uint32_t unk2, uint32_t unk3);

/** @brief The game's nn::fs::CommitSaveData, bypassing the hook */
int32_t ie4CommitSaveDataOriginal(const char *name);

/** @brief The game's nn::fs::Unmount, bypassing the hook */
int32_t ie4UnmountArchiveOriginal(const char *name);

/* ---- System calls (ie4fs_asm.s) ---- */

int32_t svcSendSyncRequest(uint32_t handle);
int32_t svcCloseHandle(uint32_t handle);
void svcSleepThread(uint64_t nanoseconds);

/* ---- SD card ---- */

/**
 * @brief Mounts the SD card as IE4_SD_MOUNT on first use
 * @return int 1 if the SD card can be used, 0 if mounting it failed
 * @note Thread safe: concurrent callers wait for the first one to finish. The
 * outcome is final, a failed mount is not retried
 */
int ie4SdReady(void);

/**
 * @brief FS handle of the SD card archive, for the ie4Fs* functions below
 * @warning Only valid once ie4SdReady has returned 1
 */
uint64_t ie4SdArchive(void);

/* ---- Raw fs:USER requests ---- */

/**
 * @details Sent on the session the game already opened. They exist because the
 * game has no rename function. Paths are UTF-16 and relative to the archive root,
 * and every function returns a negative value on failure.
 */
int32_t ie4FsOpenFile(uint64_t archive, const uint16_t *path, uint32_t flags, uint32_t *file);
int32_t ie4FsDeleteFile(uint64_t archive, const uint16_t *path);
int32_t ie4FsRenameFile(uint64_t archive, const uint16_t *from, const uint16_t *to);
int32_t ie4FsWriteFile(uint32_t file, uint32_t offset, const void *data, uint32_t size);
void ie4FsCloseFile(uint32_t file);

/** @brief 1 if the file can be opened for reading, 0 otherwise */
int ie4FsFileExists(uint64_t archive, const uint16_t *path);

/* ---- Path helpers ---- */

/** @brief 1 if text starts with prefix, 0 otherwise */
int ie4StartsWith(const char *text, const char *prefix);

/**
 * @brief Appends an ASCII string to a path and terminates it
 * @param path Path to extend, which must have room for capacity + 1 characters
 * @param length Current length of the path, IE4_PATH_TOO_LONG is passed through
 * so that calls can be chained and checked once
 * @param capacity Maximum length of the path, terminator excluded
 * @param text String to append
 * @return uint32_t The new length, or IE4_PATH_TOO_LONG if it does not fit
 */
uint32_t ie4PathAppend(char *path, uint32_t length, uint32_t capacity, const char *text);

/** @brief Same as ie4PathAppend for a UTF-16 path */
uint32_t ie4PathAppend16(uint16_t *path, uint32_t length, uint32_t capacity, const char *text);

/* ---- Hooks ---- */

/**
 * @brief Replaces nn::fs::MountSaveData, which must not see IE4_SD_MOUNT
 * @note Hooked at 0x001D1300
 */
int32_t ie4MountSaveData(const char *name, uint32_t unk1, uint32_t unk2, uint32_t unk3);

/**
 * @brief Replaces nn::fs::CommitSaveData: the SD card has no journal to commit
 * @note Hooked at 0x001D1378
 */
int32_t ie4CommitSaveData(const char *name);

/**
 * @brief Replaces nn::fs::Unmount: the SD card is mounted once and stays mounted
 * @note Hooked at 0x0050FAA8
 */
int32_t ie4UnmountArchive(const char *name);

#ifdef __cplusplus
}
#endif

#endif // IE4FS_H
