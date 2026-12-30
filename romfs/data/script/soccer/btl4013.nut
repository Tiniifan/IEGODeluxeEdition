lotus <- "para_cp0554";
magnol <- "para_cp0555";
tulip <- "para_cp0556";
argyr <- "para_cp0557";
laven <- "para_cp0558";
viol <- "para_cp0559";
dandy <- "para_cp0560";
chamomile <- "para_cp0561";
orchid <- "para_cp0562";
aster <- "para_cp0563";
gentian <- "para_cp0564";
flora <- "para_cp0861";
sterne <- "para_cp0566";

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
	// lotus
    BtlSetSpecialMove(1, lotus, 0, CMND_GET_HASH("whk0021"), 5);
    BtlSetSpecialMove(1, lotus, 1, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, lotus, 2, CMND_GET_HASH("whk0020"), 4);
    BtlSetSpecialMove(1, lotus, 3, CMND_GET_HASH("whk0027"), 4);
    BtlSetSpecialMove(1, lotus, 4, CMND_GET_HASH("whp0019"), 1);

	// magnol
    BtlSetSpecialMove(1, magnol, 0, CMND_GET_HASH("whd0039"), 5);
    BtlSetSpecialMove(1, magnol, 1, CMND_GET_HASH("whd0001"), 4);
    BtlSetSpecialMove(1, magnol, 2, CMND_GET_HASH("whk0019"), 5);
    BtlSetSpecialMove(1, magnol, 3, CMND_GET_HASH("who0042"), 5);
    BtlSetSpecialMove(1, magnol, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, magnol, 5, CMND_GET_HASH("whp0019"), 1);

	// tulip
    BtlSetSpecialMove(1, tulip, 0, CMND_GET_HASH("whd0039"), 5);
    BtlSetSpecialMove(1, tulip, 1, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, tulip, 2, CMND_GET_HASH("who0015"), 5);
    BtlSetSpecialMove(1, tulip, 3, CMND_GET_HASH("whp0019"), 1);

	// argyr
    BtlSetSpecialMove(1, argyr, 0, CMND_GET_HASH("whd0039"), 5);
    BtlSetSpecialMove(1, argyr, 1, CMND_GET_HASH("whd0033"), 4);
    BtlSetSpecialMove(1, argyr, 2, CMND_GET_HASH("whd0052"), 4);
    BtlSetSpecialMove(1, argyr, 3, CMND_GET_HASH("who0049"), 5);
    BtlSetSpecialMove(1, argyr, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, argyr, 5, CMND_GET_HASH("whp0019"), 1);

	// laven
    BtlSetSpecialMove(1, laven, 0, CMND_GET_HASH("who0042"), 5);
    BtlSetSpecialMove(1, laven, 1, CMND_GET_HASH("whk0015"), 5);
    BtlSetSpecialMove(1, laven, 2, CMND_GET_HASH("whd0014"), 5);
    BtlSetSpecialMove(1, laven, 3, CMND_GET_HASH("whs0068"), 5);
    BtlSetSpecialMove(1, laven, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, laven, 5, CMND_GET_HASH("whp0019"), 1);

	// viol
    BtlSetSpecialMove(1, viol, 0, CMND_GET_HASH("who0042"), 5);
    BtlSetSpecialMove(1, viol, 1, CMND_GET_HASH("whk0010"), 5);
    BtlSetSpecialMove(1, viol, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, viol, 3, CMND_GET_HASH("whk0032"), 5);
    BtlSetSpecialMove(1, viol, 4, CMND_GET_HASH("whp0019"), 1);

	// dandy
    BtlSetSpecialMove(1, dandy, 0, CMND_GET_HASH("who0042"), 5);
    BtlSetSpecialMove(1, dandy, 1, CMND_GET_HASH("whs0004"), 4);
    BtlSetSpecialMove(1, dandy, 2, CMND_GET_HASH("who0057"), 4);
    BtlSetSpecialMove(1, dandy, 3, CMND_GET_HASH("whd0034"), 5);
    BtlSetSpecialMove(1, dandy, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, dandy, 5, CMND_GET_HASH("whp0019"), 1);

	// chamomile
    BtlSetSpecialMove(1, chamomile, 0, CMND_GET_HASH("who0042"), 5);
    BtlSetSpecialMove(1, chamomile, 1, CMND_GET_HASH("whd0039"), 5);
    BtlSetSpecialMove(1, chamomile, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, chamomile, 3, CMND_GET_HASH("whs0021"), 5);
    BtlSetSpecialMove(1, chamomile, 4, CMND_GET_HASH("whp0019"), 1);

	// orchid
    BtlSetSpecialMove(1, orchid, 0, CMND_GET_HASH("who0042"), 5);
    BtlSetSpecialMove(1, orchid, 1, CMND_GET_HASH("whs0092"), 4);
    BtlSetSpecialMove(1, orchid, 2, CMND_GET_HASH("who0029"), 5);
    BtlSetSpecialMove(1, orchid, 3, CMND_GET_HASH("whd0028"), 5);
    BtlSetSpecialMove(1, orchid, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, orchid, 5, CMND_GET_HASH("whp0019"), 1);

	// aster
    BtlSetSpecialMove(1, aster, 0, CMND_GET_HASH("whs0048"), 4);
    BtlSetSpecialMove(1, aster, 1, CMND_GET_HASH("whd0034"), 5);
    BtlSetSpecialMove(1, aster, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, aster, 3, CMND_GET_HASH("whs0066"), 5);
    BtlSetSpecialMove(1, aster, 4, CMND_GET_HASH("whp0019"), 1);

	// gentian
    BtlSetSpecialMove(1, gentian, 0, CMND_GET_HASH("whs0069"), 5);
    BtlSetSpecialMove(1, gentian, 1, CMND_GET_HASH("whd0039"), 5);
    BtlSetSpecialMove(1, gentian, 2, CMND_GET_HASH("whd0055"), 5);
    BtlSetSpecialMove(1, gentian, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, gentian, 4, CMND_GET_HASH("whp0019"), 1);

	// flora
    BtlSetSpecialMove(1, flora, 0, CMND_GET_HASH("whs0040"), 5);
    BtlSetSpecialMove(1, flora, 1, CMND_GET_HASH("whd0039"), 5);
    BtlSetSpecialMove(1, flora, 2, CMND_GET_HASH("whs0069"), 5);
    BtlSetSpecialMove(1, flora, 3, CMND_GET_HASH("whs0062"), 5);
    BtlSetSpecialMove(1, flora, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, flora, 5, CMND_GET_HASH("whp0019"), 1);

	// sterne
    BtlSetSpecialMove(1, sterne, 0, CMND_GET_HASH("whs0061"), 5);
    BtlSetSpecialMove(1, sterne, 1, CMND_GET_HASH("who0033"), 4);
    BtlSetSpecialMove(1, sterne, 2, CMND_GET_HASH("whs0039"), 5);
    BtlSetSpecialMove(1, sterne, 3, CMND_GET_HASH("whs0028"), 5);
    BtlSetSpecialMove(1, sterne, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, sterne, 5, CMND_GET_HASH("whp0019"), 1);
};

BtlSetting <- function () {

    GiveChronoStonesGalaxyUniform(0);
	if (CMND_GET_GLOBAL_BIT_FLAG(1750)) {
		SwapUniform(0);
	}
	GiveSpecialUniformToPlayer(0);

    BtlSetAvatarLevel(1, lotus, 6);
    BtlSetAvatarLevel(1, tulip, 6);
    BtlSetAvatarLevel(1, aster, 6);
    BtlSetAvatarLevel(1, gentian, 6);
    BtlSetAvatarLevel(1, flora, 6);

    CMND_TRAIN_RIVAL_PLAYER(lotus, [90, 40, 40, 50, 36, 46, 110, 64], ["Catch", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(magnol, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(tulip, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(argyr, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(laven, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(viol, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(dandy, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(chamomile, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(orchid, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(aster, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(gentian, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(flora, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(sterne, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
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
