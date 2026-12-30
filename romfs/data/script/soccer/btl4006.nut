wai <- "para_cp0845";
vee <- "para_cp0846";
ayt <- "para_cp0847";
sicks <- "para_cp0848";
ell <- "para_cp0849";
zed <- "para_cp0850";
kay <- "para_cp0851";
eff <- "para_cp0852";
ar <- "para_cp0853";
tee <- "para_cp0854";
cee <- "para_cp0855";
yuu <- "para_cp0856";
ess <- "para_cp0857";
eigh <- "para_cp0858";
nort <- "para_cp0859";
tenn <- "para_cp0860";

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
	// wai
    BtlSetSpecialMove(1, wai, 0, CMND_GET_HASH("whk0037"), 4);
    BtlSetSpecialMove(1, wai, 1, CMND_GET_HASH("whk0025"), 5);
    BtlSetSpecialMove(1, wai, 2, CMND_GET_HASH("whk0012"), 4);
    BtlSetSpecialMove(1, wai, 3, CMND_GET_HASH("whk0026"), 5);
    BtlSetSpecialMove(1, wai, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, wai, 5, CMND_GET_HASH("whp0019"), 1);

	// vee
    BtlSetSpecialMove(1, vee, 0, CMND_GET_HASH("whd0041"), 4);
    BtlSetSpecialMove(1, vee, 1, CMND_GET_HASH("who0043"), 4);
    BtlSetSpecialMove(1, vee, 2, CMND_GET_HASH("whd0013"), 5);
    BtlSetSpecialMove(1, vee, 3, CMND_GET_HASH("whs0011"), 5);
    BtlSetSpecialMove(1, vee, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, vee, 5, CMND_GET_HASH("whp0019"), 1);

	// ayt
    BtlSetSpecialMove(1, ayt, 0, CMND_GET_HASH("whd0041"), 4);
    BtlSetSpecialMove(1, ayt, 1, CMND_GET_HASH("whd0013"), 5);
    BtlSetSpecialMove(1, ayt, 2, CMND_GET_HASH("who0005"), 4);
    BtlSetSpecialMove(1, ayt, 3, CMND_GET_HASH("whd0025"), 5);
    BtlSetSpecialMove(1, ayt, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, ayt, 5, CMND_GET_HASH("whp0019"), 1);

	// sicks
    BtlSetSpecialMove(1, sicks, 0, CMND_GET_HASH("whd0041"), 4);
    BtlSetSpecialMove(1, sicks, 1, CMND_GET_HASH("who0043"), 4);
    BtlSetSpecialMove(1, sicks, 2, CMND_GET_HASH("whd0002"), 5);
    BtlSetSpecialMove(1, sicks, 3, CMND_GET_HASH("who0005"), 4);
    BtlSetSpecialMove(1, sicks, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, sicks, 5, CMND_GET_HASH("whp0019"), 1);

	// ell
    BtlSetSpecialMove(1, ell, 0, CMND_GET_HASH("who0043"), 4);
    BtlSetSpecialMove(1, ell, 1, CMND_GET_HASH("whs0064"), 4);
    BtlSetSpecialMove(1, ell, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, ell, 3, CMND_GET_HASH("whd0041"), 4);
    BtlSetSpecialMove(1, ell, 4, CMND_GET_HASH("whp0019"), 1);

	// zed
    BtlSetSpecialMove(1, zed, 0, CMND_GET_HASH("who0043"), 4);
    BtlSetSpecialMove(1, zed, 1, CMND_GET_HASH("whd0003"), 5);
    BtlSetSpecialMove(1, zed, 2, CMND_GET_HASH("whd0025"), 5);
    BtlSetSpecialMove(1, zed, 3, CMND_GET_HASH("who0007"), 4);
    BtlSetSpecialMove(1, zed, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, zed, 5, CMND_GET_HASH("whp0019"), 1);

	// kay
    BtlSetSpecialMove(1, kay, 0, CMND_GET_HASH("who0043"), 4);
    BtlSetSpecialMove(1, kay, 1, CMND_GET_HASH("whd0013"), 5);
    BtlSetSpecialMove(1, kay, 2, CMND_GET_HASH("whs0103"), 5);
    BtlSetSpecialMove(1, kay, 3, CMND_GET_HASH("who0007"), 4);
    BtlSetSpecialMove(1, kay, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, kay, 5, CMND_GET_HASH("whp0019"), 1);

	// eff
    BtlSetSpecialMove(1, eff, 0, CMND_GET_HASH("who0043"), 4);
    BtlSetSpecialMove(1, eff, 1, CMND_GET_HASH("whd0002"), 5);
    BtlSetSpecialMove(1, eff, 2, CMND_GET_HASH("whs0019"), 5);
    BtlSetSpecialMove(1, eff, 3, CMND_GET_HASH("who0029"), 5);
    BtlSetSpecialMove(1, eff, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, eff, 5, CMND_GET_HASH("whp0019"), 1);

	// ar
    BtlSetSpecialMove(1, ar, 0, CMND_GET_HASH("who0043"), 4);
    BtlSetSpecialMove(1, ar, 1, CMND_GET_HASH("whs0064"), 4);
    BtlSetSpecialMove(1, ar, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, ar, 3, CMND_GET_HASH("whs0027"), 5);
    BtlSetSpecialMove(1, ar, 4, CMND_GET_HASH("whp0019"), 1);

	// tee
    BtlSetSpecialMove(1, tee, 0, CMND_GET_HASH("whs0064"), 4);
    BtlSetSpecialMove(1, tee, 1, CMND_GET_HASH("whs0002"), 5);
    BtlSetSpecialMove(1, tee, 2, CMND_GET_HASH("whs0019"), 5);
    BtlSetSpecialMove(1, tee, 3, CMND_GET_HASH("whs0107"), 5);
    BtlSetSpecialMove(1, tee, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, tee, 5, CMND_GET_HASH("whp0019"), 1);

	// cee
    BtlSetSpecialMove(1, cee, 0, CMND_GET_HASH("whs0064"), 4);
    BtlSetSpecialMove(1, cee, 1, CMND_GET_HASH("whs0004"), 4);
    BtlSetSpecialMove(1, cee, 2, CMND_GET_HASH("whs0009"), 5);
    BtlSetSpecialMove(1, cee, 3, CMND_GET_HASH("whs0057"), 4);
    BtlSetSpecialMove(1, cee, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, cee, 5, CMND_GET_HASH("whp0019"), 1);

	// yuu
    BtlSetSpecialMove(1, yuu, 0, CMND_GET_HASH("whk0025"), 5);
    BtlSetSpecialMove(1, yuu, 1, CMND_GET_HASH("whk0029"), 4);
    BtlSetSpecialMove(1, yuu, 2, CMND_GET_HASH("whk0003"), 4);
    BtlSetSpecialMove(1, yuu, 3, CMND_GET_HASH("whk0037"), 4);
    BtlSetSpecialMove(1, yuu, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, yuu, 5, CMND_GET_HASH("whp0019"), 1);

	// ess
    BtlSetSpecialMove(1, ess, 0, CMND_GET_HASH("whs0061"), 5);
    BtlSetSpecialMove(1, ess, 1, CMND_GET_HASH("whs0099"), 4);
    BtlSetSpecialMove(1, ess, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, ess, 3, CMND_GET_HASH("who0007"), 4);
    BtlSetSpecialMove(1, ess, 4, CMND_GET_HASH("whp0019"), 1);

	// eigh
    BtlSetSpecialMove(1, eigh, 0, CMND_GET_HASH("who0043"), 4);
    BtlSetSpecialMove(1, eigh, 1, CMND_GET_HASH("whd0003"), 5);
    BtlSetSpecialMove(1, eigh, 2, CMND_GET_HASH("whd0002"), 5);
    BtlSetSpecialMove(1, eigh, 3, CMND_GET_HASH("whs0007"), 5);
    BtlSetSpecialMove(1, eigh, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, eigh, 5, CMND_GET_HASH("whp0019"), 1);

	// nort
    BtlSetSpecialMove(1, nort, 0, CMND_GET_HASH("whs0052"), 5);
    BtlSetSpecialMove(1, nort, 1, CMND_GET_HASH("whs0019"), 5);
    BtlSetSpecialMove(1, nort, 2, CMND_GET_HASH("whs0064"), 4);
    BtlSetSpecialMove(1, nort, 3, CMND_GET_HASH("who0029"), 5);
    BtlSetSpecialMove(1, nort, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, nort, 5, CMND_GET_HASH("whp0019"), 1);

	// tenn
    BtlSetSpecialMove(1, tenn, 0, CMND_GET_HASH("whs0002"), 5);
    BtlSetSpecialMove(1, tenn, 1, CMND_GET_HASH("whs0019"), 5);
    BtlSetSpecialMove(1, tenn, 2, CMND_GET_HASH("whd0025"), 5);
    BtlSetSpecialMove(1, tenn, 3, CMND_GET_HASH("whs0064"), 4);
    BtlSetSpecialMove(1, tenn, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, tenn, 5, CMND_GET_HASH("whp0019"), 1);
};

