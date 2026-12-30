#ifndef IE4SAVEIMPORT_H
#define IE4SAVEIMPORT_H

#include <stdint.h>

#ifdef __cplusplus
extern "C" {
#endif

/**
 * @brief Commands added to sub2010 of the title menu, used by new_title.xq
 * @details They import, once, the save of the original game into the save folder
 * of the mod (IE4_SD_SAVE_DIR). The original save is only ever read.
 *
 * | Command       | Effect                                                        |
 * |---------------|---------------------------------------------------------------|
 * | sub2010(9100) | 1 if an import is possible, see SAVE_IMPORT_AVAILABLE         |
 * | sub2010(9101) | Copies game.ie4 and head.ie4 to the SD card                   |
 * | sub2010(9102) | Queues the game's own load of game.ie4                        |
 * | sub2010(9103) | Queues the game's own save of game.ie4 and head.ie4           |
 * | sub2010(9104) | Reloads head.ie4, so that sub2010(4) sees the imported save   |
 * | sub2010(9105) | Undoes 9101                                                   |
 *
 * @note 9102 and 9103 are asynchronous: wait with sub2010(6), then check the
 * outcome with sub2010(7)
 */
enum SaveImportCommand {
    /** @brief No save on the SD card, no import done yet and an original save exists */
    SAVE_IMPORT_AVAILABLE = 9100,
    SAVE_IMPORT_COPY = 9101,
    SAVE_IMPORT_LOAD = 9102,
    SAVE_IMPORT_SAVE = 9103,
    SAVE_IMPORT_RELOAD_HEAD = 9104,
    SAVE_IMPORT_ROLLBACK = 9105
};

/** @brief Mount name of the original game's save data */
#define IE4_ORIGINAL_SAVE_MOUNT "data:"

/** @brief File of the SD card whose presence means the import has been done */
#define IE4_SAVE_IMPORT_MARK "/iegodx/import.done"

/** @brief Size in bytes of the save data, which no save file can exceed */
#define IE4_SAVE_DATA_SIZE 0x80000

/** @brief Offset of the heap of the game manager */
#define GAME_MANAGER_HEAP 200

/**
 * @brief Offset of the save error bits of the game manager
 * @details Bit 0: the load or save failed, bit 1: the data is broken
 */
#define GAME_MANAGER_SAVE_ERRORS 0x12180

/**
 * @brief Memory offset of the pointer to the holder of the head.ie4 object
 * @details The object is at offset 0x10 of the holder, and the method reading it
 * from a decrypted payload is the fourth of its virtual table.
 */
#define SAVE_HEAD_HOLDER_OFFSET 0x5B09A8

/* ---- Game functions ---- */

/** @brief Returns the game manager, the context of every save operation */
uint8_t *getGameManager(void);

/** @brief Queues the asynchronous load of game.ie4, 0 on failure */
int startLoadGame(uint8_t *manager);

/**
 * @brief Queues the asynchronous save of game.ie4 and head.ie4, 0 on failure
 * @param manager Game manager
 * @param unk Unknown, every save made from the game's menus passes 1
 */
int startSaveGame(uint8_t *manager, int unk);

/** @brief Checks the CRC32 of a save payload, 0 on mismatch */
int saveChecksumIsValid(uint32_t crc32, const void *data, uint32_t size);

/** @brief Releases a handle set up by initSaveFileHandle */
void clearSaveFileHandle(int handle);

/** @brief Stores an integer as the result of a menu script function */
int setMenuIntResult(void *result, int value);

/* ---- Hook ---- */

/** @brief The game's sub2010 of the title menu (ie4saveimport_asm.s) */
int ie4TitleCommandOriginal(void *context, void *result, void *vm, void *args, uint32_t argc, uint32_t command);

/**
 * @brief Adds the SaveImportCommand commands to sub2010 of the title menu
 * @note Hooked at 0x00279E28
 */
int ie4TitleCommand(void *context, void *result, void *vm, void *args, uint32_t argc, uint32_t command);

#ifdef __cplusplus
}
#endif

#endif // IE4SAVEIMPORT_H
