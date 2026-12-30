sizor <- "para_cp0510";
innwater <- "para_cp0511";
waters <- "para_cp0512";
fogg <- "para_cp0513";
viper <- "para_cp0514";
walker <- "para_cp0515";
filia <- "para_cp0516";
mumford <- "para_cp0517";
drakul <- "para_cp0518";
stake <- "para_cp0519";
flexion <- "para_cp0520";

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
	// sizor
    BtlSetSpecialMove(1, sizor, 0, CMND_GET_HASH("whk0018"), 5);
    BtlSetSpecialMove(1, sizor, 1, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, sizor, 2, CMND_GET_HASH("whd0029"), 5);
    BtlSetSpecialMove(1, sizor, 3, CMND_GET_HASH("whk0035"), 4);
    BtlSetSpecialMove(1, sizor, 4, CMND_GET_HASH("whp0019"), 1);

	// innwater
    BtlSetSpecialMove(1, innwater, 0, CMND_GET_HASH("whd0022"), 5);
    BtlSetSpecialMove(1, innwater, 1, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, innwater, 2, CMND_GET_HASH("who0055"), 5);
    BtlSetSpecialMove(1, innwater, 3, CMND_GET_HASH("whd0009"), 5);
    BtlSetSpecialMove(1, innwater, 4, CMND_GET_HASH("whp0019"), 1);

	// waters
    BtlSetSpecialMove(1, waters, 0, CMND_GET_HASH("whd0018"), 5);
    BtlSetSpecialMove(1, waters, 1, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, waters, 2, CMND_GET_HASH("who0035"), 4);
    BtlSetSpecialMove(1, waters, 3, CMND_GET_HASH("whd0022"), 5);
    BtlSetSpecialMove(1, waters, 4, CMND_GET_HASH("whp0019"), 1);

	// fogg
    BtlSetSpecialMove(1, fogg, 0, CMND_GET_HASH("whd0022"), 5);
    BtlSetSpecialMove(1, fogg, 1, CMND_GET_HASH("who0015"), 5);
    BtlSetSpecialMove(1, fogg, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, fogg, 3, CMND_GET_HASH("whd0034"), 5);
    BtlSetSpecialMove(1, fogg, 4, CMND_GET_HASH("whp0019"), 1);

	// viper
    BtlSetSpecialMove(1, viper, 0, CMND_GET_HASH("who0022"), 5);
    BtlSetSpecialMove(1, viper, 1, CMND_GET_HASH("whd0015"), 5);
    BtlSetSpecialMove(1, viper, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, viper, 3, CMND_GET_HASH("whs0036"), 4);
    BtlSetSpecialMove(1, viper, 4, CMND_GET_HASH("whp0019"), 1);

	// walker
    BtlSetSpecialMove(1, walker, 0, CMND_GET_HASH("who0012"), 5);
    BtlSetSpecialMove(1, walker, 1, CMND_GET_HASH("whd0028"), 5);
    BtlSetSpecialMove(1, walker, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, walker, 3, CMND_GET_HASH("who0039"), 5);
    BtlSetSpecialMove(1, walker, 4, CMND_GET_HASH("whp0019"), 1);

	// filia
    BtlSetSpecialMove(1, filia, 0, CMND_GET_HASH("who0012"), 5);
    BtlSetSpecialMove(1, filia, 1, CMND_GET_HASH("whd0039"), 5);
    BtlSetSpecialMove(1, filia, 2, CMND_GET_HASH("whs0069"), 5);
    BtlSetSpecialMove(1, filia, 3, CMND_GET_HASH("who0045"), 5);
    BtlSetSpecialMove(1, filia, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, filia, 5, CMND_GET_HASH("whp0019"), 1);

	// mumford
    BtlSetSpecialMove(1, mumford, 0, CMND_GET_HASH("who0018"), 4);
    BtlSetSpecialMove(1, mumford, 1, CMND_GET_HASH("whd0021"), 5);
    BtlSetSpecialMove(1, mumford, 2, CMND_GET_HASH("whs0017"), 5);
    BtlSetSpecialMove(1, mumford, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, mumford, 4, CMND_GET_HASH("whp0019"), 1);

	// drakul
    BtlSetSpecialMove(1, drakul, 0, CMND_GET_HASH("whs0085"), 5);
    BtlSetSpecialMove(1, drakul, 1, CMND_GET_HASH("who0027"), 4);
    BtlSetSpecialMove(1, drakul, 2, CMND_GET_HASH("whs0067"), 4);
    BtlSetSpecialMove(1, drakul, 3, CMND_GET_HASH("whs0086"), 5);
    BtlSetSpecialMove(1, drakul, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, drakul, 5, CMND_GET_HASH("whp0019"), 1);

	// stake
    BtlSetSpecialMove(1, stake, 0, CMND_GET_HASH("whs0045"), 5);
    BtlSetSpecialMove(1, stake, 1, CMND_GET_HASH("who0020"), 4);
    BtlSetSpecialMove(1, stake, 2, CMND_GET_HASH("whs0021"), 5);
    BtlSetSpecialMove(1, stake, 3, CMND_GET_HASH("whs0085"), 5);
    BtlSetSpecialMove(1, stake, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, stake, 5, CMND_GET_HASH("whp0019"), 1);

	// flexion
    BtlSetSpecialMove(1, flexion, 0, CMND_GET_HASH("whs0006"), 4);
    BtlSetSpecialMove(1, flexion, 1, CMND_GET_HASH("who0043"), 4);
    BtlSetSpecialMove(1, flexion, 2, CMND_GET_HASH("whs0073"), 5);
    BtlSetSpecialMove(1, flexion, 3, CMND_GET_HASH("whs0060"), 5);
    BtlSetSpecialMove(1, flexion, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, flexion, 5, CMND_GET_HASH("whp0019"), 1);
};

BtlSetting <- function () {

    GiveChronoStonesGalaxyUniform(0);
	if (CMND_GET_GLOBAL_BIT_FLAG(1750)) {
		SwapUniform(0);
	}
	GiveSpecialUniformToPlayer(0);

    BtlSetAvatarLevel(1, sizor, 6);
    BtlSetAvatarLevel(1, innwater, 6);
    BtlSetAvatarLevel(1, walker, 6);
    BtlSetAvatarLevel(1, drakul, 6);
    BtlSetAvatarLevel(1, stake, 6);
    BtlSetAvatarLevel(1, flexion, 6);

    CMND_TRAIN_RIVAL_PLAYER(sizor, [90, 40, 40, 50, 36, 46, 110, 64], ["Catch", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(innwater, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(waters, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(fogg, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(viper, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(walker, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(filia, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(mumford, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(drakul, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Kick"]);
    CMND_TRAIN_RIVAL_PLAYER(stake, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(flexion, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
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
