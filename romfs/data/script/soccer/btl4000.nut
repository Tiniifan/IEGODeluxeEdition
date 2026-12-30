biggsy <- "para_cp0018";
skinny <- "para_cp0020";
smiley <- "para_cp0019";
chunky <- "para_cp0040";
smarty <- "para_cp0039";
spikey <- "para_cp0058";
tiny <- "para_cp0050";
hairy <- "para_cp0057";
arion <- "para_cp0820";
vladimir <- "para_cp0077";
fei <- "para_cp0818";
creepy <- "para_cp0059";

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
	// biggsy
    BtlSetSpecialMove(1, biggsy, 0, CMND_GET_HASH("whk0020"), 4);
    BtlSetSpecialMove(1, biggsy, 1, CMND_GET_HASH("whk0045"), 5);
    BtlSetSpecialMove(1, biggsy, 2, CMND_GET_HASH("whk0040"), 4);
    BtlSetSpecialMove(1, biggsy, 3, CMND_GET_HASH("whk0055"), 4);
    BtlSetSpecialMove(1, biggsy, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, biggsy, 5, CMND_GET_HASH("whp0019"), 1);

	// skinny
    BtlSetSpecialMove(1, skinny, 0, CMND_GET_HASH("whd0024"), 5);
    BtlSetSpecialMove(1, skinny, 1, CMND_GET_HASH("who0008"), 4);
    BtlSetSpecialMove(1, skinny, 2, CMND_GET_HASH("who0009"), 4);
    BtlSetSpecialMove(1, skinny, 3, CMND_GET_HASH("whd0005"), 5);
    BtlSetSpecialMove(1, skinny, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, skinny, 5, CMND_GET_HASH("whp0019"), 1);

	// smiley
    BtlSetSpecialMove(1, smiley, 0, CMND_GET_HASH("whd0024"), 5);
    BtlSetSpecialMove(1, smiley, 1, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, smiley, 2, CMND_GET_HASH("whs0046"), 5);
    BtlSetSpecialMove(1, smiley, 3, CMND_GET_HASH("who0069"), 5);
    BtlSetSpecialMove(1, smiley, 4, CMND_GET_HASH("whp0019"), 1);

	// chunky
    BtlSetSpecialMove(1, chunky, 0, CMND_GET_HASH("whd0024"), 5);
    BtlSetSpecialMove(1, chunky, 1, CMND_GET_HASH("who0008"), 4);
    BtlSetSpecialMove(1, chunky, 2, CMND_GET_HASH("whd0007"), 4);
    BtlSetSpecialMove(1, chunky, 3, CMND_GET_HASH("whs0014"), 5);
    BtlSetSpecialMove(1, chunky, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, chunky, 5, CMND_GET_HASH("whp0019"), 1);

	// smarty
    BtlSetSpecialMove(1, smarty, 0, CMND_GET_HASH("whd0024"), 5);
    BtlSetSpecialMove(1, smarty, 1, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, smarty, 2, CMND_GET_HASH("who0005"), 4);
    BtlSetSpecialMove(1, smarty, 3, CMND_GET_HASH("whs0041"), 5);
    BtlSetSpecialMove(1, smarty, 4, CMND_GET_HASH("whp0019"), 1);

	// spikey
    BtlSetSpecialMove(1, spikey, 0, CMND_GET_HASH("who0002"), 4);
    BtlSetSpecialMove(1, spikey, 1, CMND_GET_HASH("whd0025"), 5);
    BtlSetSpecialMove(1, spikey, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, spikey, 3, CMND_GET_HASH("whd0003"), 5);
    BtlSetSpecialMove(1, spikey, 4, CMND_GET_HASH("whp0019"), 1);

	// tiny
    BtlSetSpecialMove(1, tiny, 0, CMND_GET_HASH("who0002"), 4);
    BtlSetSpecialMove(1, tiny, 1, CMND_GET_HASH("whd0007"), 4);
    BtlSetSpecialMove(1, tiny, 2, CMND_GET_HASH("whd0002"), 5);
    BtlSetSpecialMove(1, tiny, 3, CMND_GET_HASH("whs0046"), 5);
    BtlSetSpecialMove(1, tiny, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, tiny, 5, CMND_GET_HASH("whp0019"), 1);

	// hairy
    BtlSetSpecialMove(1, hairy, 0, CMND_GET_HASH("who0002"), 4);
    BtlSetSpecialMove(1, hairy, 1, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, hairy, 2, CMND_GET_HASH("whd0023"), 4);
    BtlSetSpecialMove(1, hairy, 3, CMND_GET_HASH("who0033"), 4);
    BtlSetSpecialMove(1, hairy, 4, CMND_GET_HASH("whp0019"), 1);

	// arion
    BtlSetSpecialMove(1, arion, 0, CMND_GET_HASH("who0011"), 5);
    BtlSetSpecialMove(1, arion, 1, CMND_GET_HASH("whs0031"), 5);
    BtlSetSpecialMove(1, arion, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, arion, 3, CMND_GET_HASH("whs1026"), 5);
    BtlSetSpecialMove(1, arion, 4, CMND_GET_HASH("whp0019"), 1);

	// vladimir
    BtlSetSpecialMove(1, vladimir, 0, CMND_GET_HASH("whs0020"), 5);
    BtlSetSpecialMove(1, vladimir, 1, CMND_GET_HASH("who0003"), 4);
    BtlSetSpecialMove(1, vladimir, 2, CMND_GET_HASH("whs0057"), 4);
    BtlSetSpecialMove(1, vladimir, 3, CMND_GET_HASH("whs0071"), 5);
    BtlSetSpecialMove(1, vladimir, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, vladimir, 5, CMND_GET_HASH("whp0019"), 1);

	// fei
    BtlSetSpecialMove(1, fei, 0, CMND_GET_HASH("whs0036"), 4);
    BtlSetSpecialMove(1, fei, 1, CMND_GET_HASH("whs0038"), 4);
    BtlSetSpecialMove(1, fei, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, fei, 3, CMND_GET_HASH("whp0019"), 1);

	// creepy
    BtlSetSpecialMove(1, creepy, 0, CMND_GET_HASH("whs0010"), 4);
    BtlSetSpecialMove(1, creepy, 1, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, creepy, 2, CMND_GET_HASH("whd0063"), 5);
    BtlSetSpecialMove(1, creepy, 3, CMND_GET_HASH("whs0060"), 5);
    BtlSetSpecialMove(1, creepy, 4, CMND_GET_HASH("whp0019"), 1);
};

BtlSetting <- function () {

	GiveChronoStonesGalaxyUniform(0);
    if (CMND_GET_GLOBAL_BIT_FLAG(1750)) {
		SwapUniform(0);
	}
	GiveSpecialUniformToPlayer(0);

    BtlSetAvatarLevel(1, biggsy, 6);
    BtlSetAvatarLevel(1, arion, 6);
    BtlSetAvatarLevel(1, vladimir, 6);
    BtlSetAvatarLevel(1, fei, 6);

    CMND_TRAIN_RIVAL_PLAYER(biggsy, [90, 40, 40, 50, 36, 46, 110, 64], ["Catch", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(skinny, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(smiley, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(chunky, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(smarty, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(spikey, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(tiny, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(hairy, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(arion, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Technique", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(vladimir, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(fei, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(creepy, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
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
