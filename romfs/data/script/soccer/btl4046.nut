ahab <- "para_cp0141";
kraken <- "para_cp0142";
jolly <- "para_cp0143";
saylor <- "para_cp0144";
crusoe <- "para_cp0145";
po <- "para_cp0146";
kidd <- "para_cp0147";
phyre <- "para_cp0148";
nemo <- "para_cp0149";
jones <- "para_cp0150";
corsair <- "para_cp0151";
tofobia <- "para_cp0152";
hookson <- "para_cp0153";
black <- "para_cp0154";
drake <- "para_cp0155";
rossa <- "para_cp0156";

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

	// ahab
    BtlSetSpecialMove(1, ahab, 0, CMND_GET_HASH("whk0001a"), 5);
    BtlSetSpecialMove(1, ahab, 1, CMND_GET_HASH("whk0068a"), 5);
    BtlSetSpecialMove(1, ahab, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, ahab, 3, CMND_GET_HASH("whp0029"), 1);

    // kraken
    BtlSetSpecialMove(1, kraken, 0, CMND_GET_HASH("whd0014a"), 5);
    BtlSetSpecialMove(1, kraken, 1, CMND_GET_HASH("whd0061a"), 4);
    BtlSetSpecialMove(1, kraken, 2, CMND_GET_HASH("who0001a"), 4);
    BtlSetSpecialMove(1, kraken, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, kraken, 4, CMND_GET_HASH("whp0029"), 1);

    // jolly
    BtlSetSpecialMove(1, jolly, 0, CMND_GET_HASH("whd0010a"), 5);
    BtlSetSpecialMove(1, jolly, 1, CMND_GET_HASH("whd0022a"), 5);
    BtlSetSpecialMove(1, jolly, 2, CMND_GET_HASH("who0001a"), 4);
    BtlSetSpecialMove(1, jolly, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, jolly, 4, CMND_GET_HASH("whp0029"), 1);

    // saylor
    BtlSetSpecialMove(1, saylor, 0, CMND_GET_HASH("whd0010a"), 5);
    BtlSetSpecialMove(1, saylor, 1, CMND_GET_HASH("whd0034a"), 5);
    BtlSetSpecialMove(1, saylor, 2, CMND_GET_HASH("who0001a"), 4);
    BtlSetSpecialMove(1, saylor, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, saylor, 4, CMND_GET_HASH("whp0029"), 1);

    // crusoe
    BtlSetSpecialMove(1, crusoe, 0, CMND_GET_HASH("whd0010a"), 5);
    BtlSetSpecialMove(1, crusoe, 1, CMND_GET_HASH("who0001a"), 4);
    BtlSetSpecialMove(1, crusoe, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, crusoe, 3, CMND_GET_HASH("whp0029"), 1);

    // po
    BtlSetSpecialMove(1, po, 0, CMND_GET_HASH("who0001a"), 4);
    BtlSetSpecialMove(1, po, 1, CMND_GET_HASH("who0056a"), 5);
    BtlSetSpecialMove(1, po, 2, CMND_GET_HASH("whd0005a"), 5);
    BtlSetSpecialMove(1, po, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, po, 4, CMND_GET_HASH("whp0029"), 1);

    // kidd
    BtlSetSpecialMove(1, kidd, 0, CMND_GET_HASH("who0001a"), 4);
    BtlSetSpecialMove(1, kidd, 1, CMND_GET_HASH("who0056a"), 5);
    BtlSetSpecialMove(1, kidd, 2, CMND_GET_HASH("whd0010a"), 5);
    BtlSetSpecialMove(1, kidd, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, kidd, 4, CMND_GET_HASH("whp0029"), 1);

    // phyre
    BtlSetSpecialMove(1, phyre, 0, CMND_GET_HASH("who0036a"), 5);
    BtlSetSpecialMove(1, phyre, 1, CMND_GET_HASH("who0001a"), 4);
    BtlSetSpecialMove(1, phyre, 2, CMND_GET_HASH("whd0010a"), 5);
    BtlSetSpecialMove(1, phyre, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, phyre, 4, CMND_GET_HASH("whp0029"), 1);

    // nemo
    BtlSetSpecialMove(1, nemo, 0, CMND_GET_HASH("who0001a"), 4);
    BtlSetSpecialMove(1, nemo, 1, CMND_GET_HASH("who0049a"), 5);
    BtlSetSpecialMove(1, nemo, 2, CMND_GET_HASH("whd0010a"), 5);
    BtlSetSpecialMove(1, nemo, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, nemo, 4, CMND_GET_HASH("whp0029"), 1);

    // jones
    BtlSetSpecialMove(1, jones, 0, CMND_GET_HASH("whs0022a"), 5);
    BtlSetSpecialMove(1, jones, 1, CMND_GET_HASH("who0001a"), 4);
    BtlSetSpecialMove(1, jones, 2, CMND_GET_HASH("whd0009a"), 5);
    BtlSetSpecialMove(1, jones, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, jones, 4, CMND_GET_HASH("whp0029"), 1);

    // corsair
    BtlSetSpecialMove(1, corsair, 0, CMND_GET_HASH("whs0022a"), 5);
    BtlSetSpecialMove(1, corsair, 1, CMND_GET_HASH("whs0088a"), 5);
    BtlSetSpecialMove(1, corsair, 2, CMND_GET_HASH("who0001a"), 4);
    BtlSetSpecialMove(1, corsair, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, corsair, 4, CMND_GET_HASH("whp0029"), 1);

    // tofobia
    BtlSetSpecialMove(1, tofobia, 0, CMND_GET_HASH("whk0001a"), 5);
    BtlSetSpecialMove(1, tofobia, 1, CMND_GET_HASH("whk0068a"), 5);
    BtlSetSpecialMove(1, tofobia, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, tofobia, 3, CMND_GET_HASH("whp0032"), 1);

    // hookson
    BtlSetSpecialMove(1, hookson, 0, CMND_GET_HASH("who0036a"), 5);
    BtlSetSpecialMove(1, hookson, 1, CMND_GET_HASH("who0001a"), 4);
    BtlSetSpecialMove(1, hookson, 2, CMND_GET_HASH("whd0010a"), 5);
    BtlSetSpecialMove(1, hookson, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, hookson, 4, CMND_GET_HASH("whp0029"), 1);

    // black
    BtlSetSpecialMove(1, black, 0, CMND_GET_HASH("whd0010a"), 5);
    BtlSetSpecialMove(1, black, 1, CMND_GET_HASH("who0001a"), 4);
    BtlSetSpecialMove(1, black, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, black, 3, CMND_GET_HASH("whp0029"), 1);

    // drake
    BtlSetSpecialMove(1, drake, 0, CMND_GET_HASH("whd0010a"), 5);
    BtlSetSpecialMove(1, drake, 1, CMND_GET_HASH("whd0022a"), 5);
    BtlSetSpecialMove(1, drake, 2, CMND_GET_HASH("who0001a"), 4);
    BtlSetSpecialMove(1, drake, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, drake, 4, CMND_GET_HASH("whp0029"), 1);

    // rossa
    BtlSetSpecialMove(1, rossa, 0, CMND_GET_HASH("whs0022a"), 5);
    BtlSetSpecialMove(1, rossa, 1, CMND_GET_HASH("whs0088a"), 5);
    BtlSetSpecialMove(1, rossa, 2, CMND_GET_HASH("who0001a"), 4);
    BtlSetSpecialMove(1, rossa, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, rossa, 4, CMND_GET_HASH("whp0029"), 1);

};