BtlSetting <- function () {

	GiveChronoStonesGalaxyUniform(0);
    if (CMND_GET_GLOBAL_BIT_FLAG(1750)) {
		SwapUniform(0);
	}
	GiveSpecialUniformToPlayer(0);

    CMND_TRAIN_RIVAL_PLAYER(wai, [100, 100, 100, 100, 100, 100, 110, 100], ["Catch", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(vee, [100, 100, 100, 100, 100, 100, 110, 100], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(ayt, [100, 100, 100, 100, 100, 100, 110, 100], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(sicks, [100, 100, 100, 100, 100, 100, 110, 100], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(ell, [100, 100, 100, 100, 100, 100, 110, 100], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(zed, [100, 100, 100, 100, 100, 100, 110, 100], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(kay, [100, 100, 100, 100, 100, 100, 110, 100], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(eff, [100, 100, 100, 100, 100, 100, 110, 100], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(ar, [100, 100, 100, 100, 100, 100, 110, 100], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(tee, [100, 100, 100, 100, 100, 100, 110, 100], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(cee, [100, 100, 100, 100, 100, 100, 110, 100], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(yuu, [100, 100, 100, 100, 100, 100, 110, 100], ["Catch", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(ess, [100, 100, 100, 100, 100, 100, 110, 100], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(eigh, [100, 100, 100, 100, 100, 100, 110, 100], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(nort, [100, 100, 100, 100, 100, 100, 110, 100], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(tenn, [100, 100, 100, 100, 100, 100, 110, 100], ["Kick", "Dribble", "Speed", "Luck"]);
};

ScBtlResult <- function () {
    local isWin = 0;
    isWin = CMND_BTL_GET_RESULT();
    if (isWin) { } else { }
};

CallMatchBeginMatch <- function () {
	// Remove fighting spirit for opponent team
	CMND_BTL_SET_DISABLE_AVATER("para_cp0845a", true);
    CMND_BTL_SET_DISABLE_AVATER("para_cp0846a", true);
    CMND_BTL_SET_DISABLE_AVATER("para_cp0847a", true);
    CMND_BTL_SET_DISABLE_AVATER("para_cp0848a", true);
	CMND_BTL_SET_DISABLE_AVATER("para_cp0849a", true);
    CMND_BTL_SET_DISABLE_AVATER("para_cp0850a", true);
    CMND_BTL_SET_DISABLE_AVATER("para_cp0851a", true);
    CMND_BTL_SET_DISABLE_AVATER("para_cp0852a", true);
	CMND_BTL_SET_DISABLE_AVATER("para_cp0853a", true);
    CMND_BTL_SET_DISABLE_AVATER("para_cp0854a", true);
    CMND_BTL_SET_DISABLE_AVATER("para_cp0855a", true);
    CMND_BTL_SET_DISABLE_AVATER("para_cp0856a", true);
	CMND_BTL_SET_DISABLE_AVATER("para_cp0857a", true);
    CMND_BTL_SET_DISABLE_AVATER("para_cp0858a", true);
    CMND_BTL_SET_DISABLE_AVATER("para_cp0859a", true);
    CMND_BTL_SET_DISABLE_AVATER("para_cp0860a", true);
};

CallMatchKickoffFirst <- function () { };

CallMatchEndResultFirst <- function () { };

CallMatchEndHalf <- function ( teamWin, id0, id1 ) { };

CallMatchKickoffSecond <- function () { };

CallMatchEndMatch <- function ( teamWin, id0, id1 ) { };
