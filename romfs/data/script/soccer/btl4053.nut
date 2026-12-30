cinquedea <- "para_cp0321";
quintet <- "para_cp0322";
viisi <- "para_cp0323";
chek <- "para_cp0324";
cinco <- "para_cp0325";
delafunfe <- "para_cp0326";
flores <- "para_cp0327";
cinquini <- "para_cp0328";
saviola <- "para_cp0329";
quintola <- "para_cp0330";
pentona <- "para_cp0331";
epsilon <- "para_cp0332";
wu <- "para_cp0333";
vandevijf <- "para_cp0334";
fem <- "para_cp0335";
khamsa <- "para_cp0336";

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

	// cinquedea
    BtlSetSpecialMove(1, cinquedea, 0, CMND_GET_HASH("whk0011a"), 5);
    BtlSetSpecialMove(1, cinquedea, 1, CMND_GET_HASH("whk0018a"), 5);
    BtlSetSpecialMove(1, cinquedea, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, cinquedea, 3, CMND_GET_HASH("whp0031"), 1);

    // quintet
    BtlSetSpecialMove(1, quintet, 0, CMND_GET_HASH("whd0019a"), 5);
    BtlSetSpecialMove(1, quintet, 1, CMND_GET_HASH("whd0009a"), 5);
    BtlSetSpecialMove(1, quintet, 2, CMND_GET_HASH("who0019a"), 5);
    BtlSetSpecialMove(1, quintet, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, quintet, 4, CMND_GET_HASH("whp0031"), 1);

    // viisi
    BtlSetSpecialMove(1, viisi, 0, CMND_GET_HASH("whd0019a"), 5);
    BtlSetSpecialMove(1, viisi, 1, CMND_GET_HASH("whd0009a"), 5);
    BtlSetSpecialMove(1, viisi, 2, CMND_GET_HASH("who0019a"), 5);
    BtlSetSpecialMove(1, viisi, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, viisi, 4, CMND_GET_HASH("whp0029"), 1);

    // chek
    BtlSetSpecialMove(1, chek, 0, CMND_GET_HASH("who0019a"), 5);
    BtlSetSpecialMove(1, chek, 1, CMND_GET_HASH("who0021a"), 4);
    BtlSetSpecialMove(1, chek, 2, CMND_GET_HASH("whd0019a"), 5);
    BtlSetSpecialMove(1, chek, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, chek, 4, CMND_GET_HASH("whp0031"), 1);

    // cinco
    BtlSetSpecialMove(1, cinco, 0, CMND_GET_HASH("who0019a"), 5);
    BtlSetSpecialMove(1, cinco, 1, CMND_GET_HASH("who0010a"), 5);
    BtlSetSpecialMove(1, cinco, 2, CMND_GET_HASH("whd0019a"), 5);
    BtlSetSpecialMove(1, cinco, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, cinco, 4, CMND_GET_HASH("whp0033"), 1);

    // delafunfe
    BtlSetSpecialMove(1, delafunfe, 0, CMND_GET_HASH("who0019a"), 5);
    BtlSetSpecialMove(1, delafunfe, 1, CMND_GET_HASH("who0017a"), 5);
    BtlSetSpecialMove(1, delafunfe, 2, CMND_GET_HASH("whd0019a"), 5);
    BtlSetSpecialMove(1, delafunfe, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, delafunfe, 4, CMND_GET_HASH("whp0031"), 1);

    // flores
    BtlSetSpecialMove(1, flores, 0, CMND_GET_HASH("whs0020a"), 5);
    BtlSetSpecialMove(1, flores, 1, CMND_GET_HASH("who0019a"), 5);
    BtlSetSpecialMove(1, flores, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, flores, 3, CMND_GET_HASH("whp0031"), 1);

    // cinquini
    BtlSetSpecialMove(1, cinquini, 0, CMND_GET_HASH("whs0020a"), 5);
    BtlSetSpecialMove(1, cinquini, 1, CMND_GET_HASH("whs0012a"), 5);
    BtlSetSpecialMove(1, cinquini, 2, CMND_GET_HASH("who0019a"), 5);
    BtlSetSpecialMove(1, cinquini, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, cinquini, 4, CMND_GET_HASH("whp0031"), 1);

    // saviola
    BtlSetSpecialMove(1, saviola, 0, CMND_GET_HASH("who0019a"), 5);
    BtlSetSpecialMove(1, saviola, 1, CMND_GET_HASH("whd0019a"), 5);
    BtlSetSpecialMove(1, saviola, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, saviola, 3, CMND_GET_HASH("whp0031"), 1);

    // quintola
    BtlSetSpecialMove(1, quintola, 0, CMND_GET_HASH("whs0020a"), 5);
    BtlSetSpecialMove(1, quintola, 1, CMND_GET_HASH("who0019a"), 5);
    BtlSetSpecialMove(1, quintola, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, quintola, 3, CMND_GET_HASH("whp0031"), 1);

    // pentona
    BtlSetSpecialMove(1, pentona, 0, CMND_GET_HASH("whs0020a"), 5);
    BtlSetSpecialMove(1, pentona, 1, CMND_GET_HASH("who0019a"), 5);
    BtlSetSpecialMove(1, pentona, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, pentona, 3, CMND_GET_HASH("whp0031"), 1);

    // epsilon
    BtlSetSpecialMove(1, epsilon, 0, CMND_GET_HASH("whk0011a"), 5);
    BtlSetSpecialMove(1, epsilon, 1, CMND_GET_HASH("whk0018a"), 5);
    BtlSetSpecialMove(1, epsilon, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, epsilon, 3, CMND_GET_HASH("whp0031"), 1);

    // wu
    BtlSetSpecialMove(1, wu, 0, CMND_GET_HASH("who0019a"), 5);
    BtlSetSpecialMove(1, wu, 1, CMND_GET_HASH("who0017a"), 5);
    BtlSetSpecialMove(1, wu, 2, CMND_GET_HASH("whd0019a"), 5);
    BtlSetSpecialMove(1, wu, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, wu, 4, CMND_GET_HASH("whp0031"), 1);

    // vandevijf
    BtlSetSpecialMove(1, vandevijf, 0, CMND_GET_HASH("whs0020a"), 5);
    BtlSetSpecialMove(1, vandevijf, 1, CMND_GET_HASH("who0019a"), 5);
    BtlSetSpecialMove(1, vandevijf, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, vandevijf, 3, CMND_GET_HASH("whp0031"), 1);

    // fem
    BtlSetSpecialMove(1, fem, 0, CMND_GET_HASH("who0019a"), 5);
    BtlSetSpecialMove(1, fem, 1, CMND_GET_HASH("whd0019a"), 5);
    BtlSetSpecialMove(1, fem, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, fem, 3, CMND_GET_HASH("whp0031"), 1);

    // khamsa
    BtlSetSpecialMove(1, khamsa, 0, CMND_GET_HASH("whd0019a"), 5);
    BtlSetSpecialMove(1, khamsa, 1, CMND_GET_HASH("who0019a"), 5);
    BtlSetSpecialMove(1, khamsa, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, khamsa, 3, CMND_GET_HASH("whp0031"), 1);

};

