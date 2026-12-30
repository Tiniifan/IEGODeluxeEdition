shotwell <- "para_cp1521";
wiseman <- "para_cp1522";
haregrove <- "para_cp1523";
dapplegrey <- "para_cp1524";
wellington <- "para_cp1525";
whisp <- "para_cp1526";
everlast <- "para_cp1527";
dryhill <- "para_cp1528";
zephyr <- "para_cp1529";
roundhay <- "para_cp1530";
dwind <- "para_cp1531";

OPEN_CPU_BTL_FLAG <- function ( _flag )
{
    CMND_SET_GLOBAL_BIT_FLAG(_flag, 1);

    for( local i = 1650; i <= 1678; i++ )
    {
        if (!CMND_GET_GLOBAL_BIT_FLAG(i)) return;
    }

    CMND_SET_GLOBAL_BIT_FLAG(1679, 1);
};

InitBtl <- function ()
{

	// shotwell
    BtlSetSpecialMove(1, shotwell, 0, CMND_GET_HASH("whk0015a"), 5);
    BtlSetSpecialMove(1, shotwell, 1, CMND_GET_HASH("whk0027"), 4);
    BtlSetSpecialMove(1, shotwell, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, shotwell, 3, CMND_GET_HASH("whp0035"), 1);

    // wiseman
    BtlSetSpecialMove(1, wiseman, 0, CMND_GET_HASH("whd0055a"), 5);
    BtlSetSpecialMove(1, wiseman, 1, CMND_GET_HASH("whd0009a"), 5);
    BtlSetSpecialMove(1, wiseman, 2, CMND_GET_HASH("who0009a"), 4);
    BtlSetSpecialMove(1, wiseman, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, wiseman, 4, CMND_GET_HASH("whp0029"), 1);

    // haregrove
    BtlSetSpecialMove(1, haregrove, 0, CMND_GET_HASH("whd0009a"), 5);;
    BtlSetSpecialMove(1, haregrove, 1, CMND_GET_HASH("whd0034a"), 5);
    BtlSetSpecialMove(1, haregrove, 2, CMND_GET_HASH("who0052a"), 4);
    BtlSetSpecialMove(1, haregrove, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, haregrove, 4, CMND_GET_HASH("whp0032"), 1);

    // dapplegrey
    BtlSetSpecialMove(1, dapplegrey, 0, CMND_GET_HASH("whd0055a"), 5);
    BtlSetSpecialMove(1, dapplegrey, 1, CMND_GET_HASH("whd0034a"), 5);
    BtlSetSpecialMove(1, dapplegrey, 2, CMND_GET_HASH("who0055a"), 5);
    BtlSetSpecialMove(1, dapplegrey, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, dapplegrey, 4, CMND_GET_HASH("whp0029"), 1);

    // wellington
    BtlSetSpecialMove(1, wellington, 0, CMND_GET_HASH("whd0004a"), 4);
    BtlSetSpecialMove(1, wellington, 1, CMND_GET_HASH("whd0034a"), 5);
    BtlSetSpecialMove(1, wellington, 2, CMND_GET_HASH("who0055a"), 5);
    BtlSetSpecialMove(1, wellington, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, wellington, 4, CMND_GET_HASH("whp0034"), 1);

    // whisp
    BtlSetSpecialMove(1, whisp, 0, CMND_GET_HASH("who0020a"), 4);
    BtlSetSpecialMove(1, whisp, 1, CMND_GET_HASH("who0055a"), 5);
    BtlSetSpecialMove(1, whisp, 2, CMND_GET_HASH("whd0018a"), 5);
    BtlSetSpecialMove(1, whisp, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, whisp, 4, CMND_GET_HASH("whp0029"), 1);

    // everlast
    BtlSetSpecialMove(1, everlast, 0, CMND_GET_HASH("who0057a"), 4);
    BtlSetSpecialMove(1, everlast, 1, CMND_GET_HASH("who0055a"), 5);
    BtlSetSpecialMove(1, everlast, 2, CMND_GET_HASH("whd0018a"), 5);
    BtlSetSpecialMove(1, everlast, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, everlast, 4, CMND_GET_HASH("whp0029"), 1);

    // dryhill
    BtlSetSpecialMove(1, dryhill, 0, CMND_GET_HASH("who0055a"), 5);
    BtlSetSpecialMove(1, dryhill, 1, CMND_GET_HASH("who0006a"), 5);
    BtlSetSpecialMove(1, dryhill, 2, CMND_GET_HASH("whd0055a"), 5);
    BtlSetSpecialMove(1, dryhill, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, dryhill, 4, CMND_GET_HASH("whp0029"), 1);

    // zephyr
    BtlSetSpecialMove(1, zephyr, 0, CMND_GET_HASH("who0055a"), 5);
    BtlSetSpecialMove(1, zephyr, 1, CMND_GET_HASH("who0011a"), 5);
    BtlSetSpecialMove(1, zephyr, 2, CMND_GET_HASH("whd0055a"), 5);
    BtlSetSpecialMove(1, zephyr, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, zephyr, 4, CMND_GET_HASH("whp0029"), 1);

    // roundhay
    BtlSetSpecialMove(1, roundhay, 0, CMND_GET_HASH("whs0067a"), 4);
    BtlSetSpecialMove(1, roundhay, 1, CMND_GET_HASH("whs0108a"), 5);
    BtlSetSpecialMove(1, roundhay, 2, CMND_GET_HASH("who0002a"), 4);
    BtlSetSpecialMove(1, roundhay, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, roundhay, 4, CMND_GET_HASH("whp0029"), 1);

    // dwind
    BtlSetSpecialMove(1, dwind, 0, CMND_GET_HASH("whs0017a"), 5);
    BtlSetSpecialMove(1, dwind, 1, CMND_GET_HASH("whs0108a"), 5);
    BtlSetSpecialMove(1, dwind, 2, CMND_GET_HASH("who0002a"), 4);
    BtlSetSpecialMove(1, dwind, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, dwind, 4, CMND_GET_HASH("whp0029"), 1);


};

