ilgrande <- "para_cp0161";
ghiskhan <- "para_cp0162";
hun <- "para_cp0163";
tzu <- "para_cp0164";
xerxes <- "para_cp0165";
cyrus <- "para_cp0166";
onimo <- "para_cp0167";
ohnepart <- "para_cp0168";
lee <- "para_cp0170";
naga <- "para_cp0171";
doug <- "para_cp0013";
addin <- "para_cp0172";
bismark <- "para_cp0173";
darc <- "para_cp0174";
bruce <- "para_cp0175";
bawl <- "para_cp0176";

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

	// ilgrande
    BtlSetSpecialMove(1, ilgrande, 0, CMND_GET_HASH("whk0002a"), 5);
    BtlSetSpecialMove(1, ilgrande, 1, CMND_GET_HASH("whk0016a"), 4);
    BtlSetSpecialMove(1, ilgrande, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, ilgrande, 3, CMND_GET_HASH("whp0029"), 1);

    // ghiskhan
    BtlSetSpecialMove(1, ghiskhan, 0, CMND_GET_HASH("whd0040a"), 4);
    BtlSetSpecialMove(1, ghiskhan, 1, CMND_GET_HASH("whd0044a"), 5);
    BtlSetSpecialMove(1, ghiskhan, 2, CMND_GET_HASH("who0015a"), 5);
    BtlSetSpecialMove(1, ghiskhan, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, ghiskhan, 4, CMND_GET_HASH("whp0029"), 1);

    // hun
    BtlSetSpecialMove(1, hun, 0, CMND_GET_HASH("whd0013a"), 5);
    BtlSetSpecialMove(1, hun, 1, CMND_GET_HASH("whd0044a"), 5);
    BtlSetSpecialMove(1, hun, 2, CMND_GET_HASH("who0015a"), 5);
    BtlSetSpecialMove(1, hun, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, hun, 4, CMND_GET_HASH("whp0029"), 1);

    // tzu
    BtlSetSpecialMove(1, tzu, 0, CMND_GET_HASH("whd0013a"), 5);
    BtlSetSpecialMove(1, tzu, 1, CMND_GET_HASH("whd0023a"), 4);
    BtlSetSpecialMove(1, tzu, 2, CMND_GET_HASH("who0015a"), 5);
    BtlSetSpecialMove(1, tzu, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, tzu, 4, CMND_GET_HASH("whp0029"), 1);

    // xerxes
    BtlSetSpecialMove(1, xerxes, 0, CMND_GET_HASH("whd0013a"), 5);
    BtlSetSpecialMove(1, xerxes, 1, CMND_GET_HASH("whd0003a"), 5);
    BtlSetSpecialMove(1, xerxes, 2, CMND_GET_HASH("who0015a"), 5);
    BtlSetSpecialMove(1, xerxes, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, xerxes, 4, CMND_GET_HASH("whp0029"), 1);

    // cyrus
    BtlSetSpecialMove(1, cyrus, 0, CMND_GET_HASH("who0015a"), 5);
    BtlSetSpecialMove(1, cyrus, 1, CMND_GET_HASH("who0001a"), 4);
    BtlSetSpecialMove(1, cyrus, 2, CMND_GET_HASH("whd0013a"), 5)
    BtlSetSpecialMove(1, cyrus, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, cyrus, 4, CMND_GET_HASH("whp0029"), 1);

    // onimo
    BtlSetSpecialMove(1, onimo, 0, CMND_GET_HASH("who0015a"), 5);
    BtlSetSpecialMove(1, onimo, 1, CMND_GET_HASH("who0029a"), 5);
    BtlSetSpecialMove(1, onimo, 2, CMND_GET_HASH("whd0013a"), 5)
    BtlSetSpecialMove(1, onimo, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, onimo, 4, CMND_GET_HASH("whp0029"), 1);

    // ohnepart
    BtlSetSpecialMove(1, ohnepart, 0, CMND_GET_HASH("who0015a"), 5);
    BtlSetSpecialMove(1, ohnepart, 1, CMND_GET_HASH("who0019a"), 5);
    BtlSetSpecialMove(1, ohnepart, 2, CMND_GET_HASH("whd0013a"), 5)
    BtlSetSpecialMove(1, ohnepart, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, ohnepart, 4, CMND_GET_HASH("whp0029"), 1);

    // lee
    BtlSetSpecialMove(1, lee, 0, CMND_GET_HASH("whs0011a"), 5);
    BtlSetSpecialMove(1, lee, 1, CMND_GET_HASH("whs0008a"), 4);
    BtlSetSpecialMove(1, lee, 2, CMND_GET_HASH("who0015a"), 5);
    BtlSetSpecialMove(1, lee, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, lee, 4, CMND_GET_HASH("whp0029"), 1);

    // naga
    BtlSetSpecialMove(1, naga, 0, CMND_GET_HASH("whs0011a"), 5);
    BtlSetSpecialMove(1, naga, 1, CMND_GET_HASH("whs0020a"), 5);
    BtlSetSpecialMove(1, naga, 2, CMND_GET_HASH("who0015a"), 5);
    BtlSetSpecialMove(1, naga, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, naga, 4, CMND_GET_HASH("whp0029"), 1);

    // doug
    BtlSetSpecialMove(1, doug, 0, CMND_GET_HASH("whs0019a"), 5);
    BtlSetSpecialMove(1, doug, 1, CMND_GET_HASH("whs0011a"), 5);
    BtlSetSpecialMove(1, doug, 2, CMND_GET_HASH("who0015a"), 5);
    BtlSetSpecialMove(1, doug, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, doug, 4, CMND_GET_HASH("whp0029"), 1);

    // addin
    BtlSetSpecialMove(1, addin, 0, CMND_GET_HASH("whk0002a"), 5);
    BtlSetSpecialMove(1, addin, 1, CMND_GET_HASH("whk0016a"), 4);
    BtlSetSpecialMove(1, addin, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, addin, 3, CMND_GET_HASH("whp0034"), 1);

    // bismark
    BtlSetSpecialMove(1, bismark, 0, CMND_GET_HASH("whd0013a"), 5);
    BtlSetSpecialMove(1, bismark, 1, CMND_GET_HASH("whd0003a"), 5);
    BtlSetSpecialMove(1, bismark, 2, CMND_GET_HASH("who0015a"), 5);
    BtlSetSpecialMove(1, bismark, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, bismark, 4, CMND_GET_HASH("whp0029"), 1);

    // darc
    BtlSetSpecialMove(1, darc, 0, CMND_GET_HASH("whd0013a"), 5);
    BtlSetSpecialMove(1, darc, 1, CMND_GET_HASH("whd0003a"), 5);
    BtlSetSpecialMove(1, darc, 2, CMND_GET_HASH("who0015a"), 5);
    BtlSetSpecialMove(1, darc, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, darc, 4, CMND_GET_HASH("whp0029"), 1);

    // bruce
    BtlSetSpecialMove(1, bruce, 0, CMND_GET_HASH("whs0011a"), 5);
    BtlSetSpecialMove(1, bruce, 1, CMND_GET_HASH("who0015a"), 5);
    BtlSetSpecialMove(1, bruce, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, bruce, 3, CMND_GET_HASH("whp0029"), 1);

    // bawl
    BtlSetSpecialMove(1, bawl, 0, CMND_GET_HASH("whs0019a"), 5);
    BtlSetSpecialMove(1, bawl, 1, CMND_GET_HASH("who0001a"), 4);
    BtlSetSpecialMove(1, bawl, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, bawl, 3, CMND_GET_HASH("whp0029"), 1);

};

BtlSetting <- function () {

    GiveChronoStonesGalaxyUniform(0);
    if (CMND_GET_GLOBAL_BIT_FLAG(1750)) {
		SwapUniform(0);
	}
	GiveSpecialUniformToPlayer(0);

    BtlSetAvatarLevel(1, ilgrande, 6);
    BtlSetAvatarLevel(1, naga, 6);
    BtlSetAvatarLevel(1, lee, 6);
    BtlSetAvatar(1, ghiskhan, CMND_GET_HASH("ck0021"), 6);

    CMND_TRAIN_RIVAL_PLAYER(ilgrande, [90, 40, 40, 50, 36, 46, 110, 64], ["Catch", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(ghiskhan, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(hun, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(tzu, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(xerxes, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(cyrus, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(onimo, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(ohnepart, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(lee, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(naga, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(doug, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);

    CMND_TRAIN_RIVAL_PLAYER(addin, [90, 40, 40, 50, 36, 46, 110, 64], ["Catch", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(bismark, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(darc, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(bruce, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(bawl, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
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
