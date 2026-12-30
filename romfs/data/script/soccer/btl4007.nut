jp <- "para_cp0824";
sor <- "para_cp0825";
goldie <- "para_cp0829";
gabi <- "para_cp0822";
roma <- "para_cp0827";
riccardo <- "para_cp0821";
arion <- "para_cp0830";
fei <- "para_cp0826";
victor <- "para_cp0828";
bailong <- "para_cp0831";
zanark <- "para_cp0833";
sol <- "para_cp0823";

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
	// jp
    BtlSetSpecialMove(1, jp, 0, CMND_GET_HASH("whk0033"), 4);
    BtlSetSpecialMove(1, jp, 1, CMND_GET_HASH("whk0036"), 4);
    BtlSetSpecialMove(1, jp, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, jp, 3, CMND_GET_HASH("whp0019"), 1);

	// sor
    BtlSetSpecialMove(1, sor, 0, CMND_GET_HASH("whd0031"), 4);
    BtlSetSpecialMove(1, sor, 1, CMND_GET_HASH("whd0027"), 4);
    BtlSetSpecialMove(1, sor, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, sor, 3, CMND_GET_HASH("whp0019"), 1);

	// goldie
    BtlSetSpecialMove(1, goldie, 0, CMND_GET_HASH("whd0036"), 4);
    BtlSetSpecialMove(1, goldie, 1, CMND_GET_HASH("whd0030"), 5);
    BtlSetSpecialMove(1, goldie, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, goldie, 3, CMND_GET_HASH("whs1070"), 4);
    BtlSetSpecialMove(1, goldie, 4, CMND_GET_HASH("whp0019"), 1);

	// gabi
    BtlSetSpecialMove(1, gabi, 0, CMND_GET_HASH("whd0002"), 5);
    BtlSetSpecialMove(1, gabi, 1, CMND_GET_HASH("whd0035"), 5);
    BtlSetSpecialMove(1, gabi, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, gabi, 3, CMND_GET_HASH("whp0019"), 1);

	// roma
    BtlSetSpecialMove(1, roma, 0, CMND_GET_HASH("who0024"), 5);
    BtlSetSpecialMove(1, roma, 1, CMND_GET_HASH("who0039"), 5);
    BtlSetSpecialMove(1, roma, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, roma, 3, CMND_GET_HASH("whp0019"), 1);

	// riccardo
    BtlSetSpecialMove(1, riccardo, 0, CMND_GET_HASH("whs0015"), 5);
    BtlSetSpecialMove(1, riccardo, 1, CMND_GET_HASH("whs0051"), 4);
    BtlSetSpecialMove(1, riccardo, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, riccardo, 3, CMND_GET_HASH("whp0019"), 1);

	// arion
    BtlSetSpecialMove(1, arion, 0, CMND_GET_HASH("whs0003"), 4);
    BtlSetSpecialMove(1, arion, 1, CMND_GET_HASH("who0040"), 5);
    BtlSetSpecialMove(1, arion, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, arion, 3, CMND_GET_HASH("whs0090"), 4);
    BtlSetSpecialMove(1, arion, 4, CMND_GET_HASH("whp0019"), 1);

	// fei
    BtlSetSpecialMove(1, fei, 0, CMND_GET_HASH("whs0036"), 4);
    BtlSetSpecialMove(1, fei, 1, CMND_GET_HASH("whs0080"), 4);
    BtlSetSpecialMove(1, fei, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, fei, 3, CMND_GET_HASH("whp0019"), 1);

	// victor
    BtlSetSpecialMove(1, victor, 0, CMND_GET_HASH("whs0004"), 4);
    BtlSetSpecialMove(1, victor, 1, CMND_GET_HASH("whs0076"), 4);
    BtlSetSpecialMove(1, victor, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, victor, 3, CMND_GET_HASH("whp0019"), 1);

	// bailong
    BtlSetSpecialMove(1, bailong, 0, CMND_GET_HASH("whs0025"), 5);
    BtlSetSpecialMove(1, bailong, 1, CMND_GET_HASH("whs0074"), 4);
    BtlSetSpecialMove(1, bailong, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, bailong, 3, CMND_GET_HASH("whp0019"), 1);

	// zanark
    BtlSetSpecialMove(1, zanark, 0, CMND_GET_HASH("whs0060"), 5);
    BtlSetSpecialMove(1, zanark, 1, CMND_GET_HASH("whs0089"), 4);
    BtlSetSpecialMove(1, zanark, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, zanark, 3, CMND_GET_HASH("whp0019"), 1);

	// sol
    BtlSetSpecialMove(1, sol, 0, CMND_GET_HASH("whs0053"), 5);
    BtlSetSpecialMove(1, sol, 1, CMND_GET_HASH("whs0074"), 4);
    BtlSetSpecialMove(1, sol, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, sol, 3, CMND_GET_HASH("whp0019"), 1);
};

BtlSetting <- function () {

    GiveChronoStonesGalaxyUniform(0);
	if (CMND_GET_GLOBAL_BIT_FLAG(1750)) {
		SwapUniform(0);
	}
	GiveSpecialUniformToPlayer(0);

    BtlSetAvatarLevel(1, jp, 6);
    BtlSetAvatarLevel(1, sor, 6);
    BtlSetAvatarLevel(1, goldie, 6);
    BtlSetAvatarLevel(1, gabi, 6);
    BtlSetAvatarLevel(1, roma, 6);
    BtlSetAvatarLevel(1, riccardo, 6);
    BtlSetAvatarLevel(1, arion, 6);
    BtlSetAvatarLevel(1, fei, 6);
    BtlSetAvatarLevel(1, victor, 6);
    BtlSetAvatarLevel(1, bailong, 6);
    BtlSetAvatarLevel(1, zanark, 6);
    BtlSetAvatarLevel(1, sol, 6);

    CMND_TRAIN_RIVAL_PLAYER(jp, [90, 40, 40, 50, 36, 46, 110, 64], ["Catch", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(sor, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(goldie, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(gabi, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(roma, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(riccardo, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(arion, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(fei, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(victor, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(bailong, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(zanark, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(sol, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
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