BtlSetting <- function () {

    GiveChronoStonesGalaxyUniform(0);
    if (CMND_GET_GLOBAL_BIT_FLAG(1750)) {
		SwapUniform(0);
	}
	GiveSpecialUniformToPlayer(0);

    BtlSetAvatarLevel(1, shotwell, 6);
    BtlSetAvatarLevel(1, haregrove, 6);

    BtlRemoveAvatar(1, wiseman);
    BtlRemoveAvatar(1, dryhill);
    BtlRemoveAvatar(1, zephyr);
    BtlRemoveAvatar(1, roundhay);
    BtlRemoveAvatar(1, wellington);

    BtlSetAvatar(1, whisp, CMND_GET_HASH("ck0068"), 6);
    BtlSetAvatar(1, dwind, CMND_GET_HASH("ck0076"), 6);

    CMND_TRAIN_RIVAL_PLAYER(shotwell, [90, 40, 40, 50, 36, 46, 110, 64], ["Catch", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(wiseman, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(haregrove, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(dapplegrey, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(wellington, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(whisp, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(everlast, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(dryhill, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(zephyr, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(roundhay, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(dwind, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);

};

ScBtlResult <- function () {
    local isWin = 0;
    isWin = CMND_BTL_GET_RESULT();
    if (isWin) { } else { }
};

CallMatchBeginMatch <- function () { };

CallMatchKickoffFirst <- function () { };

CallMatchEndResultFirst <- function () { };

CallMatchEndHalf <- function ( teamWin, id0, id1 ) { };

CallMatchKickoffSecond <- function () { };

CallMatchEndMatch <- function ( teamWin, id0, id1 ) { };
