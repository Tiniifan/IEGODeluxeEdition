canthrup <- "para_cp0499";
fuss <- "para_cp0500";
waters <- "para_cp0512";
innwater <- "para_cp0511";
errer <- "para_cp0501";
thrope <- "para_cp0507";
walker <- "para_cp0515";
drakul <- "para_cp0864";
kayon <- "para_cp0509";
vulpeen <- "para_cp0863";
flexion <- "para_cp0520";
sizor <- "para_cp0510";
omann <- "para_cp0502";
fogg <- "para_cp0513";
selene <- "para_cp0503";
stake <- "para_cp0519";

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
	// canthrup
    BtlSetSpecialMove(1, canthrup, 0, CMND_GET_HASH("whk0016"), 4);
    BtlSetSpecialMove(1, canthrup, 1, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, canthrup, 2, CMND_GET_HASH("whd0013"), 5);
    BtlSetSpecialMove(1, canthrup, 3, CMND_GET_HASH("whk0017"), 5);
    BtlSetSpecialMove(1, canthrup, 4, CMND_GET_HASH("whp0019"), 1);

	// fuss
    BtlSetSpecialMove(1, fuss, 0, CMND_GET_HASH("whd0009"), 5);
    BtlSetSpecialMove(1, fuss, 1, CMND_GET_HASH("who0036"), 5);
    BtlSetSpecialMove(1, fuss, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, fuss, 3, CMND_GET_HASH("whd0018"), 5);
    BtlSetSpecialMove(1, fuss, 4, CMND_GET_HASH("whp0019"), 1);

	// waters
    BtlSetSpecialMove(1, waters, 0, CMND_GET_HASH("whd0018"), 5);
    BtlSetSpecialMove(1, waters, 1, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, waters, 2, CMND_GET_HASH("who0035"), 4);
    BtlSetSpecialMove(1, waters, 3, CMND_GET_HASH("whd0022"), 5);
    BtlSetSpecialMove(1, waters, 4, CMND_GET_HASH("whp0019"), 1);

	// innwater
    BtlSetSpecialMove(1, innwater, 0, CMND_GET_HASH("whd0022"), 5);
    BtlSetSpecialMove(1, innwater, 1, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, innwater, 2, CMND_GET_HASH("who0055"), 5);
    BtlSetSpecialMove(1, innwater, 3, CMND_GET_HASH("whd0009"), 5);
    BtlSetSpecialMove(1, innwater, 4, CMND_GET_HASH("whp0019"), 1);

	// errer
    BtlSetSpecialMove(1, errer, 0, CMND_GET_HASH("whd0009"), 5);
    BtlSetSpecialMove(1, errer, 1, CMND_GET_HASH("who0001"), 4);
    BtlSetSpecialMove(1, errer, 2, CMND_GET_HASH("whd0062"), 4);
    BtlSetSpecialMove(1, errer, 3, CMND_GET_HASH("whd0034"), 5);
    BtlSetSpecialMove(1, errer, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, errer, 5, CMND_GET_HASH("whp0019"), 1);

	// thrope
    BtlSetSpecialMove(1, thrope, 0, CMND_GET_HASH("whs0065"), 5);
    BtlSetSpecialMove(1, thrope, 1, CMND_GET_HASH("who0036"), 5);
    BtlSetSpecialMove(1, thrope, 2, CMND_GET_HASH("whs0068"), 5);
    BtlSetSpecialMove(1, thrope, 3, CMND_GET_HASH("whs0048"), 4);
    BtlSetSpecialMove(1, thrope, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, thrope, 5, CMND_GET_HASH("whp0019"), 1);

	// walker
    BtlSetSpecialMove(1, walker, 0, CMND_GET_HASH("who0012"), 5);
    BtlSetSpecialMove(1, walker, 1, CMND_GET_HASH("whd0028"), 5);
    BtlSetSpecialMove(1, walker, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, walker, 3, CMND_GET_HASH("who0039"), 5);
    BtlSetSpecialMove(1, walker, 4, CMND_GET_HASH("whp0019"), 1);

	// drakul
    BtlSetSpecialMove(1, drakul, 0, CMND_GET_HASH("whs0085"), 5);
    BtlSetSpecialMove(1, drakul, 1, CMND_GET_HASH("who0059"), 5);
    BtlSetSpecialMove(1, drakul, 2, CMND_GET_HASH("whs0123"), 5);
    BtlSetSpecialMove(1, drakul, 3, CMND_GET_HASH("whs0086"), 5);
    BtlSetSpecialMove(1, drakul, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, drakul, 5, CMND_GET_HASH("whp0019"), 1);

	// kayon
    BtlSetSpecialMove(1, kayon, 0, CMND_GET_HASH("whs0016"), 5);
    BtlSetSpecialMove(1, kayon, 1, CMND_GET_HASH("who0021"), 4);
    BtlSetSpecialMove(1, kayon, 2, CMND_GET_HASH("whs0068"), 5);
    BtlSetSpecialMove(1, kayon, 3, CMND_GET_HASH("whs0084"), 4);
    BtlSetSpecialMove(1, kayon, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, kayon, 5, CMND_GET_HASH("whp0019"), 1);

	// vulpeen
    BtlSetSpecialMove(1, vulpeen, 0, CMND_GET_HASH("whs0084"), 4);
    BtlSetSpecialMove(1, vulpeen, 1, CMND_GET_HASH("who0060"), 4);
    BtlSetSpecialMove(1, vulpeen, 2, CMND_GET_HASH("whs0080"), 4);
    BtlSetSpecialMove(1, vulpeen, 3, CMND_GET_HASH("whs0086"), 5);
    BtlSetSpecialMove(1, vulpeen, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, vulpeen, 5, CMND_GET_HASH("whp0019"), 1);

	// flexion
    BtlSetSpecialMove(1, flexion, 0, CMND_GET_HASH("whs0006"), 4);
    BtlSetSpecialMove(1, flexion, 1, CMND_GET_HASH("who0043"), 4);
    BtlSetSpecialMove(1, flexion, 2, CMND_GET_HASH("whs0073"), 5);
    BtlSetSpecialMove(1, flexion, 3, CMND_GET_HASH("whs0060"), 5);
    BtlSetSpecialMove(1, flexion, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, flexion, 5, CMND_GET_HASH("whp0019"), 1);

	// sizor
    BtlSetSpecialMove(1, sizor, 0, CMND_GET_HASH("whk0018"), 5);
    BtlSetSpecialMove(1, sizor, 1, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, sizor, 2, CMND_GET_HASH("whd0029"), 5);
    BtlSetSpecialMove(1, sizor, 3, CMND_GET_HASH("whk0035"), 4);
    BtlSetSpecialMove(1, sizor, 4, CMND_GET_HASH("whp0019"), 1);

	// omann
    BtlSetSpecialMove(1, omann, 0, CMND_GET_HASH("who0036"), 5);
    BtlSetSpecialMove(1, omann, 1, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, omann, 2, CMND_GET_HASH("whd0026"), 5);
    BtlSetSpecialMove(1, omann, 3, CMND_GET_HASH("who0033"), 4);
    BtlSetSpecialMove(1, omann, 4, CMND_GET_HASH("whp0019"), 1);

	// fogg
    BtlSetSpecialMove(1, fogg, 0, CMND_GET_HASH("whd0022"), 5);
    BtlSetSpecialMove(1, fogg, 1, CMND_GET_HASH("who0015"), 5);
    BtlSetSpecialMove(1, fogg, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, fogg, 3, CMND_GET_HASH("whd0034"), 5);
    BtlSetSpecialMove(1, fogg, 4, CMND_GET_HASH("whp0019"), 1);

	// selene
    BtlSetSpecialMove(1, selene, 0, CMND_GET_HASH("who0036"), 5);
    BtlSetSpecialMove(1, selene, 1, CMND_GET_HASH("whd0039"), 5);
    BtlSetSpecialMove(1, selene, 2, CMND_GET_HASH("who0057"), 4);
    BtlSetSpecialMove(1, selene, 3, CMND_GET_HASH("whd0018"), 5);
    BtlSetSpecialMove(1, selene, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, selene, 5, CMND_GET_HASH("whp0019"), 1);

	// stake
    BtlSetSpecialMove(1, stake, 0, CMND_GET_HASH("whs0045"), 5);
    BtlSetSpecialMove(1, stake, 1, CMND_GET_HASH("who0020"), 4);
    BtlSetSpecialMove(1, stake, 2, CMND_GET_HASH("whs0021"), 5);
    BtlSetSpecialMove(1, stake, 3, CMND_GET_HASH("whs0085"), 5);
    BtlSetSpecialMove(1, stake, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, stake, 5, CMND_GET_HASH("whp0019"), 1);
};

