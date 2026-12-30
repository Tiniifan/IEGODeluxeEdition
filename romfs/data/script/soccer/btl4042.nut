nastion <- "para_cp1532";
loper <- "para_cp1533";
saflowe <- "para_cp1535";
gobby <- "para_cp1536";
alldark <- "para_cp1537";
fitzroy <- "para_cp1539";
forge <- "para_cp1542";
shotwell <- "para_cp1521";
wiseman <- "para_cp1522";
haregrove <- "para_cp1523";
wellington <- "para_cp1525";
whisp <- "para_cp1526";
dryhill <- "para_cp1528";
zephyr <- "para_cp1529";
dwind <- "para_cp1531";
damien <- "para_cp1520"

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

	// nastion
    BtlSetSpecialMove(1, nastion, 0, CMND_GET_HASH("whk0017a"), 5);
    BtlSetSpecialMove(1, nastion, 1, CMND_GET_HASH("whk0011a"), 5);
    BtlSetSpecialMove(1, nastion, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, nastion, 3, CMND_GET_HASH("whp0029"), 1);

    // loper
    BtlSetSpecialMove(1, loper, 0, CMND_GET_HASH("whd0021a"), 5);
    BtlSetSpecialMove(1, loper, 1, CMND_GET_HASH("whd0070a"), 4);
    BtlSetSpecialMove(1, loper, 2, CMND_GET_HASH("who0012a"), 5);
    BtlSetSpecialMove(1, loper, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, loper, 4, CMND_GET_HASH("whp0029"), 1);

    // saflowe
    BtlSetSpecialMove(1, saflowe, 0, CMND_GET_HASH("whd0035a"), 5);
    BtlSetSpecialMove(1, saflowe, 1, CMND_GET_HASH("whd0070a"), 4);
    BtlSetSpecialMove(1, saflowe, 2, CMND_GET_HASH("who0012a"), 5);
    BtlSetSpecialMove(1, saflowe, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, saflowe, 4, CMND_GET_HASH("whp0029"), 1);

    // gobby
    BtlSetSpecialMove(1, gobby, 0, CMND_GET_HASH("whd0021a"), 5);
    BtlSetSpecialMove(1, gobby, 1, CMND_GET_HASH("whd0011a"), 4);
    BtlSetSpecialMove(1, gobby, 2, CMND_GET_HASH("who0012a"), 5);
    BtlSetSpecialMove(1, gobby, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, gobby, 4, CMND_GET_HASH("whp0029"), 1);

    // alldark
    BtlSetSpecialMove(1, alldark, 0, CMND_GET_HASH("who0035a"), 4);
    BtlSetSpecialMove(1, alldark, 1, CMND_GET_HASH("who0012a"), 5);
    BtlSetSpecialMove(1, alldark, 2, CMND_GET_HASH("whd0011a"), 4);
    BtlSetSpecialMove(1, alldark, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, alldark, 4, CMND_GET_HASH("whp0029"), 1);

    // fitzroy
    BtlSetSpecialMove(1, fitzroy, 0, CMND_GET_HASH("who0020a"), 4);
    BtlSetSpecialMove(1, fitzroy, 1, CMND_GET_HASH("who0012a"), 5);
    BtlSetSpecialMove(1, fitzroy, 2, CMND_GET_HASH("whd0070a"), 4);
    BtlSetSpecialMove(1, fitzroy, 3, CMND_GET_HASH("whp0036"), 1);
    BtlSetSpecialMove(1, fitzroy, 4, CMND_GET_HASH("whp0037"), 1);

    // forge
    BtlSetSpecialMove(1, forge, 0, CMND_GET_HASH("whs0029a"), 5);
    BtlSetSpecialMove(1, forge, 1, CMND_GET_HASH("whs0018a"), 4);
    BtlSetSpecialMove(1, forge, 2, CMND_GET_HASH("who0014a"), 4);
    BtlSetSpecialMove(1, forge, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, forge, 4, CMND_GET_HASH("whp0029"), 1);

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

    // dwind
    BtlSetSpecialMove(1, dwind, 0, CMND_GET_HASH("whs0017a"), 5);
    BtlSetSpecialMove(1, dwind, 1, CMND_GET_HASH("whs0108a"), 5);
    BtlSetSpecialMove(1, dwind, 2, CMND_GET_HASH("who0002a"), 4);
    BtlSetSpecialMove(1, dwind, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, dwind, 4, CMND_GET_HASH("whp0029"), 1);

    // damien
    BtlSetSpecialMove(1, damien, 0, CMND_GET_HASH("whs0048a"), 4);
    BtlSetSpecialMove(1, damien, 1, CMND_GET_HASH("whs0002a"), 5);
    BtlSetSpecialMove(1, damien, 2, CMND_GET_HASH("who0012a"), 5);
    BtlSetSpecialMove(1, damien, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, damien, 4, CMND_GET_HASH("whp0029"), 1);


};

BtlSetting <- function () {

    GiveChronoStonesGalaxyUniform(0);
    if (CMND_GET_GLOBAL_BIT_FLAG(1750)) {
		SwapUniform(0);
	}
	GiveSpecialUniformToPlayer(0);

    BtlSetAvatarLevel(1, nastion, 6);
    BtlSetAvatarLevel(1, shotwell, 6);

    BtlRemoveAvatar(1, haregrove);
    BtlRemoveAvatar(1, wiseman);
    BtlRemoveAvatar(1, dryhill);
    BtlRemoveAvatar(1, zephyr);
    BtlRemoveAvatar(1, wellington);
    BtlRemoveAvatar(1, loper);
    BtlRemoveAvatar(1, alldark);
    BtlRemoveAvatar(1, fitzroy);
    BtlRemoveAvatar(1, saflowe);
    BtlRemoveAvatar(1, gobby);
    BtlRemoveAvatar(1, dwind);

    BtlSetAvatar(1, forge, CMND_GET_HASH("ck0069"), 6);
    BtlSetAvatar(1, whisp, CMND_GET_HASH("ck0068"), 6);
    BtlSetAvatar(1, damien, CMND_GET_HASH("ck0029"), 6);

    CMND_TRAIN_RIVAL_PLAYER(nastion, [90, 40, 40, 50, 36, 46, 110, 64], ["Catch", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(loper, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(saflowe, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(gobby, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(alldark, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(fitzroy, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(forge, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(shotwell, [90, 40, 40, 50, 36, 46, 110, 64], ["Catch", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(wiseman, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(haregrove, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(wellington, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(whisp, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(dryhill, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(zephyr, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(dwind, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(damien, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);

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
