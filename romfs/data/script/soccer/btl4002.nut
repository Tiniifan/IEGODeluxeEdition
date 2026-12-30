gazen <- "para_cp0261";
kitagami <- "para_cp0262";
ashiguro <- "para_cp0263";
yabe <- "para_cp0264";
kano <- "para_cp0265";
asama <- "para_cp0266";
santetsu <- "para_cp0267";
ochimura <- "para_cp0268";
kudo <- "para_cp0269";
inaba <- "para_cp0270";
korin <- "para_cp0271";
ujiki <- "para_cp0272";
doshin <- "para_cp0273";
yazu <- "para_cp0274";
ayabe <- "para_cp0275";
hayama <- "para_cp0276";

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
	// gazen
    BtlSetSpecialMove(1, gazen, 0, CMND_GET_HASH("whk0034"), 4);
    BtlSetSpecialMove(1, gazen, 1, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, gazen, 2, CMND_GET_HASH("whk0033"), 4);
    BtlSetSpecialMove(1, gazen, 3, CMND_GET_HASH("whk0007"), 4);
    BtlSetSpecialMove(1, gazen, 4, CMND_GET_HASH("whp0019"), 1);

	// kitagami
    BtlSetSpecialMove(1, kitagami, 0, CMND_GET_HASH("whd0040"), 4);
    BtlSetSpecialMove(1, kitagami, 1, CMND_GET_HASH("whd0023"), 4);
    BtlSetSpecialMove(1, kitagami, 2, CMND_GET_HASH("who0037"), 4);
    BtlSetSpecialMove(1, kitagami, 3, CMND_GET_HASH("whd0028"), 5);
    BtlSetSpecialMove(1, kitagami, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, kitagami, 5, CMND_GET_HASH("whp0019"), 1);

	// ashiguro
    BtlSetSpecialMove(1, ashiguro, 0, CMND_GET_HASH("whd0040"), 4);
    BtlSetSpecialMove(1, ashiguro, 1, CMND_GET_HASH("who0038"), 4);
    BtlSetSpecialMove(1, ashiguro, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, ashiguro, 3, CMND_GET_HASH("whs0061"), 5);
    BtlSetSpecialMove(1, ashiguro, 4, CMND_GET_HASH("whp0019"), 1);

	// yabe
    BtlSetSpecialMove(1, yabe, 0, CMND_GET_HASH("whd0040"), 4);
    BtlSetSpecialMove(1, yabe, 1, CMND_GET_HASH("whs0106"), 4);
    BtlSetSpecialMove(1, yabe, 2, CMND_GET_HASH("whk0034"), 4);
    BtlSetSpecialMove(1, yabe, 3, CMND_GET_HASH("whs0054"), 4);
    BtlSetSpecialMove(1, yabe, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, yabe, 5, CMND_GET_HASH("whp0019"), 1);

	// kano
    BtlSetSpecialMove(1, kano, 0, CMND_GET_HASH("who0037"), 4);
    BtlSetSpecialMove(1, kano, 1, CMND_GET_HASH("whd0002"), 5);
    BtlSetSpecialMove(1, kano, 2, CMND_GET_HASH("whd0038"), 4);
    BtlSetSpecialMove(1, kano, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, kano, 4, CMND_GET_HASH("whp0019"), 1);

	// asama
    BtlSetSpecialMove(1, asama, 0, CMND_GET_HASH("who0037"), 4);
    BtlSetSpecialMove(1, asama, 1, CMND_GET_HASH("whd0023"), 4);
    BtlSetSpecialMove(1, asama, 2, CMND_GET_HASH("who0003"), 4);
    BtlSetSpecialMove(1, asama, 3, CMND_GET_HASH("who0001"), 4);
    BtlSetSpecialMove(1, asama, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, asama, 5, CMND_GET_HASH("whp0019"), 1);

	// santetsu
    BtlSetSpecialMove(1, santetsu, 0, CMND_GET_HASH("who0037"), 4);
    BtlSetSpecialMove(1, santetsu, 1, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, santetsu, 2, CMND_GET_HASH("whp0019"), 1);
    BtlSetSpecialMove(1, santetsu, 3, CMND_GET_HASH("whs0051"), 4);

	// ochimura
    BtlSetSpecialMove(1, ochimura, 0, CMND_GET_HASH("who0037"), 4);
    BtlSetSpecialMove(1, ochimura, 1, CMND_GET_HASH("whd0004"), 4);
    BtlSetSpecialMove(1, ochimura, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, ochimura, 3, CMND_GET_HASH("who0053"), 4);
    BtlSetSpecialMove(1, ochimura, 4, CMND_GET_HASH("whp0019"), 1);

	// kudo
    BtlSetSpecialMove(1, kudo, 0, CMND_GET_HASH("who0037"), 4);
    BtlSetSpecialMove(1, kudo, 1, CMND_GET_HASH("whs0054"), 4);
    BtlSetSpecialMove(1, kudo, 2, CMND_GET_HASH("who0004"), 5);
    BtlSetSpecialMove(1, kudo, 3, CMND_GET_HASH("who0041"), 5);
    BtlSetSpecialMove(1, kudo, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, kudo, 5, CMND_GET_HASH("whp0019"), 1);

	// inaba
    BtlSetSpecialMove(1, inaba, 0, CMND_GET_HASH("whs0054"), 4);
    BtlSetSpecialMove(1, inaba, 1, CMND_GET_HASH("who0037"), 4);
    BtlSetSpecialMove(1, inaba, 2, CMND_GET_HASH("whd0023"), 4);
    BtlSetSpecialMove(1, inaba, 3, CMND_GET_HASH("whs0030"), 4);
    BtlSetSpecialMove(1, inaba, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, inaba, 5, CMND_GET_HASH("whp0019"), 1);

	// korin
    BtlSetSpecialMove(1, korin, 0, CMND_GET_HASH("whs0054"), 4);
    BtlSetSpecialMove(1, korin, 1, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, korin, 2, CMND_GET_HASH("whs0008"), 4);
    BtlSetSpecialMove(1, korin, 3, CMND_GET_HASH("whs0076"), 4);
    BtlSetSpecialMove(1, korin, 4, CMND_GET_HASH("whp0019"), 1);

	// ujiki
    BtlSetSpecialMove(1, ujiki, 0, CMND_GET_HASH("whk0034"), 4);
    BtlSetSpecialMove(1, ujiki, 1, CMND_GET_HASH("who0041"), 5);
    BtlSetSpecialMove(1, ujiki, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, ujiki, 3, CMND_GET_HASH("whs0025"), 5);
    BtlSetSpecialMove(1, ujiki, 4, CMND_GET_HASH("whp0019"), 1);

	// doshin
    BtlSetSpecialMove(1, doshin, 0, CMND_GET_HASH("who0037"), 4);
    BtlSetSpecialMove(1, doshin, 1, CMND_GET_HASH("whd0038"), 4);
    BtlSetSpecialMove(1, doshin, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, doshin, 3, CMND_GET_HASH("whd0040"), 4);
    BtlSetSpecialMove(1, doshin, 4, CMND_GET_HASH("whp0019"), 1);

	// yazu
    BtlSetSpecialMove(1, yazu, 0, CMND_GET_HASH("who0003"), 4);
    BtlSetSpecialMove(1, yazu, 1, CMND_GET_HASH("whd0023"), 4);
    BtlSetSpecialMove(1, yazu, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, yazu, 3, CMND_GET_HASH("whd0028"), 5);
    BtlSetSpecialMove(1, yazu, 4, CMND_GET_HASH("whp0019"), 1);

	// ayabe
    BtlSetSpecialMove(1, ayabe, 0, CMND_GET_HASH("whs0054"), 4);
    BtlSetSpecialMove(1, ayabe, 1, CMND_GET_HASH("who0041"), 5);
    BtlSetSpecialMove(1, ayabe, 2, CMND_GET_HASH("who0037"), 4);
    BtlSetSpecialMove(1, ayabe, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, ayabe, 4, CMND_GET_HASH("whp0019"), 1);

	// hayama
    BtlSetSpecialMove(1, hayama, 0, CMND_GET_HASH("whs0054"), 4);
    BtlSetSpecialMove(1, hayama, 1, CMND_GET_HASH("who0003"), 4);
    BtlSetSpecialMove(1, hayama, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, hayama, 3, CMND_GET_HASH("who0021"), 4);
    BtlSetSpecialMove(1, hayama, 4, CMND_GET_HASH("whp0019"), 1);
};

BtlSetting <- function () {

    GiveChronoStonesGalaxyUniform(0);
    if (CMND_GET_GLOBAL_BIT_FLAG(1750)) {
		SwapUniform(0);
	}
	GiveSpecialUniformToPlayer(0);

    BtlSetAvatarLevel(1, gazen, 6);
    BtlSetAvatarLevel(1, inaba, 6);
    CMND_TRAIN_RIVAL_PLAYER(gazen, [90, 40, 40, 50, 36, 46, 110, 64], ["Catch", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(kitagami, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(ashiguro, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(yabe, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(kano, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(asama, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(santetsu, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(ochimura, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(kudo, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(inaba, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(korin, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(ujiki, [90, 40, 40, 50, 36, 46, 110, 64], ["Catch", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(doshin, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(yazu, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(ayabe, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(hayama, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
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