BtlSetting <- function () {

    GiveChronoStonesGalaxyUniform(0);
	if (CMND_GET_GLOBAL_BIT_FLAG(1750)) {
		SwapUniform(0);
	}
	GiveSpecialUniformToPlayer(0);

    BtlSetAvatarLevel(1, canthrup, 6);
    BtlSetAvatarLevel(1, fuss, 6);
    BtlSetAvatarLevel(1, innwater, 6);
    BtlSetAvatarLevel(1, errer, 6);
    BtlSetAvatarLevel(1, thrope, 6);
    BtlSetAvatarLevel(1, walker, 6);
    BtlSetAvatarLevel(1, drakul, 6);
    BtlSetAvatarLevel(1, kayon, 6);
    BtlSetAvatarLevel(1, vulpeen, 6);
    BtlSetAvatarLevel(1, flexion, 6);
    BtlSetAvatarLevel(1, sizor, 6);
    BtlSetAvatarLevel(1, stake, 6);

    CMND_TRAIN_RIVAL_PLAYER(canthrup, [90, 40, 40, 50, 36, 46, 110, 64], ["Catch", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(fuss, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(waters, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(innwater, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(errer, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(thrope, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(walker, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(drakul, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Kick"]);
    CMND_TRAIN_RIVAL_PLAYER(kayon, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(vulpeen, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(flexion, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(sizor, [90, 40, 40, 50, 36, 46, 110, 64], ["Catch", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(omann, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(fogg, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(selene, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(stake, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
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
