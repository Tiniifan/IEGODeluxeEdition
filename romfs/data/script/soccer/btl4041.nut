nastion <- "para_cp1532";
loper <- "para_cp1533";
osbourne <- "para_cp1534";
saflowe <- "para_cp1535";
gobby <- "para_cp1536";
alldark <- "para_cp1537";
froger <- "para_cp1538";
fitzroy <- "para_cp1539";
lionheart <- "para_cp1540";
roller <- "para_cp1541";
forge <- "para_cp1542";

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

    // osbourne
    BtlSetSpecialMove(1, osbourne, 0, CMND_GET_HASH("whd0009a"), 5);
    BtlSetSpecialMove(1, osbourne, 1, CMND_GET_HASH("whd0011a"), 4);
    BtlSetSpecialMove(1, osbourne, 2, CMND_GET_HASH("who0012a"), 5);
    BtlSetSpecialMove(1, osbourne, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, osbourne, 4, CMND_GET_HASH("whp0029"), 1);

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

    // froger
    BtlSetSpecialMove(1, froger, 0, CMND_GET_HASH("who0001a"), 4);
    BtlSetSpecialMove(1, froger, 1, CMND_GET_HASH("who0012a"), 5);
    BtlSetSpecialMove(1, froger, 2, CMND_GET_HASH("whd0011a"), 4);
    BtlSetSpecialMove(1, froger, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, froger, 4, CMND_GET_HASH("whp0029"), 1);

    // fitzroy
    BtlSetSpecialMove(1, fitzroy, 0, CMND_GET_HASH("who0020a"), 4);
    BtlSetSpecialMove(1, fitzroy, 1, CMND_GET_HASH("who0012a"), 5);
    BtlSetSpecialMove(1, fitzroy, 2, CMND_GET_HASH("whd0070a"), 4);
    BtlSetSpecialMove(1, fitzroy, 3, CMND_GET_HASH("whp0036"), 1);
    BtlSetSpecialMove(1, fitzroy, 4, CMND_GET_HASH("whp0037"), 1);

    // lionheart
    BtlSetSpecialMove(1, lionheart, 0, CMND_GET_HASH("who0006a"), 5);
    BtlSetSpecialMove(1, lionheart, 1, CMND_GET_HASH("who0012a"), 5);
    BtlSetSpecialMove(1, lionheart, 2, CMND_GET_HASH("whd0070a"), 4);
    BtlSetSpecialMove(1, lionheart, 3, CMND_GET_HASH("whp0036"), 1);
    BtlSetSpecialMove(1, lionheart, 4, CMND_GET_HASH("whp0037"), 1);

    // roller
    BtlSetSpecialMove(1, roller, 0, CMND_GET_HASH("whs0029a"), 5);
    BtlSetSpecialMove(1, roller, 1, CMND_GET_HASH("whs0032a"), 5);
    BtlSetSpecialMove(1, roller, 2, CMND_GET_HASH("who0012a"), 5);
    BtlSetSpecialMove(1, roller, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, roller, 4, CMND_GET_HASH("whp0029"), 1);

    // forge
    BtlSetSpecialMove(1, forge, 0, CMND_GET_HASH("whs0029a"), 5);
    BtlSetSpecialMove(1, forge, 1, CMND_GET_HASH("whs0018a"), 4);
    BtlSetSpecialMove(1, forge, 2, CMND_GET_HASH("who0014a"), 4);
    BtlSetSpecialMove(1, forge, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, forge, 4, CMND_GET_HASH("whp0029"), 1);


};

BtlSetting <- function () {

    GiveChronoStonesGalaxyUniform(0);
    if (CMND_GET_GLOBAL_BIT_FLAG(1750)) {
		SwapUniform(0);
	}
	GiveSpecialUniformToPlayer(0);

    BtlSetAvatarLevel(1, nastion, 6);
    BtlSetAvatarLevel(1, gobby, 6);

    BtlRemoveAvatar(1, loper);
    BtlRemoveAvatar(1, osbourne);
    BtlRemoveAvatar(1, alldark);
    BtlRemoveAvatar(1, fitzroy);
    BtlRemoveAvatar(1, saflowe);
    BtlRemoveAvatar(1, gobby);

    BtlSetAvatar(1, roller, CMND_GET_HASH("ck0028"), 6);
    BtlSetAvatar(1, forge, CMND_GET_HASH("ck0069"), 6);

    CMND_TRAIN_RIVAL_PLAYER(nastion, [90, 40, 40, 50, 36, 46, 110, 64], ["Catch", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(loper, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(osbourne, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(saflowe, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(gobby, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(alldark, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(froger, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(fitzroy, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(lionheart, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(roller, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(forge, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);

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
