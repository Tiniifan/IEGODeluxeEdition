bhufa <- "para_cp0454";
zohtan <- "para_cp0455";
mustah <- "para_cp0456";
mohrir <- "para_cp0457";
ghimus <- "para_cp0458";
tzeikh <- "para_cp0459";
miehd <- "para_cp0460";
mehr <- "para_cp0461";
ghiris <- "para_cp0462";
chell <- "para_cp0463";
zetoh <- "para_cp0464";
enimaux <- "para_cp0465";
darehn <- "para_cp0466";
mabhi <- "para_cp0467";
nahrje <- "para_cp0468";
veneth <- "para_cp0469";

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
	// bhufa
    BtlSetSpecialMove(1, bhufa, 0, CMND_GET_HASH("whk0039"), 5);
    BtlSetSpecialMove(1, bhufa, 1, CMND_GET_HASH("whk0026"), 5);
    BtlSetSpecialMove(1, bhufa, 2, CMND_GET_HASH("whk0044"), 4);
    BtlSetSpecialMove(1, bhufa, 3, CMND_GET_HASH("whk0014"), 5);
    BtlSetSpecialMove(1, bhufa, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, bhufa, 5, CMND_GET_HASH("whp0019"), 1);

	// zohtan
    BtlSetSpecialMove(1, zohtan, 0, CMND_GET_HASH("whd0023"), 4);
    BtlSetSpecialMove(1, zohtan, 1, CMND_GET_HASH("whd0002"), 5);
    BtlSetSpecialMove(1, zohtan, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, zohtan, 3, CMND_GET_HASH("whd0015"), 5);
    BtlSetSpecialMove(1, zohtan, 4, CMND_GET_HASH("whp0019"), 1);

	// mustah
    BtlSetSpecialMove(1, mustah, 0, CMND_GET_HASH("whd0014"), 5);
    BtlSetSpecialMove(1, mustah, 1, CMND_GET_HASH("whd0004"), 4);
    BtlSetSpecialMove(1, mustah, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, mustah, 3, CMND_GET_HASH("whd0018"), 5);
    BtlSetSpecialMove(1, mustah, 4, CMND_GET_HASH("whp0019"), 1);

	// mohrir
    BtlSetSpecialMove(1, mohrir, 0, CMND_GET_HASH("whd0039"), 5);
    BtlSetSpecialMove(1, mohrir, 1, CMND_GET_HASH("whd0021"), 5);
    BtlSetSpecialMove(1, mohrir, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, mohrir, 3, CMND_GET_HASH("whd0015"), 5);
    BtlSetSpecialMove(1, mohrir, 4, CMND_GET_HASH("whp0019"), 1);

	// ghimus
    BtlSetSpecialMove(1, ghimus, 0, CMND_GET_HASH("who0045"), 5);
    BtlSetSpecialMove(1, ghimus, 1, CMND_GET_HASH("whd0016"), 4);
    BtlSetSpecialMove(1, ghimus, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, ghimus, 3, CMND_GET_HASH("who0021"), 4);
    BtlSetSpecialMove(1, ghimus, 4, CMND_GET_HASH("whp0019"), 1);

	// tzeikh
    BtlSetSpecialMove(1, tzeikh, 0, CMND_GET_HASH("who0045"), 5);
    BtlSetSpecialMove(1, tzeikh, 1, CMND_GET_HASH("whd0024"), 5);
    BtlSetSpecialMove(1, tzeikh, 2, CMND_GET_HASH("who0024"), 5);
    BtlSetSpecialMove(1, tzeikh, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, tzeikh, 4, CMND_GET_HASH("whp0019"), 1);

	// miehd
    BtlSetSpecialMove(1, miehd, 0, CMND_GET_HASH("who0045"), 5);
    BtlSetSpecialMove(1, miehd, 1, CMND_GET_HASH("whd0025"), 5);
    BtlSetSpecialMove(1, miehd, 2, CMND_GET_HASH("who0009"), 4);
    BtlSetSpecialMove(1, miehd, 3, CMND_GET_HASH("whd0011"), 4);
    BtlSetSpecialMove(1, miehd, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, miehd, 5, CMND_GET_HASH("whp0019"), 1);

	// mehr
    BtlSetSpecialMove(1, mehr, 0, CMND_GET_HASH("whs0087"), 5);
    BtlSetSpecialMove(1, mehr, 1, CMND_GET_HASH("who0001"), 4);
    BtlSetSpecialMove(1, mehr, 2, CMND_GET_HASH("whd0026"), 5);
    BtlSetSpecialMove(1, mehr, 3, CMND_GET_HASH("whd0009"), 5);
    BtlSetSpecialMove(1, mehr, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, mehr, 5, CMND_GET_HASH("whp0019"), 1);

	// ghiris
    BtlSetSpecialMove(1, ghiris, 0, CMND_GET_HASH("whs0087"), 5);
    BtlSetSpecialMove(1, ghiris, 1, CMND_GET_HASH("whd0015"), 5);
    BtlSetSpecialMove(1, ghiris, 2, CMND_GET_HASH("who0016"), 5);
    BtlSetSpecialMove(1, ghiris, 3, CMND_GET_HASH("whd0034"), 5);
    BtlSetSpecialMove(1, ghiris, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, ghiris, 5, CMND_GET_HASH("whp0019"), 1);

	// chell
    BtlSetSpecialMove(1, chell, 0, CMND_GET_HASH("whs0088"), 5);
    BtlSetSpecialMove(1, chell, 1, CMND_GET_HASH("whs0045"), 5);
    BtlSetSpecialMove(1, chell, 2, CMND_GET_HASH("who0003"), 4);
    BtlSetSpecialMove(1, chell, 3, CMND_GET_HASH("who0012"), 5);
    BtlSetSpecialMove(1, chell, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, chell, 5, CMND_GET_HASH("whp0019"), 1);

	// zetoh
    BtlSetSpecialMove(1, zetoh, 0, CMND_GET_HASH("whs0088"), 5);
    BtlSetSpecialMove(1, zetoh, 1, CMND_GET_HASH("whs0001"), 4);
    BtlSetSpecialMove(1, zetoh, 2, CMND_GET_HASH("who0025"), 4);
    BtlSetSpecialMove(1, zetoh, 3, CMND_GET_HASH("whs0035"), 4);
    BtlSetSpecialMove(1, zetoh, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, zetoh, 5, CMND_GET_HASH("whp0019"), 1);

	// enimaux
    BtlSetSpecialMove(1, enimaux, 0, CMND_GET_HASH("whk0039"), 5);
    BtlSetSpecialMove(1, enimaux, 1, CMND_GET_HASH("whk0022"), 4);
    BtlSetSpecialMove(1, enimaux, 2, CMND_GET_HASH("whk0010"), 5);
    BtlSetSpecialMove(1, enimaux, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, enimaux, 4, CMND_GET_HASH("whp0019"), 1);

	// darehn
    BtlSetSpecialMove(1, darehn, 0, CMND_GET_HASH("whd0039"), 5);
    BtlSetSpecialMove(1, darehn, 1, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, darehn, 2, CMND_GET_HASH("whd0026"), 5);
    BtlSetSpecialMove(1, darehn, 3, CMND_GET_HASH("whd0028"), 5);
    BtlSetSpecialMove(1, darehn, 4, CMND_GET_HASH("whp0019"), 1);

	// mabhi
    BtlSetSpecialMove(1, mabhi, 0, CMND_GET_HASH("who0045"), 5);
    BtlSetSpecialMove(1, mabhi, 1, CMND_GET_HASH("whd0004"), 4);
    BtlSetSpecialMove(1, mabhi, 2, CMND_GET_HASH("whs0001"), 4);
    BtlSetSpecialMove(1, mabhi, 3, CMND_GET_HASH("who0027"), 4);
    BtlSetSpecialMove(1, mabhi, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, mabhi, 5, CMND_GET_HASH("whp0019"), 1);

	// nahrje
    BtlSetSpecialMove(1, nahrje, 0, CMND_GET_HASH("who0045"), 5);
    BtlSetSpecialMove(1, nahrje, 1, CMND_GET_HASH("whs0003"), 4);
    BtlSetSpecialMove(1, nahrje, 2, CMND_GET_HASH("whd0013"), 5);
    BtlSetSpecialMove(1, nahrje, 3, CMND_GET_HASH("who0049"), 5);
    BtlSetSpecialMove(1, nahrje, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, nahrje, 5, CMND_GET_HASH("whp0019"), 1);

	// veneth
    BtlSetSpecialMove(1, veneth, 0, CMND_GET_HASH("whs0088"), 5);
    BtlSetSpecialMove(1, veneth, 1, CMND_GET_HASH("whs0023"), 5);
    BtlSetSpecialMove(1, veneth, 2, CMND_GET_HASH("who0024"), 5);
    BtlSetSpecialMove(1, veneth, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, veneth, 4, CMND_GET_HASH("whp0019"), 1);
};

BtlSetting <- function () {

    GiveChronoStonesGalaxyUniform(0);
	if (CMND_GET_GLOBAL_BIT_FLAG(1750)) {
		SwapUniform(0);
	}
	GiveSpecialUniformToPlayer(0);

    BtlSetAvatarLevel(1, bhufa, 6);
    BtlSetAvatarLevel(1, tzeikh, 6);
    BtlSetAvatarLevel(1, mehr, 6);
    BtlSetAvatarLevel(1, ghiris, 6);
    BtlSetAvatarLevel(1, chell, 6);
    BtlSetAvatarLevel(1, zetoh, 6);

    CMND_TRAIN_RIVAL_PLAYER(bhufa, [90, 40, 40, 50, 36, 46, 110, 64], ["Catch", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(zohtan, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(mustah, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(mohrir, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(ghimus, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(tzeikh, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(miehd, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(mehr, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(ghiris, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(chell, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(zetoh, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(enimaux, [90, 40, 40, 50, 36, 46, 110, 64], ["Catch", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(darehn, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(mabhi, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(nahrje, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(veneth, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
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
