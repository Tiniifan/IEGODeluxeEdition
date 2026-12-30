saturn <- "para_cp0281";
ouranos <- "para_cp0282";
moon <- "para_cp0283";
gaea <- "para_cp0284";
mercury <- "para_cp0285";
pluto <- "para_cp0286";
venus <- "para_cp0287";
jove <- "para_cp0288";
mars <- "para_cp0289";
sol <- "para_cp0290";
neptune <- "para_cp0291";
ceres <- "para_cp0292";
vestal <- "para_cp0293";
eris <- "para_cp0294";
haumea <- "para_cp0295";
emake <- "para_cp0296";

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

	// saturn
    BtlSetSpecialMove(1, saturn, 0, CMND_GET_HASH("whk0014a"), 5);
    BtlSetSpecialMove(1, saturn, 1, CMND_GET_HASH("whk0013a"), 4);
    BtlSetSpecialMove(1, saturn, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, saturn, 3, CMND_GET_HASH("whp0029"), 1);

    // ouranos
    BtlSetSpecialMove(1, ouranos, 0, CMND_GET_HASH("whd0018a"), 5);
    BtlSetSpecialMove(1, ouranos, 1, CMND_GET_HASH("whd0056a"), 5);
    BtlSetSpecialMove(1, ouranos, 2, CMND_GET_HASH("who0020a"), 4);
    BtlSetSpecialMove(1, ouranos, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, ouranos, 4, CMND_GET_HASH("whp0029"), 1);

    // moon
    BtlSetSpecialMove(1, moon, 0, CMND_GET_HASH("whd0018a"), 5);
    BtlSetSpecialMove(1, moon, 1, CMND_GET_HASH("whd0009a"), 5);
    BtlSetSpecialMove(1, moon, 2, CMND_GET_HASH("who0020a"), 4);
    BtlSetSpecialMove(1, moon, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, moon, 4, CMND_GET_HASH("whp0032"), 1);

    // gaea
    BtlSetSpecialMove(1, gaea, 0, CMND_GET_HASH("whd0018a"), 5);
    BtlSetSpecialMove(1, gaea, 1, CMND_GET_HASH("whd0022a"), 5);
    BtlSetSpecialMove(1, gaea, 2, CMND_GET_HASH("who0024a"), 5);
    BtlSetSpecialMove(1, gaea, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, gaea, 4, CMND_GET_HASH("whp0029"), 1);

    // mercury
    BtlSetSpecialMove(1, mercury, 0, CMND_GET_HASH("whd0018a"), 5);
    BtlSetSpecialMove(1, mercury, 1, CMND_GET_HASH("whd0009a"), 5);
    BtlSetSpecialMove(1, mercury, 2, CMND_GET_HASH("who0020a"), 4);
    BtlSetSpecialMove(1, mercury, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, mercury, 4, CMND_GET_HASH("whp0029"), 1);

    // pluto
    BtlSetSpecialMove(1, pluto, 0, CMND_GET_HASH("who0020a"), 4);
    BtlSetSpecialMove(1, pluto, 1, CMND_GET_HASH("who0048a"), 5);
    BtlSetSpecialMove(1, pluto, 2, CMND_GET_HASH("whd0018a"), 5);
    BtlSetSpecialMove(1, pluto, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, pluto, 4, CMND_GET_HASH("whp0029"), 1);

    // venus
    BtlSetSpecialMove(1, venus, 0, CMND_GET_HASH("who0020a"), 4);
    BtlSetSpecialMove(1, venus, 1, CMND_GET_HASH("whd0021a"), 5);
    BtlSetSpecialMove(1, venus, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, venus, 3, CMND_GET_HASH("whp0029"), 1);

    // jove
    BtlSetSpecialMove(1, jove, 0, CMND_GET_HASH("who0020a"), 4);
    BtlSetSpecialMove(1, jove, 1, CMND_GET_HASH("whd0021a"), 5);
    BtlSetSpecialMove(1, jove, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, jove, 3, CMND_GET_HASH("whp0029"), 1);

    // mars
    BtlSetSpecialMove(1, mars, 0, CMND_GET_HASH("who0020a"), 4);
    BtlSetSpecialMove(1, mars, 1, CMND_GET_HASH("who0014a"), 4);
    BtlSetSpecialMove(1, mars, 2, CMND_GET_HASH("whd0018a"), 5);
    BtlSetSpecialMove(1, mars, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, mars, 4, CMND_GET_HASH("whp0029"), 1);

    // sol
    BtlSetSpecialMove(1, sol, 0, CMND_GET_HASH("whs0032a"), 5);
    BtlSetSpecialMove(1, sol, 1, CMND_GET_HASH("whs0074a"), 4);
    BtlSetSpecialMove(1, sol, 2, CMND_GET_HASH("who0036a"), 5);
    BtlSetSpecialMove(1, sol, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, sol, 4, CMND_GET_HASH("whp0029"), 1);

    // neptune
    BtlSetSpecialMove(1, neptune, 0, CMND_GET_HASH("whs0029a"), 5);
    BtlSetSpecialMove(1, neptune, 1, CMND_GET_HASH("whs0032a"), 5);
    BtlSetSpecialMove(1, neptune, 2, CMND_GET_HASH("who0010a"), 5);
    BtlSetSpecialMove(1, neptune, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, neptune, 4, CMND_GET_HASH("whp0029"), 1);

    // ceres
    BtlSetSpecialMove(1, ceres, 0, CMND_GET_HASH("whk0014a"), 5);
    BtlSetSpecialMove(1, ceres, 1, CMND_GET_HASH("whk0012a"), 4);
    BtlSetSpecialMove(1, ceres, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, ceres, 3, CMND_GET_HASH("whp0029"), 1);

    // vestal
    BtlSetSpecialMove(1, vestal, 0, CMND_GET_HASH("whs0063a"), 4);
    BtlSetSpecialMove(1, vestal, 1, CMND_GET_HASH("who0020a"), 4);
    BtlSetSpecialMove(1, vestal, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, vestal, 3, CMND_GET_HASH("whp0029"), 1);

    // eris
    BtlSetSpecialMove(1, eris, 0, CMND_GET_HASH("who0020a"), 4);
    BtlSetSpecialMove(1, eris, 1, CMND_GET_HASH("whd0021a"), 5);
    BtlSetSpecialMove(1, eris, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, eris, 3, CMND_GET_HASH("whp0029"), 1);

    // haumea
    BtlSetSpecialMove(1, haumea, 0, CMND_GET_HASH("whd0018a"), 5);
    BtlSetSpecialMove(1, haumea, 1, CMND_GET_HASH("whd0056a"), 5);
    BtlSetSpecialMove(1, haumea, 2, CMND_GET_HASH("who0020a"), 4);
    BtlSetSpecialMove(1, haumea, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, haumea, 4, CMND_GET_HASH("whp0033s"), 1);

    // emake
    BtlSetSpecialMove(1, emake, 0, CMND_GET_HASH("whd0018a"), 5);
    BtlSetSpecialMove(1, emake, 1, CMND_GET_HASH("whd0022a"), 5);
    BtlSetSpecialMove(1, emake, 2, CMND_GET_HASH("who0024a"), 5);
    BtlSetSpecialMove(1, emake, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, emake, 4, CMND_GET_HASH("whp0029"), 1);

};

BtlSetting <- function () {

    GiveChronoStonesGalaxyUniform(0);
    if (CMND_GET_GLOBAL_BIT_FLAG(1750)) {
		SwapUniform(0);
	}
	GiveSpecialUniformToPlayer(0);

    BtlSetAvatarLevel(1, saturn, 6);
    BtlSetAvatarLevel(1, sol, 6);
    BtlSetAvatarLevel(1, neptune, 6);

    CMND_TRAIN_RIVAL_PLAYER(saturn, [90, 40, 40, 50, 36, 46, 110, 64], ["Catch", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(ouranos, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(moon, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(gaea, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(mercury, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(pluto, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(venus, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(jove, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(mars, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(sol, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(neptune, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);

    CMND_TRAIN_RIVAL_PLAYER(ceres, [90, 40, 40, 50, 36, 46, 110, 64], ["Catch", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(vestal, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(eris, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(haumea, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(emake, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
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
