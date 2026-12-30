eka <- "para_cp0320";
dva <- "para_cp0337";
tyrah <- "para_cp0338";
catvari <- "para_cp0339";
panca <- "para_cp0340";
sas <- "para_cp0352";
sapta <- "para_cp0353";
asta <- "para_cp0354";
navan <- "para_cp0355";
zanark <- "para_cp0832";
dasan <- "para_cp0357";
sata <- "para_cp0358";
sahasra <- "para_cp0359";
ayuta <- "para_cp0360";
laksha <- "para_cp0372";
niyuta <- "para_cp0373";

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
	// eka
    BtlSetSpecialMove(1, eka, 0, CMND_GET_HASH("whk0031"), 5);
    BtlSetSpecialMove(1, eka, 1, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, eka, 2, CMND_GET_HASH("whk0047"), 4);
    BtlSetSpecialMove(1, eka, 3, CMND_GET_HASH("whk0017"), 5);
    BtlSetSpecialMove(1, eka, 4, CMND_GET_HASH("whp0019"), 1);

	// dva
    BtlSetSpecialMove(1, dva, 0, CMND_GET_HASH("whd0037"), 4);
    BtlSetSpecialMove(1, dva, 1, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, dva, 2, CMND_GET_HASH("whs0058"), 5);
    BtlSetSpecialMove(1, dva, 3, CMND_GET_HASH("who0021"), 4);
    BtlSetSpecialMove(1, dva, 4, CMND_GET_HASH("whp0019"), 1);

	// tyrah
    BtlSetSpecialMove(1, tyrah, 0, CMND_GET_HASH("whd0037"), 4);
    BtlSetSpecialMove(1, tyrah, 1, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, tyrah, 2, CMND_GET_HASH("whs0053"), 5);
    BtlSetSpecialMove(1, tyrah, 3, CMND_GET_HASH("whd0018"), 5);
    BtlSetSpecialMove(1, tyrah, 4, CMND_GET_HASH("whp0019"), 1);

	// catvari
    BtlSetSpecialMove(1, catvari, 0, CMND_GET_HASH("whd0037"), 4);
    BtlSetSpecialMove(1, catvari, 1, CMND_GET_HASH("whd0001"), 4);
    BtlSetSpecialMove(1, catvari, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, catvari, 3, CMND_GET_HASH("whd0022"), 5);
    BtlSetSpecialMove(1, catvari, 4, CMND_GET_HASH("whp0019"), 1);

	// panca
    BtlSetSpecialMove(1, panca, 0, CMND_GET_HASH("who0035"), 4);
    BtlSetSpecialMove(1, panca, 1, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, panca, 2, CMND_GET_HASH("who0029"), 5);
    BtlSetSpecialMove(1, panca, 3, CMND_GET_HASH("whp0019"), 1);

	// sas
    BtlSetSpecialMove(1, sas, 0, CMND_GET_HASH("who0035"), 4);
    BtlSetSpecialMove(1, sas, 1, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, sas, 2, CMND_GET_HASH("whd0054"), 5);
    BtlSetSpecialMove(1, sas, 3, CMND_GET_HASH("whp0019"), 1);

	// sapta
    BtlSetSpecialMove(1, sapta, 0, CMND_GET_HASH("who0035"), 4);
    BtlSetSpecialMove(1, sapta, 1, CMND_GET_HASH("whs0038"), 4);
    BtlSetSpecialMove(1, sapta, 2, CMND_GET_HASH("whd0023"), 4);
    BtlSetSpecialMove(1, sapta, 3, CMND_GET_HASH("whs0013"), 4);
    BtlSetSpecialMove(1, sapta, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, sapta, 5, CMND_GET_HASH("whp0019"), 1);

	// asta
    BtlSetSpecialMove(1, asta, 0, CMND_GET_HASH("who0035"), 4);
    BtlSetSpecialMove(1, asta, 1, CMND_GET_HASH("whd0032"), 5);
    BtlSetSpecialMove(1, asta, 2, CMND_GET_HASH("whs0103"), 5);
    BtlSetSpecialMove(1, asta, 3, CMND_GET_HASH("who0016"), 5);
    BtlSetSpecialMove(1, asta, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, asta, 5, CMND_GET_HASH("whp0019"), 1);

	// navan
    BtlSetSpecialMove(1, navan, 0, CMND_GET_HASH("whs0063"), 4);
    BtlSetSpecialMove(1, navan, 1, CMND_GET_HASH("whd0028"), 5);
    BtlSetSpecialMove(1, navan, 2, CMND_GET_HASH("whs0092"), 4);
    BtlSetSpecialMove(1, navan, 3, CMND_GET_HASH("whs0025"), 5);
    BtlSetSpecialMove(1, navan, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, navan, 5, CMND_GET_HASH("whp0019"), 1);

	// zanark
    BtlSetSpecialMove(1, zanark, 0, CMND_GET_HASH("whs0060"), 5);
    BtlSetSpecialMove(1, zanark, 1, CMND_GET_HASH("whd0015"), 5);
    BtlSetSpecialMove(1, zanark, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, zanark, 3, CMND_GET_HASH("whp0019"), 1);

	// dasan
    BtlSetSpecialMove(1, dasan, 0, CMND_GET_HASH("whs0063"), 4);
    BtlSetSpecialMove(1, dasan, 1, CMND_GET_HASH("whs0027"), 5);
    BtlSetSpecialMove(1, dasan, 2, CMND_GET_HASH("who0053"), 4);
    BtlSetSpecialMove(1, dasan, 3, CMND_GET_HASH("whs0032"), 5);
    BtlSetSpecialMove(1, dasan, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, dasan, 5, CMND_GET_HASH("whp0019"), 1);

	// sata
    BtlSetSpecialMove(1, sata, 0, CMND_GET_HASH("whk0031"), 5);
    BtlSetSpecialMove(1, sata, 1, CMND_GET_HASH("whk0009"), 5);
    BtlSetSpecialMove(1, sata, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, sata, 3, CMND_GET_HASH("whk0007"), 4);
    BtlSetSpecialMove(1, sata, 4, CMND_GET_HASH("whp0019"), 1);

	// sahasra
    BtlSetSpecialMove(1, sahasra, 0, CMND_GET_HASH("whd0037"), 4);
    BtlSetSpecialMove(1, sahasra, 1, CMND_GET_HASH("who0035"), 4);
    BtlSetSpecialMove(1, sahasra, 2, CMND_GET_HASH("whk0031"), 5);
    BtlSetSpecialMove(1, sahasra, 3, CMND_GET_HASH("whs0063"), 4);
    BtlSetSpecialMove(1, sahasra, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, sahasra, 5, CMND_GET_HASH("whp0019"), 1);

	// ayuta
    BtlSetSpecialMove(1, ayuta, 0, CMND_GET_HASH("who0035"), 4);
    BtlSetSpecialMove(1, ayuta, 1, CMND_GET_HASH("whd0023"), 4);
    BtlSetSpecialMove(1, ayuta, 2, CMND_GET_HASH("whs0039"), 5);
    BtlSetSpecialMove(1, ayuta, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, ayuta, 4, CMND_GET_HASH("whp0019"), 1);

	// laksha
    BtlSetSpecialMove(1, laksha, 0, CMND_GET_HASH("whs0063"), 4);
    BtlSetSpecialMove(1, laksha, 1, CMND_GET_HASH("whs0103"), 5);
    BtlSetSpecialMove(1, laksha, 2, CMND_GET_HASH("whd0037"), 4);
    BtlSetSpecialMove(1, laksha, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, laksha, 4, CMND_GET_HASH("whp0019"), 1);

	// niyuta
    BtlSetSpecialMove(1, niyuta, 0, CMND_GET_HASH("whs0063"), 4);
    BtlSetSpecialMove(1, niyuta, 1, CMND_GET_HASH("who0035"), 4);
    BtlSetSpecialMove(1, niyuta, 2, CMND_GET_HASH("whs0017"), 5);
    BtlSetSpecialMove(1, niyuta, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, niyuta, 4, CMND_GET_HASH("whp0019"), 1);
};

BtlSetting <- function () {

    GiveChronoStonesGalaxyUniform(0);
	if (CMND_GET_GLOBAL_BIT_FLAG(1750)) {
		SwapUniform(0);
	}
	GiveSpecialUniformToPlayer(0);

    BtlSetAvatarLevel(1, eka, 6);
    BtlSetAvatarLevel(1, navan, 6);
    BtlSetAvatarLevel(1, zanark, 6);
    BtlSetAvatarLevel(1, dasan, 6);

    CMND_BTL_CHANGE_UNIFORM(1, zanark, 9207, 0, 0);

    CMND_TRAIN_RIVAL_PLAYER(eka, [90, 40, 40, 50, 36, 46, 110, 64], ["Catch", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(dva, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(tyrah, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(catvari, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(panca, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(sas, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(sapta, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(asta, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(navan, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(zanark, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Block", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(dasan, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(sata, [90, 40, 40, 50, 36, 46, 110, 64], ["Catch", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(sahasra, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(ayuta, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(laksha, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(niyuta, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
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
