obscura <- "para_cp0365";
shwartz <- "para_cp0366";
crowe <- "para_cp0369";
tezcat <- "para_cp0370";
yang <- "para_cp0371";
lumina <- "para_cp0341";
glow <- "para_cp0342";
whittaker <- "para_cp0343";
daye <- "para_cp0344";
spectrum <- "para_cp0347";
bailong <- "para_cp0350";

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

    // obscura
    BtlSetSpecialMove(1, obscura, 0, CMND_GET_HASH("whd0019a"), 5);
    BtlSetSpecialMove(1, obscura, 1, CMND_GET_HASH("whd0031a"), 4);
    BtlSetSpecialMove(1, obscura, 2, CMND_GET_HASH("who0032a"), 5);
    BtlSetSpecialMove(1, obscura, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, obscura, 4, CMND_GET_HASH("whp0029"), 1);

    // shwartz
    BtlSetSpecialMove(1, shwartz, 0, CMND_GET_HASH("who0055a"), 5);
    BtlSetSpecialMove(1, shwartz, 1, CMND_GET_HASH("who0032a"), 5);
    BtlSetSpecialMove(1, shwartz, 2, CMND_GET_HASH("whd0019a"), 5);
    BtlSetSpecialMove(1, shwartz, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, shwartz, 4, CMND_GET_HASH("whp0029"), 1);

    // crowe
    BtlSetSpecialMove(1, crowe, 0, CMND_GET_HASH("who0019a"), 5);
    BtlSetSpecialMove(1, crowe, 1, CMND_GET_HASH("who0032a"), 5);
    BtlSetSpecialMove(1, crowe, 2, CMND_GET_HASH("whd0019a"), 5);
    BtlSetSpecialMove(1, crowe, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, crowe, 4, CMND_GET_HASH("whp0029"), 1);

    // tezcat
    BtlSetSpecialMove(1, tezcat, 0, CMND_GET_HASH("whs0031a"), 5);
    BtlSetSpecialMove(1, tezcat, 1, CMND_GET_HASH("who0032a"), 5);
    BtlSetSpecialMove(1, tezcat, 2, CMND_GET_HASH("whd0019a"), 5);
    BtlSetSpecialMove(1, tezcat, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, tezcat, 4, CMND_GET_HASH("whp0029"), 1);

    // yang
    BtlSetSpecialMove(1, yang, 0, CMND_GET_HASH("whs0038a"), 4);
    BtlSetSpecialMove(1, yang, 1, CMND_GET_HASH("who0019a"), 5);
    BtlSetSpecialMove(1, yang, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, yang, 3, CMND_GET_HASH("whp0029"), 1);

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

    // spectrum
    BtlSetSpecialMove(1, spectrum, 0, CMND_GET_HASH("who0019a"), 5);
    BtlSetSpecialMove(1, spectrum, 1, CMND_GET_HASH("whd0018a"), 5)
    BtlSetSpecialMove(1, spectrum, 2, CMND_GET_HASH("whs0001a"), 4);
    BtlSetSpecialMove(1, spectrum, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, spectrum, 4, CMND_GET_HASH("whp0029"), 1);

    // bailong
    BtlSetSpecialMove(1, bailong, 0, CMND_GET_HASH("whs0025a"), 5);
    BtlSetSpecialMove(1, bailong, 1, CMND_GET_HASH("who0019a"), 4)
    BtlSetSpecialMove(1, bailong, 2, CMND_GET_HASH("whd0009a"), 5);
    BtlSetSpecialMove(1, bailong, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, bailong, 4, CMND_GET_HASH("whp0029"), 1);


};

BtlSetting <- function () {

    GiveChronoStonesGalaxyUniform(0);
    if (CMND_GET_GLOBAL_BIT_FLAG(1750)) {
		SwapUniform(0);
	}
	GiveSpecialUniformToPlayer(0);

    BtlRemoveAvatar(1, shwartz);
    BtlRemoveAvatar(1, yang);
    BtlRemoveAvatar(1, crowe);
    BtlRemoveAvatar(1, spectrum);
    BtlRemoveAvatar(1, tezcat);
    BtlRemoveAvatar(1, daye);
    BtlRemoveAvatar(1, glow);
    BtlSetAvatarLevel(1, obscura, 6);
    BtlSetAvatarLevel(1, whittaker, 6);
    BtlSetAvatar(1, lumina, CMND_GET_HASH("ck0051"), 6);
    BtlSetAvatar(1, bailong, CMND_GET_HASH("ck0024"), 6);

    CMND_TRAIN_RIVAL_PLAYER(lumina, [90, 40, 40, 50, 36, 46, 110, 64], ["Catch", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(whittaker, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(daye, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(glow, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(obscura, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(shwartz, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(spectrum, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(bailong, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(crowe, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(tezcat, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(yang, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);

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
