hotel <- "para_cp0177";
oscar <- "para_cp0178";
eco <- "para_cp0179";
golf <- "para_cp0180";
charlie <- "para_cp0181";
lima <- "para_cp0182";
bravo <- "para_cp0183";
india <- "para_cp0184";
julieta <- "para_cp0185";
alpha <- "para_cp0186";
mike <- "para_cp0187";
uniform <- "para_cp0188";
tango <- "para_cp0189";
zulu <- "para_cp0190";
xray <- "para_cp0191";
delta <- "para_cp0192";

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
	// hotel
    BtlSetSpecialMove(1, hotel, 0, CMND_GET_HASH("whk0019"), 5);
    BtlSetSpecialMove(1, hotel, 1, CMND_GET_HASH("whk0024"), 5);
    BtlSetSpecialMove(1, hotel, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, hotel, 3, CMND_GET_HASH("whk0032"), 5);
    BtlSetSpecialMove(1, hotel, 4, CMND_GET_HASH("whp0019"), 1);

	// oscar
    BtlSetSpecialMove(1, oscar, 0, CMND_GET_HASH("whd0029"), 5);
    BtlSetSpecialMove(1, oscar, 1, CMND_GET_HASH("whk0020"), 4);
    BtlSetSpecialMove(1, oscar, 2, CMND_GET_HASH("whs0102"), 4);
    BtlSetSpecialMove(1, oscar, 3, CMND_GET_HASH("whd0032"), 5);
    BtlSetSpecialMove(1, oscar, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, oscar, 5, CMND_GET_HASH("whp0019"), 1);

	// eco
    BtlSetSpecialMove(1, eco, 0, CMND_GET_HASH("whd0029"), 5);
    BtlSetSpecialMove(1, eco, 1, CMND_GET_HASH("whk0026"), 5);
    BtlSetSpecialMove(1, eco, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, eco, 3, CMND_GET_HASH("whd0043"), 5);
    BtlSetSpecialMove(1, eco, 4, CMND_GET_HASH("whp0019"), 1);

	// golf
    BtlSetSpecialMove(1, golf, 0, CMND_GET_HASH("whd0029"), 5);
    BtlSetSpecialMove(1, golf, 1, CMND_GET_HASH("who0026"), 5);
    BtlSetSpecialMove(1, golf, 2, CMND_GET_HASH("whk0019"), 5);
    BtlSetSpecialMove(1, golf, 3, CMND_GET_HASH("who0058"), 5);
    BtlSetSpecialMove(1, golf, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, golf, 5, CMND_GET_HASH("whp0019"), 1);

	// charlie
    BtlSetSpecialMove(1, charlie, 0, CMND_GET_HASH("who0026"), 5);
    BtlSetSpecialMove(1, charlie, 1, CMND_GET_HASH("whs0010"), 4);
    BtlSetSpecialMove(1, charlie, 2, CMND_GET_HASH("who0053"), 4);
    BtlSetSpecialMove(1, charlie, 3, CMND_GET_HASH("whs0011"), 5);
    BtlSetSpecialMove(1, charlie, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, charlie, 5, CMND_GET_HASH("whp0019"), 1);

	// lima
    BtlSetSpecialMove(1, lima, 0, CMND_GET_HASH("who0026"), 5);
    BtlSetSpecialMove(1, lima, 1, CMND_GET_HASH("who0030"), 5);
    BtlSetSpecialMove(1, lima, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, lima, 3, CMND_GET_HASH("whs0023"), 5);
    BtlSetSpecialMove(1, lima, 4, CMND_GET_HASH("whp0019"), 1);

	// bravo
    BtlSetSpecialMove(1, bravo, 0, CMND_GET_HASH("who0026"), 5);
    BtlSetSpecialMove(1, bravo, 1, CMND_GET_HASH("whd0016"), 4);
    BtlSetSpecialMove(1, bravo, 2, CMND_GET_HASH("whd0032"), 5);
    BtlSetSpecialMove(1, bravo, 3, CMND_GET_HASH("who0058"), 5);
    BtlSetSpecialMove(1, bravo, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, bravo, 5, CMND_GET_HASH("whp0019"), 1);

	// india
    BtlSetSpecialMove(1, india, 0, CMND_GET_HASH("who0026"), 5);
    BtlSetSpecialMove(1, india, 1, CMND_GET_HASH("whd0029"), 5);
    BtlSetSpecialMove(1, india, 2, CMND_GET_HASH("whs0055"), 4);
    BtlSetSpecialMove(1, india, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, india, 4, CMND_GET_HASH("whp0019"), 1);

	// julieta
    BtlSetSpecialMove(1, julieta, 0, CMND_GET_HASH("whs0050"), 5);
    BtlSetSpecialMove(1, julieta, 1, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, julieta, 2, CMND_GET_HASH("whs0039"), 5);
    BtlSetSpecialMove(1, julieta, 3, CMND_GET_HASH("who0012"), 5);
    BtlSetSpecialMove(1, julieta, 4, CMND_GET_HASH("whp0019"), 1);

	// alpha
    BtlSetSpecialMove(1, alpha, 0, CMND_GET_HASH("whs0037"), 5);
    BtlSetSpecialMove(1, alpha, 1, CMND_GET_HASH("who0015"), 5);
    BtlSetSpecialMove(1, alpha, 2, CMND_GET_HASH("whs0050"), 5);
    BtlSetSpecialMove(1, alpha, 3, CMND_GET_HASH("whs0083"), 4);
    BtlSetSpecialMove(1, alpha, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, alpha, 5, CMND_GET_HASH("whp0019"), 1);

	// mike
    BtlSetSpecialMove(1, mike, 0, CMND_GET_HASH("whs0050"), 5);
    BtlSetSpecialMove(1, mike, 1, CMND_GET_HASH("whs0039"), 5);
    BtlSetSpecialMove(1, mike, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, mike, 3, CMND_GET_HASH("whs0104"), 5);
    BtlSetSpecialMove(1, mike, 4, CMND_GET_HASH("whp0019"), 1);

	// uniform
    BtlSetSpecialMove(1, uniform, 0, CMND_GET_HASH("whk0019"), 5);
    BtlSetSpecialMove(1, uniform, 1, CMND_GET_HASH("whk0026"), 5);
    BtlSetSpecialMove(1, uniform, 2, CMND_GET_HASH("whk0025"), 5);
    BtlSetSpecialMove(1, uniform, 3, CMND_GET_HASH("whk0031"), 5);
    BtlSetSpecialMove(1, uniform, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, uniform, 5, CMND_GET_HASH("whp0019"), 1);

	// tango
    BtlSetSpecialMove(1, tango, 0, CMND_GET_HASH("whd0029"), 5);
    BtlSetSpecialMove(1, tango, 1, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, tango, 2, CMND_GET_HASH("who0026"), 5);
    BtlSetSpecialMove(1, tango, 3, CMND_GET_HASH("whp0019"), 1);

	// zulu
    BtlSetSpecialMove(1, zulu, 0, CMND_GET_HASH("who0026"), 5);
    BtlSetSpecialMove(1, zulu, 1, CMND_GET_HASH("whd0029"), 5);
    BtlSetSpecialMove(1, zulu, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, zulu, 3, CMND_GET_HASH("whs0040"), 5);
    BtlSetSpecialMove(1, zulu, 4, CMND_GET_HASH("whp0019"), 1);

	// xray
    BtlSetSpecialMove(1, xray, 0, CMND_GET_HASH("whs0037"), 5);
    BtlSetSpecialMove(1, xray, 1, CMND_GET_HASH("whd0029"), 5);
    BtlSetSpecialMove(1, xray, 2, CMND_GET_HASH("who0026"), 5);
    BtlSetSpecialMove(1, xray, 3, CMND_GET_HASH("whs0052"), 5);
    BtlSetSpecialMove(1, xray, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, xray, 5, CMND_GET_HASH("whp0019"), 1);

	// delta
    BtlSetSpecialMove(1, delta, 0, CMND_GET_HASH("whs0037"), 5);
    BtlSetSpecialMove(1, delta, 1, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, delta, 2, CMND_GET_HASH("whd0014"), 5);
    BtlSetSpecialMove(1, delta, 3, CMND_GET_HASH("whp0019"), 1);
};

BtlSetting <- function () {

    GiveChronoStonesGalaxyUniform(0);
	if (CMND_GET_GLOBAL_BIT_FLAG(1750)) {
		SwapUniform(0);
	}
	GiveSpecialUniformToPlayer(0);

    BtlSetAvatarLevel(1, hotel, 6);
    BtlSetAvatarLevel(1, lima, 6);
    BtlSetAvatarLevel(1, alpha, 6);

    CMND_TRAIN_RIVAL_PLAYER(hotel, [90, 40, 40, 50, 36, 46, 110, 64], ["Catch", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(oscar, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(eco, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(golf, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(charlie, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(lima, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(bravo, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(india, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(julieta, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(alpha, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(mike, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(uniform, [90, 40, 40, 50, 36, 46, 110, 64], ["Catch", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(tango, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(zulu, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(xray, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(delta, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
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
