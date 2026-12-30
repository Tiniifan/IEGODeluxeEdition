night <- "para_cp0361";
moore <- "para_cp0362";
onyx <- "para_cp0363";
ebony <- "para_cp0364";
obscura <- "para_cp0365";
shwartz <- "para_cp0366";
grimshaw <- "para_cp0367";
dooley <- "para_cp0368";
crowe <- "para_cp0369";
tezcat <- "para_cp0370";
yang <- "para_cp0371";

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

	// night
    BtlSetSpecialMove(1, night, 0, CMND_GET_HASH("whk0017a"), 5);
    BtlSetSpecialMove(1, night, 1, CMND_GET_HASH("whk0004a"), 5);
    BtlSetSpecialMove(1, night, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, night, 3, CMND_GET_HASH("whp0032"), 1);

    // moore
    BtlSetSpecialMove(1, moore, 0, CMND_GET_HASH("whd0019a"), 5);
    BtlSetSpecialMove(1, moore, 1, CMND_GET_HASH("whd0031a"), 4);
    BtlSetSpecialMove(1, moore, 2, CMND_GET_HASH("who0032a"), 5);
    BtlSetSpecialMove(1, moore, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, moore, 4, CMND_GET_HASH("whp0029"), 1);

    // onyx
    BtlSetSpecialMove(1, onyx, 0, CMND_GET_HASH("whd0019a"), 5);
    BtlSetSpecialMove(1, onyx, 1, CMND_GET_HASH("whd0009a"), 5);
    BtlSetSpecialMove(1, onyx, 2, CMND_GET_HASH("who0032a"), 5);
    BtlSetSpecialMove(1, onyx, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, onyx, 4, CMND_GET_HASH("whp0029"), 1);

    // ebony
    BtlSetSpecialMove(1, ebony, 0, CMND_GET_HASH("whd0019a"), 5);
    BtlSetSpecialMove(1, ebony, 1, CMND_GET_HASH("whd0035a"), 5);
    BtlSetSpecialMove(1, ebony, 2, CMND_GET_HASH("who0032a"), 5);
    BtlSetSpecialMove(1, ebony, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, ebony, 4, CMND_GET_HASH("whp0029"), 1);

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

    // grimshaw
    BtlSetSpecialMove(1, grimshaw, 0, CMND_GET_HASH("who0019a"), 5);
    BtlSetSpecialMove(1, grimshaw, 1, CMND_GET_HASH("who0032a"), 5);
    BtlSetSpecialMove(1, grimshaw, 2, CMND_GET_HASH("whd0009a"), 5);
    BtlSetSpecialMove(1, grimshaw, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, grimshaw, 4, CMND_GET_HASH("whp0029"), 1);

    // dooley
    BtlSetSpecialMove(1, dooley, 0, CMND_GET_HASH("who0019a"), 5);
    BtlSetSpecialMove(1, dooley, 1, CMND_GET_HASH("whd0019a"), 5);
    BtlSetSpecialMove(1, dooley, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, dooley, 3, CMND_GET_HASH("whp0031"), 1);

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

};

BtlSetting <- function () {

    GiveChronoStonesGalaxyUniform(0);
    if (CMND_GET_GLOBAL_BIT_FLAG(1750)) {
		SwapUniform(0);
	}
	GiveSpecialUniformToPlayer(0);

    BtlRemoveAvatar(1, shwartz);
    BtlRemoveAvatar(1, grimshaw);
    BtlRemoveAvatar(1, yang);
    BtlRemoveAvatar(1, crowe);
    BtlSetAvatarLevel(1, tezcat, 6);
    BtlSetAvatarLevel(1, obscura, 6);
    BtlSetAvatar(1, night, CMND_GET_HASH("ck0026"), 6);

    CMND_TRAIN_RIVAL_PLAYER(night, [90, 40, 40, 50, 36, 46, 110, 64], ["Catch", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(moore, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(onyx, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(ebony, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(obscura, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(shwartz, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(grimshaw, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(dooley, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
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