BtlSetting <- function () {

    GiveChronoStonesGalaxyUniform(0);
    if (CMND_GET_GLOBAL_BIT_FLAG(1750)) {
		SwapUniform(0);
	}
	GiveSpecialUniformToPlayer(0);

    BtlSetAvatarLevel(1, kraken, 6);
    BtlSetAvatarLevel(1, nemo, 6);
    BtlSetAvatarLevel(1, jones, 6);
    BtlSetAvatar(1, ahab, CMND_GET_HASH("ck0077"), 6);

    CMND_TRAIN_RIVAL_PLAYER(ahab, [90, 40, 40, 50, 36, 46, 110, 64], ["Catch", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(kraken, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(jolly, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(saylor, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(crusoe, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(po, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(kidd, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(phyre, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(nemo, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(jones, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(corsair, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);

    CMND_TRAIN_RIVAL_PLAYER(tofobia, [90, 40, 40, 50, 36, 46, 110, 64], ["Catch", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(hookson, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(black, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(drake, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(rossa, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
};

ScBtlResult <- function () {
    local isWin = 0;
    isWin = CMND_BTL_GET_RESULT();
    if (isWin) { } else { }
};

CallMatchBeginMatch <- function () {

    CMND_BTL_SET_DISABLE_AVATER(kraken, true);

 };

CallMatchKickoffFirst <- function () { };

CallMatchEndResultFirst <- function () { };

CallMatchEndHalf <- function ( teamWin, id0, id1 ) { };

CallMatchKickoffSecond <- function () {

    CMND_BTL_SET_DISABLE_AVATER(kraken, false);

 };

CallMatchEndMatch <- function ( teamWin, id0, id1 ) { };
