pumpkins <- "para_cp0381";
banyan <- "para_cp0382";
chestnut <- "para_cp0383";
oldman <- "para_cp0384";
leaf <- "para_cp0385";
hawk <- "para_cp0386";
lowen <- "para_cp0387";
lantern <- "para_cp0388";
harvestman <- "para_cp0389";
apples <- "para_cp0390";
equinox <- "para_cp0391";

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

	// pumpkins
    BtlSetSpecialMove(1, pumpkins, 0, CMND_GET_HASH("whk0020a"), 4);
    BtlSetSpecialMove(1, pumpkins, 1, CMND_GET_HASH("whk0019a"), 5);
    BtlSetSpecialMove(1, pumpkins, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, pumpkins, 3, CMND_GET_HASH("whp0029"), 1);

    // banyan
    BtlSetSpecialMove(1, banyan, 0, CMND_GET_HASH("whd0023a"), 4);
    BtlSetSpecialMove(1, banyan, 1, CMND_GET_HASH("whd0045a"), 4);
    BtlSetSpecialMove(1, banyan, 2, CMND_GET_HASH("who0006a"), 5);
    BtlSetSpecialMove(1, banyan, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, banyan, 4, CMND_GET_HASH("whp0029"), 1);

    // chestnut
    BtlSetSpecialMove(1, chestnut, 0, CMND_GET_HASH("whp0022"), 1);
    BtlSetSpecialMove(1, chestnut, 1, CMND_GET_HASH("whp0023"), 1);
    BtlSetSpecialMove(1, chestnut, 2, CMND_GET_HASH("whd0013a"), 5);
    BtlSetSpecialMove(1, chestnut, 3, CMND_GET_HASH("who0006a"), 5);

    // oldman
    BtlSetSpecialMove(1, oldman, 0, CMND_GET_HASH("whd0040a"), 4);
    BtlSetSpecialMove(1, oldman, 1, CMND_GET_HASH("whd0015a"), 5);
    BtlSetSpecialMove(1, oldman, 2, CMND_GET_HASH("who0067a"), 5);
    BtlSetSpecialMove(1, oldman, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, oldman, 4, CMND_GET_HASH("whp0033"), 1);

    // leaf
    BtlSetSpecialMove(1, leaf, 0, CMND_GET_HASH("whd0053a"), 4);
    BtlSetSpecialMove(1, leaf, 1, CMND_GET_HASH("whd0003a"), 5);
    BtlSetSpecialMove(1, leaf, 2, CMND_GET_HASH("who0069a"), 5);
    BtlSetSpecialMove(1, leaf, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, leaf, 4, CMND_GET_HASH("whp0029"), 1);

    // hawk
    BtlSetSpecialMove(1, hawk, 0, CMND_GET_HASH("who0064a"), 5);
    BtlSetSpecialMove(1, hawk, 1, CMND_GET_HASH("who0037a"), 4);
    BtlSetSpecialMove(1, hawk, 2, CMND_GET_HASH("whd0008a"), 5);
    BtlSetSpecialMove(1, hawk, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, hawk, 4, CMND_GET_HASH("whp0029"), 1);

    // lowen
    BtlSetSpecialMove(1, lowen, 0, CMND_GET_HASH("who0024a"), 5);
    BtlSetSpecialMove(1, lowen, 1, CMND_GET_HASH("who0011a"), 5);
    BtlSetSpecialMove(1, lowen, 2, CMND_GET_HASH("whd0002a"), 5);
    BtlSetSpecialMove(1, lowen, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, lowen, 4, CMND_GET_HASH("whp0029"), 1);

    // lantern
    BtlSetSpecialMove(1, lantern, 0, CMND_GET_HASH("who0007a"), 4);
    BtlSetSpecialMove(1, lantern, 1, CMND_GET_HASH("whd0004a"), 4);
    BtlSetSpecialMove(1, lantern, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, lantern, 3, CMND_GET_HASH("whp0029"), 1);

    // harvestman
    BtlSetSpecialMove(1, harvestman, 0, CMND_GET_HASH("who0050a"), 4);
    BtlSetSpecialMove(1, harvestman, 1, CMND_GET_HASH("whd0055a"), 5);
    BtlSetSpecialMove(1, harvestman, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, harvestman, 3, CMND_GET_HASH("whp0035"), 1);

    // apples
    BtlSetSpecialMove(1, apples, 0, CMND_GET_HASH("whs0101a"), 5);
    BtlSetSpecialMove(1, apples, 1, CMND_GET_HASH("whs0075a"), 5);
    BtlSetSpecialMove(1, apples, 2, CMND_GET_HASH("who0020a"), 4);
    BtlSetSpecialMove(1, apples, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, apples, 4, CMND_GET_HASH("whp0029"), 1);

    // equinox
    BtlSetSpecialMove(1, equinox, 0, CMND_GET_HASH("whs0017a"), 5);
    BtlSetSpecialMove(1, equinox, 1, CMND_GET_HASH("who0002a"), 4);
    BtlSetSpecialMove(1, equinox, 2, CMND_GET_HASH("whd0015a"), 4);
    BtlSetSpecialMove(1, equinox, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, equinox, 4, CMND_GET_HASH("whp0029"), 1);

};

BtlSetting <- function () {

    GiveChronoStonesGalaxyUniform(0);
    if (CMND_GET_GLOBAL_BIT_FLAG(1750)) {
		SwapUniform(0);
	}
	GiveSpecialUniformToPlayer(0);

    BtlSetAvatar(1, pumpkins, CMND_GET_HASH("ck0025"), 6);
    BtlSetAvatar(1, banyan, CMND_GET_HASH("ck0042"), 6);
    BtlSetAvatar(1, equinox, CMND_GET_HASH("ck0053"), 6);

    CMND_TRAIN_RIVAL_PLAYER(pumpkins, [90, 40, 40, 50, 36, 46, 110, 64], ["Catch", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(banyan, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(chestnut, [90, 40, 40, 50, 36, 46, 110, 64], ["Luck", "Catch", "Block", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(oldman, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(leaf, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(hawk, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(lowen, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(lantern, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(harvestman, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(apples, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(equinox, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);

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
