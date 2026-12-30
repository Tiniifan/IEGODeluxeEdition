kohlt <- "para_cp0485";
eidah <- "para_cp0486";
hamstah <- "para_cp0487";
mouton <- "para_cp0488";
swihn <- "para_cp0489";
felis <- "para_cp0490";
psitta <- "para_cp0491";
mehr <- "para_cp0461";
ghiris <- "para_cp0462";
simeon <- "para_cp0492";
canis <- "para_cp0493";
sinapis <- "para_cp0494";
chincha <- "para_cp0495";
vora <- "para_cp0496";
snoshu <- "para_cp0497";
rosmarus <- "para_cp0498";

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
	// kohlt
    BtlSetSpecialMove(1, kohlt, 0, CMND_GET_HASH("whk0023"), 4);
    BtlSetSpecialMove(1, kohlt, 1, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, kohlt, 2, CMND_GET_HASH("whd0013"), 5);
    BtlSetSpecialMove(1, kohlt, 3, CMND_GET_HASH("whk0016"), 4);
    BtlSetSpecialMove(1, kohlt, 4, CMND_GET_HASH("whp0019"), 1);

	// eidah
    BtlSetSpecialMove(1, eidah, 0, CMND_GET_HASH("whd0044"), 5);
    BtlSetSpecialMove(1, eidah, 1, CMND_GET_HASH("whs0104"), 5);
    BtlSetSpecialMove(1, eidah, 2, CMND_GET_HASH("whd0001"), 4);
    BtlSetSpecialMove(1, eidah, 3, CMND_GET_HASH("whd0022"), 5);
    BtlSetSpecialMove(1, eidah, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, eidah, 5, CMND_GET_HASH("whp0019"), 1);

	// hamstah
    BtlSetSpecialMove(1, hamstah, 0, CMND_GET_HASH("whd0044"), 5);
    BtlSetSpecialMove(1, hamstah, 1, CMND_GET_HASH("whd0029"), 5);
    BtlSetSpecialMove(1, hamstah, 2, CMND_GET_HASH("who0030"), 5);
    BtlSetSpecialMove(1, hamstah, 3, CMND_GET_HASH("whd0003"), 5);
    BtlSetSpecialMove(1, hamstah, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, hamstah, 5, CMND_GET_HASH("whp0019"), 1);

	// mouton
    BtlSetSpecialMove(1, mouton, 0, CMND_GET_HASH("whd0044"), 5);
    BtlSetSpecialMove(1, mouton, 1, CMND_GET_HASH("whd0023"), 4);
    BtlSetSpecialMove(1, mouton, 2, CMND_GET_HASH("who0009"), 4);
    BtlSetSpecialMove(1, mouton, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, mouton, 4, CMND_GET_HASH("whp0019"), 1);

	// swihn
    BtlSetSpecialMove(1, swihn, 0, CMND_GET_HASH("who0032"), 5);
    BtlSetSpecialMove(1, swihn, 1, CMND_GET_HASH("who0056"), 5);
    BtlSetSpecialMove(1, swihn, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, swihn, 3, CMND_GET_HASH("whs0109"), 5);
    BtlSetSpecialMove(1, swihn, 4, CMND_GET_HASH("whp0019"), 1);

	// felis
    BtlSetSpecialMove(1, felis, 0, CMND_GET_HASH("who0032"), 5);
    BtlSetSpecialMove(1, felis, 1, CMND_GET_HASH("whd0056"), 5);
    BtlSetSpecialMove(1, felis, 2, CMND_GET_HASH("whs0055"), 4);
    BtlSetSpecialMove(1, felis, 3, CMND_GET_HASH("who0014"), 4);
    BtlSetSpecialMove(1, felis, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, felis, 5, CMND_GET_HASH("whp0019"), 1);

	// psitta
    BtlSetSpecialMove(1, psitta, 0, CMND_GET_HASH("who0032"), 5);
    BtlSetSpecialMove(1, psitta, 1, CMND_GET_HASH("whs0001"), 4);
    BtlSetSpecialMove(1, psitta, 2, CMND_GET_HASH("whs0057"), 4);
    BtlSetSpecialMove(1, psitta, 3, CMND_GET_HASH("who0033"), 4);
    BtlSetSpecialMove(1, psitta, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, psitta, 5, CMND_GET_HASH("whp0019"), 1);

	// mehr
    BtlSetSpecialMove(1, mehr, 0, CMND_GET_HASH("whs0087"), 5);
    BtlSetSpecialMove(1, mehr, 1, CMND_GET_HASH("who0001"), 4);
    BtlSetSpecialMove(1, mehr, 2, CMND_GET_HASH("whd0026"), 5);
    BtlSetSpecialMove(1, mehr, 3, CMND_GET_HASH("whd0009"), 5);
    BtlSetSpecialMove(1, mehr, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, mehr, 5, CMND_GET_HASH("whp0019"), 1);

	// ghiris
    BtlSetSpecialMove(1, ghiris, 0, CMND_GET_HASH("whs0087"), 5);
    BtlSetSpecialMove(1, ghiris, 1, CMND_GET_HASH("whd0015"), 5);
    BtlSetSpecialMove(1, ghiris, 2, CMND_GET_HASH("who0016"), 5);
    BtlSetSpecialMove(1, ghiris, 3, CMND_GET_HASH("whd0034"), 5);
    BtlSetSpecialMove(1, ghiris, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, ghiris, 5, CMND_GET_HASH("whp0019"), 1);

	// simeon
    BtlSetSpecialMove(1, simeon, 0, CMND_GET_HASH("whs0078"), 5);
    BtlSetSpecialMove(1, simeon, 1, CMND_GET_HASH("who0045"), 5);
    BtlSetSpecialMove(1, simeon, 2, CMND_GET_HASH("who0032"), 5);
    BtlSetSpecialMove(1, simeon, 3, CMND_GET_HASH("whs0028"), 5);
    BtlSetSpecialMove(1, simeon, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, simeon, 5, CMND_GET_HASH("whp0019"), 1);

	// canis
    BtlSetSpecialMove(1, canis, 0, CMND_GET_HASH("whs0068"), 5);
    BtlSetSpecialMove(1, canis, 1, CMND_GET_HASH("who0026"), 5);
    BtlSetSpecialMove(1, canis, 2, CMND_GET_HASH("whs0029"), 5);
    BtlSetSpecialMove(1, canis, 3, CMND_GET_HASH("whs0045"), 5);
    BtlSetSpecialMove(1, canis, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, canis, 5, CMND_GET_HASH("whp0019"), 1);

	// sinapis
    BtlSetSpecialMove(1, sinapis, 0, CMND_GET_HASH("whk0023"), 4);
    BtlSetSpecialMove(1, sinapis, 1, CMND_GET_HASH("whk0005"), 5);
    BtlSetSpecialMove(1, sinapis, 2, CMND_GET_HASH("whk0048"), 5);
    BtlSetSpecialMove(1, sinapis, 3, CMND_GET_HASH("whk0002"), 5);
    BtlSetSpecialMove(1, sinapis, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, sinapis, 5, CMND_GET_HASH("whp0019"), 1);

	// chincha
    BtlSetSpecialMove(1, chincha, 0, CMND_GET_HASH("whd0044"), 5);
    BtlSetSpecialMove(1, chincha, 1, CMND_GET_HASH("who0005"), 4);
    BtlSetSpecialMove(1, chincha, 2, CMND_GET_HASH("whd0008"), 5);
    BtlSetSpecialMove(1, chincha, 3, CMND_GET_HASH("whd0005"), 5);
    BtlSetSpecialMove(1, chincha, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, chincha, 5, CMND_GET_HASH("whp0019"), 1);

	// vora
    BtlSetSpecialMove(1, vora, 0, CMND_GET_HASH("who0032"), 5);
    BtlSetSpecialMove(1, vora, 1, CMND_GET_HASH("who0060"), 4);
    BtlSetSpecialMove(1, vora, 2, CMND_GET_HASH("whs0055"), 4);
    BtlSetSpecialMove(1, vora, 3, CMND_GET_HASH("who0017"), 5);
    BtlSetSpecialMove(1, vora, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, vora, 5, CMND_GET_HASH("whp0019"), 1);

	// snoshu
    BtlSetSpecialMove(1, snoshu, 0, CMND_GET_HASH("who0032"), 5);
    BtlSetSpecialMove(1, snoshu, 1, CMND_GET_HASH("whs0037"), 5);
    BtlSetSpecialMove(1, snoshu, 2, CMND_GET_HASH("whd0011"), 4);
    BtlSetSpecialMove(1, snoshu, 3, CMND_GET_HASH("who0012"), 5);
    BtlSetSpecialMove(1, snoshu, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, snoshu, 5, CMND_GET_HASH("whp0019"), 1);

	// rosmarus
    BtlSetSpecialMove(1, rosmarus, 0, CMND_GET_HASH("whs0059"), 4);
    BtlSetSpecialMove(1, rosmarus, 1, CMND_GET_HASH("whs0102"), 4);
    BtlSetSpecialMove(1, rosmarus, 2, CMND_GET_HASH("whd0020"), 5);
    BtlSetSpecialMove(1, rosmarus, 3, CMND_GET_HASH("whk0015"), 5);
    BtlSetSpecialMove(1, rosmarus, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, rosmarus, 5, CMND_GET_HASH("whp0019"), 1);
};

BtlSetting <- function () {

    GiveChronoStonesGalaxyUniform(0);
    if (CMND_GET_GLOBAL_BIT_FLAG(1750)) {
		SwapUniform(0);
	}
	GiveSpecialUniformToPlayer(0);

    BtlSetAvatarLevel(1, kohlt, 6);
    BtlSetAvatarLevel(1, hamstah, 6);
    BtlSetAvatarLevel(1, felis, 6);
    BtlSetAvatarLevel(1, mehr, 6);
    BtlSetAvatarLevel(1, ghiris, 6);
    BtlSetAvatarLevel(1, simeon, 6);
    BtlSetAvatarLevel(1, canis, 6);

    CMND_BTL_CHANGE_UNIFORM(1, simeon, 9213, 0, 0);

    CMND_TRAIN_RIVAL_PLAYER(kohlt, [90, 40, 40, 50, 36, 46, 110, 64], ["Catch", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(eidah, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(hamstah, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(mouton, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(swihn, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(felis, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(psitta, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(mehr, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(ghiris, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(simeon, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(canis, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(sinapis, [90, 40, 40, 50, 36, 46, 110, 64], ["Catch", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(chincha, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(vora, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(snoshu, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(rosmarus, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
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
