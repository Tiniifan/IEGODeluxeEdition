attish <- "para_cp0401";
purpel <- "para_cp0402";
pollack <- "para_cp0403";
blando <- "para_cp0404";
gardner <- "para_cp0405";
bonce <- "para_cp0406";
minim <- "para_cp0407";
bold <- "para_cp0408";
tuffnot <- "para_cp0409";
bleak <- "para_cp0410";
whyrl <- "para_cp0411";
durer <- "para_cp0412";
earlnight <- "para_cp0413";
balance <- "para_cp0414";
lepton <- "para_cp0415";
orchards <- "para_cp0416";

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

	// attish
    BtlSetSpecialMove(1, attish, 0, CMND_GET_HASH("whk0051a"), 5);
    BtlSetSpecialMove(1, attish, 1, CMND_GET_HASH("whk0006a"), 5);
    BtlSetSpecialMove(1, attish, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, attish, 3, CMND_GET_HASH("whp0029"), 1);

    // purpel
    BtlSetSpecialMove(1, purpel, 0, CMND_GET_HASH("whd0005a"), 5);
    BtlSetSpecialMove(1, purpel, 1, CMND_GET_HASH("whd0061a"), 4);
    BtlSetSpecialMove(1, purpel, 2, CMND_GET_HASH("who0005a"), 4);
    BtlSetSpecialMove(1, purpel, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, purpel, 4, CMND_GET_HASH("whp0029"), 1);

    // gardner
    BtlSetSpecialMove(1, gardner, 0, CMND_GET_HASH("whd0005a"), 5);
    BtlSetSpecialMove(1, gardner, 1, CMND_GET_HASH("whd0061a"), 4);
    BtlSetSpecialMove(1, gardner, 2, CMND_GET_HASH("who0005a"), 4);
    BtlSetSpecialMove(1, gardner, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, gardner, 4, CMND_GET_HASH("whp0029"), 1);

    // pollack
    BtlSetSpecialMove(1, pollack, 0, CMND_GET_HASH("whd0005a"), 5);
    BtlSetSpecialMove(1, pollack, 1, CMND_GET_HASH("whd0061a"), 4);
    BtlSetSpecialMove(1, pollack, 2, CMND_GET_HASH("who0005a"), 4);
    BtlSetSpecialMove(1, pollack, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, pollack, 4, CMND_GET_HASH("whp0029"), 1);

    // blando
    BtlSetSpecialMove(1, blando, 0, CMND_GET_HASH("whd0005a"), 5);
    BtlSetSpecialMove(1, blando, 1, CMND_GET_HASH("whd0061a"), 4);
    BtlSetSpecialMove(1, blando, 2, CMND_GET_HASH("who0005a"), 4);
    BtlSetSpecialMove(1, blando, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, blando, 4, CMND_GET_HASH("whp0029"), 1);

    // bonce
    BtlSetSpecialMove(1, bonce, 0, CMND_GET_HASH("who0005a"), 4);
    BtlSetSpecialMove(1, bonce, 1, CMND_GET_HASH("whd0005a"), 5);
    BtlSetSpecialMove(1, bonce, 2, CMND_GET_HASH("whs0041a"), 5);
    BtlSetSpecialMove(1, bonce, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, bonce, 4, CMND_GET_HASH("whp0029"), 1);

    // minim
    BtlSetSpecialMove(1, minim, 0, CMND_GET_HASH("who0005a"), 4);
    BtlSetSpecialMove(1, minim, 1, CMND_GET_HASH("whs0041a"), 5);
    BtlSetSpecialMove(1, minim, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, minim, 3, CMND_GET_HASH("whp0029"), 1);

    // bold
    BtlSetSpecialMove(1, bold, 0, CMND_GET_HASH("who0005a"), 4);
    BtlSetSpecialMove(1, bold, 1, CMND_GET_HASH("whs0041a"), 5);
    BtlSetSpecialMove(1, bold, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, bold, 3, CMND_GET_HASH("whp0029"), 1);

    // tuffnot
    BtlSetSpecialMove(1, tuffnot, 0, CMND_GET_HASH("who0005a"), 4);
    BtlSetSpecialMove(1, tuffnot, 1, CMND_GET_HASH("whd0005a"), 5);
    BtlSetSpecialMove(1, tuffnot, 2, CMND_GET_HASH("whs0041a"), 5);
    BtlSetSpecialMove(1, tuffnot, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, tuffnot, 4, CMND_GET_HASH("whp0029"), 1);

    // bleak
    BtlSetSpecialMove(1, bleak, 0, CMND_GET_HASH("whs0091a"), 4);
    BtlSetSpecialMove(1, bleak, 1, CMND_GET_HASH("who0059a"), 5);
    BtlSetSpecialMove(1, bleak, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, bleak, 3, CMND_GET_HASH("whp0029"), 1);

    // whyrl
    BtlSetSpecialMove(1, whyrl, 0, CMND_GET_HASH("whs0091a"), 4);
    BtlSetSpecialMove(1, whyrl, 1, CMND_GET_HASH("who0059a"), 5);
    BtlSetSpecialMove(1, whyrl, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, whyrl, 3, CMND_GET_HASH("whp0029"), 1);

    // durer
    BtlSetSpecialMove(1, durer, 0, CMND_GET_HASH("whk0051a"), 5);
    BtlSetSpecialMove(1, durer, 1, CMND_GET_HASH("whk0006a"), 5);
    BtlSetSpecialMove(1, durer, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, durer, 3, CMND_GET_HASH("whp0029"), 1);

    // earlnight
    BtlSetSpecialMove(1, earlnight, 0, CMND_GET_HASH("whd0005a"), 5);
    BtlSetSpecialMove(1, earlnight, 1, CMND_GET_HASH("whd0061a"), 4);
    BtlSetSpecialMove(1, earlnight, 2, CMND_GET_HASH("who0005a"), 4);
    BtlSetSpecialMove(1, earlnight, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, earlnight, 4, CMND_GET_HASH("whp0029"), 1);

    // balance
    BtlSetSpecialMove(1, balance, 0, CMND_GET_HASH("who0005a"), 4);
    BtlSetSpecialMove(1, balance, 1, CMND_GET_HASH("whd0005a"), 5);
    BtlSetSpecialMove(1, balance, 2, CMND_GET_HASH("whs0041a"), 5);
    BtlSetSpecialMove(1, balance, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, balance, 4, CMND_GET_HASH("whp0029"), 1);

    // lepton
    BtlSetSpecialMove(1, lepton, 0, CMND_GET_HASH("whd0005a"), 5);
    BtlSetSpecialMove(1, lepton, 1, CMND_GET_HASH("whd0061a"), 4);
    BtlSetSpecialMove(1, lepton, 2, CMND_GET_HASH("who0005a"), 4);
    BtlSetSpecialMove(1, lepton, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, lepton, 4, CMND_GET_HASH("whp0029"), 1);

    // orchards
    BtlSetSpecialMove(1, orchards, 0, CMND_GET_HASH("whs0091a"), 4);
    BtlSetSpecialMove(1, orchards, 1, CMND_GET_HASH("who0059a"), 5);
    BtlSetSpecialMove(1, orchards, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, orchards, 3, CMND_GET_HASH("whp0029"), 1);

};

BtlSetting <- function () {

    GiveChronoStonesGalaxyUniform(0);
    if (CMND_GET_GLOBAL_BIT_FLAG(1750)) {
		SwapUniform(0);
	}
	GiveSpecialUniformToPlayer(0);

    BtlSetAvatar(1, attish, CMND_GET_HASH("ck0077"), 6);
    BtlSetAvatar(1, tuffnot, CMND_GET_HASH("ck0001"), 6);
    BtlSetAvatar(1, whyrl, CMND_GET_HASH("ck0045"), 6);

    CMND_TRAIN_RIVAL_PLAYER(attish, [90, 40, 40, 50, 36, 46, 110, 64], ["Catch", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(purpel, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(gardner, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(pollack, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(blando, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(bonce, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(tuffnot, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(minim, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(bold, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(whyrl, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(bleak, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);

    CMND_TRAIN_RIVAL_PLAYER(durer, [90, 40, 40, 50, 36, 46, 110, 64], ["Catch", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(earlnight, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(lepton, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(balance, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(orchards, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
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