BtlSetting <- function () {

    GiveChronoStonesGalaxyUniform(0);
    if (CMND_GET_GLOBAL_BIT_FLAG(1750)) {
		SwapUniform(0);
	}
	GiveSpecialUniformToPlayer(0);

    BtlRemoveAvatar(1, quintet);
    BtlRemoveAvatar(1, viisi);
    BtlRemoveAvatar(1, chek);
    BtlRemoveAvatar(1, cinco);
    BtlRemoveAvatar(1, delafunfe);
    BtlRemoveAvatar(1, flores);
    BtlRemoveAvatar(1, cinquini);
    BtlRemoveAvatar(1, saviola);
    BtlRemoveAvatar(1, quintola);
    BtlRemoveAvatar(1, quintet);
    BtlSetAvatarLevel(1, cinquedea, 6);
    BtlSetAvatar(1, pentona, CMND_GET_HASH("ck0054"), 6);
    BtlSetAvatar(1, quintet, CMND_GET_HASH("ck0020"), 6);

    CMND_TRAIN_RIVAL_PLAYER(cinquedea, [90, 40, 40, 50, 36, 46, 110, 64], ["Catch", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(quintet, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(viisi, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(chek, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(delafunfe, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(flores, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(cinquini, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(saviola, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(quintola, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(pentona, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(cinco, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);

    CMND_TRAIN_RIVAL_PLAYER(epsilon, [90, 40, 40, 50, 36, 46, 110, 64], ["Catch", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(wu, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(fem, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(vandevijf, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(khamsa, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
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
