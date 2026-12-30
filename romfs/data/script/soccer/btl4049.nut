boojum <- "para_cp0221";
hickory <- "para_cp0222";
birch <- "para_cp0223";
pine <- "para_cp0224";
poplar <- "para_cp0225";
willows <- "para_cp0226";
heath <- "para_cp0227";
linden <- "para_cp0228";
laurel <- "para_cp0229";
langford <- "para_cp0230";
aspen <- "para_cp0231";
mahogany <- "para_cp0232";
bradford <- "para_cp0233";
elm <- "para_cp0234";
alder <- "para_cp0235";
sequoia <- "para_cp0236";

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

	// boojum
    BtlSetSpecialMove(1, boojum, 0, CMND_GET_HASH("whk0004a"), 5);
    BtlSetSpecialMove(1, boojum, 1, CMND_GET_HASH("whk0002a"), 5);
    BtlSetSpecialMove(1, boojum, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, boojum, 3, CMND_GET_HASH("whp0034"), 1);

    // hickory
    BtlSetSpecialMove(1, hickory, 0, CMND_GET_HASH("whd0014a"), 5);
    BtlSetSpecialMove(1, hickory, 1, CMND_GET_HASH("whd0021a"), 5);
    BtlSetSpecialMove(1, hickory, 2, CMND_GET_HASH("who0002a"), 4);
    BtlSetSpecialMove(1, hickory, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, hickory, 4, CMND_GET_HASH("whp0029"), 1);

    // birch
    BtlSetSpecialMove(1, birch, 0, CMND_GET_HASH("whd0014a"), 5);
    BtlSetSpecialMove(1, birch, 1, CMND_GET_HASH("whd0001a"), 4);
    BtlSetSpecialMove(1, birch, 2, CMND_GET_HASH("who0023a"), 5);
    BtlSetSpecialMove(1, birch, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, birch, 4, CMND_GET_HASH("whp0035"), 1);

    // pine
    BtlSetSpecialMove(1, pine, 0, CMND_GET_HASH("whd0014a"), 5);
    BtlSetSpecialMove(1, pine, 1, CMND_GET_HASH("whd0050a"), 5);
    BtlSetSpecialMove(1, pine, 2, CMND_GET_HASH("who0019a"), 5);
    BtlSetSpecialMove(1, pine, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, pine, 4, CMND_GET_HASH("whp0029"), 1);

    // poplar
    BtlSetSpecialMove(1, poplar, 0, CMND_GET_HASH("whd0014a"), 5);
    BtlSetSpecialMove(1, poplar, 1, CMND_GET_HASH("whd0021a"), 5);
    BtlSetSpecialMove(1, poplar, 2, CMND_GET_HASH("who0002a"), 4);
    BtlSetSpecialMove(1, poplar, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, poplar, 4, CMND_GET_HASH("whp0029"), 1);

    // willows
    BtlSetSpecialMove(1, willows, 0, CMND_GET_HASH("who0002a"), 4);
    BtlSetSpecialMove(1, willows, 1, CMND_GET_HASH("who0026a"), 5);
    BtlSetSpecialMove(1, willows, 2, CMND_GET_HASH("whd0014a"), 5);
    BtlSetSpecialMove(1, willows, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, willows, 4, CMND_GET_HASH("whp0029"), 1);

    // heath
    BtlSetSpecialMove(1, heath, 0, CMND_GET_HASH("who0002a"), 4);
    BtlSetSpecialMove(1, heath, 1, CMND_GET_HASH("who0011a"), 5);
    BtlSetSpecialMove(1, heath, 2, CMND_GET_HASH("whd0056a"), 5);
    BtlSetSpecialMove(1, heath, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, heath, 4, CMND_GET_HASH("whp0029"), 1);

    // linden
    BtlSetSpecialMove(1, linden, 0, CMND_GET_HASH("who0002a"), 4);
    BtlSetSpecialMove(1, linden, 1, CMND_GET_HASH("who0037a"), 4);
    BtlSetSpecialMove(1, linden, 2, CMND_GET_HASH("whd0014a"), 5);
    BtlSetSpecialMove(1, linden, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, linden, 4, CMND_GET_HASH("whp0029"), 1);

    // laurel
    BtlSetSpecialMove(1, laurel, 0, CMND_GET_HASH("whs0013a"), 4);
    BtlSetSpecialMove(1, laurel, 1, CMND_GET_HASH("who0024a"), 5);
    BtlSetSpecialMove(1, laurel, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, laurel, 3, CMND_GET_HASH("whp0029"), 1);

    // langford
    BtlSetSpecialMove(1, langford, 0, CMND_GET_HASH("whs0064a"), 4);
    BtlSetSpecialMove(1, langford, 1, CMND_GET_HASH("who0038a"), 4);
    BtlSetSpecialMove(1, langford, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, langford, 3, CMND_GET_HASH("whp0029"), 1);

    // aspen
    BtlSetSpecialMove(1, aspen, 0, CMND_GET_HASH("whs0013a"), 4);
    BtlSetSpecialMove(1, aspen, 1, CMND_GET_HASH("who0036a"), 5);
    BtlSetSpecialMove(1, aspen, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, aspen, 3, CMND_GET_HASH("whp0029"), 1);

    // mahogany
    BtlSetSpecialMove(1, mahogany, 0, CMND_GET_HASH("whk0004a"), 5);
    BtlSetSpecialMove(1, mahogany, 1, CMND_GET_HASH("whk0002a"), 5);
    BtlSetSpecialMove(1, mahogany, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, mahogany, 3, CMND_GET_HASH("whp0029"), 1);

    // bradford
    BtlSetSpecialMove(1, bradford, 0, CMND_GET_HASH("whs0064a"), 4);
    BtlSetSpecialMove(1, bradford, 1, CMND_GET_HASH("who0038a"), 4);
    BtlSetSpecialMove(1, bradford, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, bradford, 3, CMND_GET_HASH("whp0029"), 1);

    // elm
    BtlSetSpecialMove(1, elm, 0, CMND_GET_HASH("whs0013a"), 4);
    BtlSetSpecialMove(1, elm, 1, CMND_GET_HASH("who0036a"), 5);
    BtlSetSpecialMove(1, elm, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, elm, 3, CMND_GET_HASH("whp0034"), 1);

    // alder
    BtlSetSpecialMove(1, alder, 0, CMND_GET_HASH("whd0014a"), 5);
    BtlSetSpecialMove(1, alder, 1, CMND_GET_HASH("whd0001a"), 4);
    BtlSetSpecialMove(1, alder, 2, CMND_GET_HASH("who0023a"), 5);
    BtlSetSpecialMove(1, alder, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, alder, 4, CMND_GET_HASH("whp0035"), 1);

    // sequoia
    BtlSetSpecialMove(1, sequoia, 0, CMND_GET_HASH("who0002a"), 4);
    BtlSetSpecialMove(1, sequoia, 1, CMND_GET_HASH("whd0014a"), 5);
    BtlSetSpecialMove(1, sequoia, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, sequoia, 3, CMND_GET_HASH("whp0029"), 1);

};

BtlSetting <- function () {

    GiveChronoStonesGalaxyUniform(0);
    if (CMND_GET_GLOBAL_BIT_FLAG(1750)) {
		SwapUniform(0);
	}
	GiveSpecialUniformToPlayer(0);

    BtlSetAvatarLevel(1, boojum, 6);
    BtlSetAvatarLevel(1, langford, 6);
    BtlSetAvatarLevel(1, laurel, 6);

    CMND_TRAIN_RIVAL_PLAYER(boojum, [90, 40, 40, 50, 36, 46, 110, 64], ["Catch", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(hickory, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(birch, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(pine, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(poplar, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(willows, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(heath, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(linden, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(laurel, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(langford, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(aspen, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);

    CMND_TRAIN_RIVAL_PLAYER(mahogany, [90, 40, 40, 50, 36, 46, 110, 64], ["Catch", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(alder, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(sequoia, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(elm, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(bradford, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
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
