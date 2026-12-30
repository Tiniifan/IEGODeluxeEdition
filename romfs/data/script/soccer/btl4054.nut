lumina <- "para_cp0341";
glow <- "para_cp0342";
whittaker <- "para_cp0343";
daye <- "para_cp0344";
blanc <- "para_cp0345";
noor <- "para_cp0346";
spectrum <- "para_cp0347";
spark <- "para_cp0348";
lux <- "para_cp0349";
bailong <- "para_cp0350";
weissman <- "para_cp0351";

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

	// lumina
    BtlSetSpecialMove(1, lumina, 0, CMND_GET_HASH("whk0015a"), 5);
    BtlSetSpecialMove(1, lumina, 1, CMND_GET_HASH("whk0023a"), 4);
    BtlSetSpecialMove(1, lumina, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, lumina, 3, CMND_GET_HASH("whp0029"), 1);

    // glow
    BtlSetSpecialMove(1, glow, 0, CMND_GET_HASH("whd0021a"), 5);
    BtlSetSpecialMove(1, glow, 1, CMND_GET_HASH("whd0043a"), 5);
    BtlSetSpecialMove(1, glow, 2, CMND_GET_HASH("who0010a"), 5);
    BtlSetSpecialMove(1, glow, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, glow, 4, CMND_GET_HASH("whp0029"), 1);

    // whittaker
    BtlSetSpecialMove(1, whittaker, 0, CMND_GET_HASH("whd0022a"), 5);
    BtlSetSpecialMove(1, whittaker, 1, CMND_GET_HASH("who0015a"), 5);
    BtlSetSpecialMove(1, whittaker, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, whittaker, 3, CMND_GET_HASH("whp0029"), 1);

    // daye
    BtlSetSpecialMove(1, daye, 0, CMND_GET_HASH("whd0018a"), 5);
    BtlSetSpecialMove(1, daye, 1, CMND_GET_HASH("whd0009a"), 5);
    BtlSetSpecialMove(1, daye, 2, CMND_GET_HASH("who0009a"), 4);
    BtlSetSpecialMove(1, daye, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, daye, 4, CMND_GET_HASH("whp0029"), 1);

    // blanc
    BtlSetSpecialMove(1, blanc, 0, CMND_GET_HASH("whd0018a"), 5);
    BtlSetSpecialMove(1, blanc, 1, CMND_GET_HASH("whd0021a"), 5);
    BtlSetSpecialMove(1, blanc, 2, CMND_GET_HASH("who0019a"), 5);
    BtlSetSpecialMove(1, blanc, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, blanc, 4, CMND_GET_HASH("whp0029"), 1);

    // noor
    BtlSetSpecialMove(1, noor, 0, CMND_GET_HASH("who0019a"), 5);
    BtlSetSpecialMove(1, noor, 1, CMND_GET_HASH("whd0009a"), 5);
    BtlSetSpecialMove(1, noor, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, noor, 3, CMND_GET_HASH("whp0031"), 1);

    // spectrum
    BtlSetSpecialMove(1, spectrum, 0, CMND_GET_HASH("who0019a"), 5);
    BtlSetSpecialMove(1, spectrum, 1, CMND_GET_HASH("whd0018a"), 5)
    BtlSetSpecialMove(1, spectrum, 2, CMND_GET_HASH("whs0001a"), 4);
    BtlSetSpecialMove(1, spectrum, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, spectrum, 4, CMND_GET_HASH("whp0029"), 1);

    // spark
    BtlSetSpecialMove(1, spark, 0, CMND_GET_HASH("who0017a"), 5);
    BtlSetSpecialMove(1, spark, 1, CMND_GET_HASH("whd0018a"), 5);
    BtlSetSpecialMove(1, spark, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, spark, 3, CMND_GET_HASH("whp0029"), 1);

    // lux
    BtlSetSpecialMove(1, lux, 0, CMND_GET_HASH("who0022a"), 5);
    BtlSetSpecialMove(1, lux, 1, CMND_GET_HASH("who0001a"), 4)
    BtlSetSpecialMove(1, lux, 2, CMND_GET_HASH("whd0018a"), 5);
    BtlSetSpecialMove(1, lux, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, lux, 4, CMND_GET_HASH("whp0029"), 1);

    // bailong
    BtlSetSpecialMove(1, bailong, 0, CMND_GET_HASH("whs0025a"), 5);
    BtlSetSpecialMove(1, bailong, 1, CMND_GET_HASH("who0019a"), 4)
    BtlSetSpecialMove(1, bailong, 2, CMND_GET_HASH("whd0009a"), 5);
    BtlSetSpecialMove(1, bailong, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, bailong, 4, CMND_GET_HASH("whp0029"), 1);

    // weissman
    BtlSetSpecialMove(1, weissman, 0, CMND_GET_HASH("whs0059a"), 4);
    BtlSetSpecialMove(1, weissman, 1, CMND_GET_HASH("who0018a"), 4);
    BtlSetSpecialMove(1, weissman, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, weissman, 3, CMND_GET_HASH("whp0029"), 1);

};

BtlSetting <- function () {

    GiveChronoStonesGalaxyUniform(0);
    if (CMND_GET_GLOBAL_BIT_FLAG(1750)) {
		SwapUniform(0);
	}
	GiveSpecialUniformToPlayer(0);

    BtlSetAvatarLevel(1, bailong, 6);
    BtlSetAvatar(1, lumina, CMND_GET_HASH("ck0051"), 6);
    BtlSetAvatarLevel(1, whittaker, 6);

    BtlRemoveAvatar(1, spectrum);
    BtlRemoveAvatar(1, daye);
    BtlRemoveAvatar(1, glow);
    BtlRemoveAvatar(1, weissman);

    CMND_TRAIN_RIVAL_PLAYER(lumina, [90, 40, 40, 50, 36, 46, 110, 64], ["Catch", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(glow, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(whittaker, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(daye, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(blanc, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(noor, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(spectrum, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(spark, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(lux, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(bailong, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(weissman, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);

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
