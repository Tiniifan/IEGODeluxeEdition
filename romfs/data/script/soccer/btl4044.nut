nirvana <- "para_cp0101";
walhalla <- "para_cp0102";
elysium <- "para_cp0103";
jung <- "para_cp0104";
shangrila <- "para_cp0105";
limbo <- "para_cp0106";
utopia <- "para_cp0107";
rapture <- "para_cp0108";
nextworld <- "para_cp0109";
millennium <- "para_cp0110";
beyond <- "para_cp0111";
paradiso <- "para_cp0112";
gates <- "para_cp0113";
xanadu <- "para_cp0114";
bliss <- "para_cp0115";
arcadia <- "para_cp0116";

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

	// nirvana
    BtlSetSpecialMove(1, nirvana, 0, CMND_GET_HASH("whk0009a"), 5);
    BtlSetSpecialMove(1, nirvana, 1, CMND_GET_HASH("whk0067a"), 4);
    BtlSetSpecialMove(1, nirvana, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, nirvana, 3, CMND_GET_HASH("whp0033"), 1);

    // walhalla
    BtlSetSpecialMove(1, walhalla, 0, CMND_GET_HASH("whd0016a"), 4);
    BtlSetSpecialMove(1, walhalla, 1, CMND_GET_HASH("whd0028a"), 5);
    BtlSetSpecialMove(1, walhalla, 2, CMND_GET_HASH("who0013a"), 4);
    BtlSetSpecialMove(1, walhalla, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, walhalla, 4, CMND_GET_HASH("whp0029"), 1);

    // elysium
    BtlSetSpecialMove(1, elysium, 0, CMND_GET_HASH("whd0016a"), 4);
    BtlSetSpecialMove(1, elysium, 1, CMND_GET_HASH("whd0001a"), 4);
    BtlSetSpecialMove(1, elysium, 2, CMND_GET_HASH("who0013a"), 4);
    BtlSetSpecialMove(1, elysium, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, elysium, 4, CMND_GET_HASH("whp0029"), 1);

    // jung
    BtlSetSpecialMove(1, jung, 0, CMND_GET_HASH("whd0016a"), 4);
    BtlSetSpecialMove(1, jung, 1, CMND_GET_HASH("whd0003a"), 5);
    BtlSetSpecialMove(1, jung, 2, CMND_GET_HASH("who0013a"), 4);
    BtlSetSpecialMove(1, jung, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, jung, 4, CMND_GET_HASH("whp0029"), 1);

    // shangrila
    BtlSetSpecialMove(1, shangrila, 0, CMND_GET_HASH("whd0016a"), 4);
    BtlSetSpecialMove(1, shangrila, 1, CMND_GET_HASH("whd0038a"), 4);
    BtlSetSpecialMove(1, shangrila, 2, CMND_GET_HASH("who0013a"), 4);
    BtlSetSpecialMove(1, shangrila, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, shangrila, 4, CMND_GET_HASH("whp0029"), 1);

    // limbo
    BtlSetSpecialMove(1, limbo, 0, CMND_GET_HASH("who0013a"), 4);
    BtlSetSpecialMove(1, limbo, 1, CMND_GET_HASH("who0014a"), 4);
    BtlSetSpecialMove(1, limbo, 2, CMND_GET_HASH("whd0016a"), 4);
    BtlSetSpecialMove(1, limbo, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, limbo, 4, CMND_GET_HASH("whp0029"), 1);

    // utopia
    BtlSetSpecialMove(1, utopia, 0, CMND_GET_HASH("who0013a"), 4);
    BtlSetSpecialMove(1, utopia, 1, CMND_GET_HASH("who0026a"), 5);
    BtlSetSpecialMove(1, utopia, 2, CMND_GET_HASH("whd0016a"), 4);
    BtlSetSpecialMove(1, utopia, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, utopia, 4, CMND_GET_HASH("whp0029"), 1);

    // rapture
    BtlSetSpecialMove(1, rapture, 0, CMND_GET_HASH("whs0009a"), 5);
    BtlSetSpecialMove(1, rapture, 1, CMND_GET_HASH("who0013a"), 4);
    BtlSetSpecialMove(1, rapture, 2, CMND_GET_HASH("who0054a"), 5);
    BtlSetSpecialMove(1, rapture, 3, CMND_GET_HASH("whd0016a"), 4);
    BtlSetSpecialMove(1, rapture, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, rapture, 5, CMND_GET_HASH("whp0029"), 1);

    // nextworld
    BtlSetSpecialMove(1, nextworld, 0, CMND_GET_HASH("whs0009a"), 5);
    BtlSetSpecialMove(1, nextworld, 1, CMND_GET_HASH("whs0003a"), 4);
    BtlSetSpecialMove(1, nextworld, 2, CMND_GET_HASH("who0013a"), 4);
    BtlSetSpecialMove(1, nextworld, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, nextworld, 4, CMND_GET_HASH("whp0034"), 1);

    // millennium
    BtlSetSpecialMove(1, millennium, 0, CMND_GET_HASH("whs0009a"), 5);
    BtlSetSpecialMove(1, millennium, 1, CMND_GET_HASH("whs0017a"), 5);
    BtlSetSpecialMove(1, millennium, 2, CMND_GET_HASH("who0013a"), 4);
    BtlSetSpecialMove(1, millennium, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, millennium, 4, CMND_GET_HASH("whp0034"), 1);

    // beyond
    BtlSetSpecialMove(1, beyond, 0, CMND_GET_HASH("whs0009a"), 5);
    BtlSetSpecialMove(1, beyond, 1, CMND_GET_HASH("whs0020a"), 5);
    BtlSetSpecialMove(1, beyond, 2, CMND_GET_HASH("who0013a"), 4);
    BtlSetSpecialMove(1, beyond, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, beyond, 4, CMND_GET_HASH("whp0034"), 1);

    // paradiso
    BtlSetSpecialMove(1, paradiso, 0, CMND_GET_HASH("whk0009a"), 5);
    BtlSetSpecialMove(1, paradiso, 1, CMND_GET_HASH("whk0067a"), 4);
    BtlSetSpecialMove(1, paradiso, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, paradiso, 3, CMND_GET_HASH("whp0033"), 1);

    // gates
    BtlSetSpecialMove(1, gates, 0, CMND_GET_HASH("whs0009a"), 5);
    BtlSetSpecialMove(1, gates, 1, CMND_GET_HASH("whs0003a"), 4);
    BtlSetSpecialMove(1, gates, 2, CMND_GET_HASH("who0013a"), 4);
    BtlSetSpecialMove(1, gates, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, gates, 4, CMND_GET_HASH("whp0034"), 1);

    // xanadu
    BtlSetSpecialMove(1, xanadu, 0, CMND_GET_HASH("whs0009a"), 5);
    BtlSetSpecialMove(1, xanadu, 1, CMND_GET_HASH("who0013a"), 4);
    BtlSetSpecialMove(1, xanadu, 2, CMND_GET_HASH("who0054a"), 5);
    BtlSetSpecialMove(1, xanadu, 3, CMND_GET_HASH("whd0016a"), 4);
    BtlSetSpecialMove(1, xanadu, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, xanadu, 5, CMND_GET_HASH("whp0029"), 1);

    // bliss
    BtlSetSpecialMove(1, bliss, 0, CMND_GET_HASH("who0013a"), 4);
    BtlSetSpecialMove(1, bliss, 1, CMND_GET_HASH("who0014a"), 4);
    BtlSetSpecialMove(1, bliss, 2, CMND_GET_HASH("whd0016a"), 4);
    BtlSetSpecialMove(1, bliss, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, bliss, 4, CMND_GET_HASH("whp0029"), 1);

    // arcadia
    BtlSetSpecialMove(1, arcadia, 0, CMND_GET_HASH("whd0016a"), 4);
    BtlSetSpecialMove(1, arcadia, 1, CMND_GET_HASH("whd0003a"), 5);
    BtlSetSpecialMove(1, arcadia, 2, CMND_GET_HASH("who0013a"), 4);
    BtlSetSpecialMove(1, arcadia, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, arcadia, 4, CMND_GET_HASH("whp0029"), 1);

};

BtlSetting <- function () {

    GiveChronoStonesGalaxyUniform(0);
    if (CMND_GET_GLOBAL_BIT_FLAG(1750)) {
		SwapUniform(0);
	}
	GiveSpecialUniformToPlayer(0);

    BtlSetAvatarLevel(1, millennium, 6);
    BtlSetAvatar(1, nirvana, CMND_GET_HASH("ck0094"), 6);
    BtlSetAvatar(1, beyond, CMND_GET_HASH("ck0010"), 6);

    CMND_TRAIN_RIVAL_PLAYER(nirvana, [90, 40, 40, 50, 36, 46, 110, 64], ["Catch", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(walhalla, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(elysium, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(jung, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(shangrila, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(utopia, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(rapture, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(nextworld, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(millennium, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(beyond, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(limbo, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);

    CMND_TRAIN_RIVAL_PLAYER(paradiso, [90, 40, 40, 50, 36, 46, 110, 64], ["Catch", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(gates, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(xanadu, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(bliss, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(arcadia, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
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
