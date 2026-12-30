princeton <- "para_cp0121";
yale <- "para_cp0122";
dartmouth <- "para_cp0123";
cambridge <- "para_cp0124";
eton <- "para_cp0125";
cornell <- "para_cp0126";
harvard <- "para_cp0127";
oxford <- "para_cp0128";
stanford <- "para_cp0129";
columbia <- "para_cp0130";
remington <- "para_cp0131";
featherstonhaugh <- "para_cp0132";
ascot <- "para_cp0133";
stjohn <- "para_cp0134";
wales <- "para_cp0135";
york <- "para_cp0136";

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

	// princeton
    BtlSetSpecialMove(1, princeton, 0, CMND_GET_HASH("whk0010a"), 5);
    BtlSetSpecialMove(1, princeton, 1, CMND_GET_HASH("whk0038a"), 4);
    BtlSetSpecialMove(1, princeton, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, princeton, 3, CMND_GET_HASH("whp0034"), 1);

    // yale
    BtlSetSpecialMove(1, yale, 0, CMND_GET_HASH("whd0005a"), 5);
    BtlSetSpecialMove(1, yale, 1, CMND_GET_HASH("whd0050a"), 5);
    BtlSetSpecialMove(1, yale, 2, CMND_GET_HASH("who0016a"), 5);
    BtlSetSpecialMove(1, yale, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, yale, 4, CMND_GET_HASH("whp0029"), 1);

    // dartmouth
    BtlSetSpecialMove(1, dartmouth, 0, CMND_GET_HASH("whd0005a"), 5);
    BtlSetSpecialMove(1, dartmouth, 1, CMND_GET_HASH("whd0049a"), 4);
    BtlSetSpecialMove(1, dartmouth, 2, CMND_GET_HASH("who0016a"), 5);
    BtlSetSpecialMove(1, dartmouth, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, dartmouth, 4, CMND_GET_HASH("whp0029"), 1);

    // cambridge
    BtlSetSpecialMove(1, cambridge, 0, CMND_GET_HASH("whd0005a"), 5);
    BtlSetSpecialMove(1, cambridge, 1, CMND_GET_HASH("whd0031a"), 4);
    BtlSetSpecialMove(1, cambridge, 2, CMND_GET_HASH("who0016a"), 5);
    BtlSetSpecialMove(1, cambridge, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, cambridge, 4, CMND_GET_HASH("whp0029"), 1);

    // eton
    BtlSetSpecialMove(1, eton, 0, CMND_GET_HASH("who0016a"), 5);
    BtlSetSpecialMove(1, eton, 1, CMND_GET_HASH("whd0031a"), 4);
    BtlSetSpecialMove(1, eton, 2, CMND_GET_HASH("whd0005a"), 5);
    BtlSetSpecialMove(1, eton, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, eton, 4, CMND_GET_HASH("whp0029"), 1);

    // cornell
    BtlSetSpecialMove(1, cornell, 0, CMND_GET_HASH("who0016a"), 5);
    BtlSetSpecialMove(1, cornell, 1, CMND_GET_HASH("who0046a"), 5);
    BtlSetSpecialMove(1, cornell, 2, CMND_GET_HASH("whd0005a"), 5);
    BtlSetSpecialMove(1, cornell, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, cornell, 4, CMND_GET_HASH("whp0029"), 1);

    // harvard
    BtlSetSpecialMove(1, harvard, 0, CMND_GET_HASH("who0016a"), 5);
    BtlSetSpecialMove(1, harvard, 1, CMND_GET_HASH("whd0005a"), 5);
    BtlSetSpecialMove(1, harvard, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, harvard, 3, CMND_GET_HASH("whp0029"), 1);

    // oxford
    BtlSetSpecialMove(1, oxford, 0, CMND_GET_HASH("whd0005a"), 5);
    BtlSetSpecialMove(1, oxford, 1, CMND_GET_HASH("whd0044a"), 5);
    BtlSetSpecialMove(1, oxford, 2, CMND_GET_HASH("who0016a"), 5);
    BtlSetSpecialMove(1, oxford, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, oxford, 4, CMND_GET_HASH("whp0029"), 1);

    // stanford
    BtlSetSpecialMove(1, stanford, 0, CMND_GET_HASH("who0016a"), 5);
    BtlSetSpecialMove(1, stanford, 1, CMND_GET_HASH("who0071a"), 5);
    BtlSetSpecialMove(1, stanford, 2, CMND_GET_HASH("whd0005a"), 5);
    BtlSetSpecialMove(1, stanford, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, stanford, 4, CMND_GET_HASH("whp0029"), 1);

    // columbia
    BtlSetSpecialMove(1, columbia, 0, CMND_GET_HASH("whs0006a"), 4);
    BtlSetSpecialMove(1, columbia, 1, CMND_GET_HASH("whs0005a"), 5);
    BtlSetSpecialMove(1, columbia, 2, CMND_GET_HASH("who0014a"), 4)
    BtlSetSpecialMove(1, columbia, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, columbia, 4, CMND_GET_HASH("whp0033"), 1);

    // remington
    BtlSetSpecialMove(1, remington, 0, CMND_GET_HASH("whs0006a"), 4);
    BtlSetSpecialMove(1, remington, 1, CMND_GET_HASH("whs0005a"), 5);
    BtlSetSpecialMove(1, remington, 2, CMND_GET_HASH("who0014a"), 4)
    BtlSetSpecialMove(1, remington, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, remington, 4, CMND_GET_HASH("whp0032"), 1);

    // featherstonhaugh
    BtlSetSpecialMove(1, featherstonhaugh, 0, CMND_GET_HASH("whk0035a"), 4);
    BtlSetSpecialMove(1, featherstonhaugh, 1, CMND_GET_HASH("whk0068a"), 5);
    BtlSetSpecialMove(1, featherstonhaugh, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, featherstonhaugh, 3, CMND_GET_HASH("whp0029"), 1);

    // ascot
    BtlSetSpecialMove(1, ascot, 0, CMND_GET_HASH("whd0005a"), 5);
    BtlSetSpecialMove(1, ascot, 1, CMND_GET_HASH("whd0050a"), 5);
    BtlSetSpecialMove(1, ascot, 2, CMND_GET_HASH("who0016a"), 5);
    BtlSetSpecialMove(1, ascot, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, ascot, 4, CMND_GET_HASH("whp0029"), 1);

    // stjohn
    BtlSetSpecialMove(1, stjohn, 0, CMND_GET_HASH("whd0005a"), 5);
    BtlSetSpecialMove(1, stjohn, 1, CMND_GET_HASH("whd0031a"), 4);
    BtlSetSpecialMove(1, stjohn, 2, CMND_GET_HASH("who0016a"), 5);
    BtlSetSpecialMove(1, stjohn, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, stjohn, 4, CMND_GET_HASH("whp0029"), 1);

    // wales
    BtlSetSpecialMove(1, wales, 0, CMND_GET_HASH("whs0006a"), 4);
    BtlSetSpecialMove(1, wales, 1, CMND_GET_HASH("whs0005a"), 5);
    BtlSetSpecialMove(1, wales, 2, CMND_GET_HASH("who0014a"), 4)
    BtlSetSpecialMove(1, wales, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, wales, 4, CMND_GET_HASH("whp0033"), 1);

    // york
    BtlSetSpecialMove(1, york, 0, CMND_GET_HASH("who0016a"), 5);
    BtlSetSpecialMove(1, york, 1, CMND_GET_HASH("whd0005a"), 5);
    BtlSetSpecialMove(1, york, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, york, 3, CMND_GET_HASH("whp0029"), 1);

};

BtlSetting <- function () {

    GiveChronoStonesGalaxyUniform(0);
    if (CMND_GET_GLOBAL_BIT_FLAG(1750)) {
		SwapUniform(0);
	}
	GiveSpecialUniformToPlayer(0);

    BtlSetAvatarLevel(1, remington, 6);
    BtlSetAvatarLevel(1, yale, 6);
    BtlSetAvatar(1, princeton, CMND_GET_HASH("ck0039"), 6);
    BtlSetAvatar(1, columbia, CMND_GET_HASH("ck0038"), 6);

    CMND_TRAIN_RIVAL_PLAYER(princeton, [90, 40, 40, 50, 36, 46, 110, 64], ["Catch", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(yale, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(remington, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(dartmouth, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(cambridge, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(eton, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Dribble", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(cornell, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(harvard, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(oxford, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Catch", "Block", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(stanford, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(columbia, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);

    CMND_TRAIN_RIVAL_PLAYER(featherstonhaugh, [90, 40, 40, 50, 36, 46, 110, 64], ["Catch", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(ascot, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(stjohn, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(wales, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(york, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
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
