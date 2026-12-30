mark <- "para_cp0543";
samford <- "para_cp0544";
jack <- "para_cp0545";
kane <- "para_cp0546";
nathan <- "para_cp0547";
stonewall <- "para_cp0548";
jude <- "para_cp0549";
kevin <- "para_cp0550";
xavier <- "para_cp0551";
froste <- "para_cp0552";
axel <- "para_cp0553";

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
	// mark
    BtlSetSpecialMove(1, mark, 0, CMND_GET_HASH("whk0012"), 4);
    BtlSetSpecialMove(1, mark, 1, CMND_GET_HASH("whs0059"), 4);
    BtlSetSpecialMove(1, mark, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, mark, 3, CMND_GET_HASH("whk0013"), 4);
    BtlSetSpecialMove(1, mark, 4, CMND_GET_HASH("whp0019"), 1);

	// samford
    BtlSetSpecialMove(1, samford, 0, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, samford, 1, CMND_GET_HASH("whs0006"), 4);
    BtlSetSpecialMove(1, samford, 2, CMND_GET_HASH("whd0031"), 4);
    BtlSetSpecialMove(1, samford, 3, CMND_GET_HASH("whs0075"), 5);
    BtlSetSpecialMove(1, samford, 4, CMND_GET_HASH("whp0019"), 1);

	// jack
    BtlSetSpecialMove(1, jack, 0, CMND_GET_HASH("whd0001"), 4);
    BtlSetSpecialMove(1, jack, 1, CMND_GET_HASH("who0038"), 4);
    BtlSetSpecialMove(1, jack, 2, CMND_GET_HASH("whd0016"), 4);
    BtlSetSpecialMove(1, jack, 3, CMND_GET_HASH("whd0031"), 4);
    BtlSetSpecialMove(1, jack, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, jack, 5, CMND_GET_HASH("whp0019"), 1);

	// kane
    BtlSetSpecialMove(1, kane, 0, CMND_GET_HASH("whs0041"), 5);
    BtlSetSpecialMove(1, kane, 1, CMND_GET_HASH("whd0005"), 5);
    BtlSetSpecialMove(1, kane, 2, CMND_GET_HASH("whs0046"), 5);
    BtlSetSpecialMove(1, kane, 3, CMND_GET_HASH("who0039"), 5);
    BtlSetSpecialMove(1, kane, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, kane, 5, CMND_GET_HASH("whp0019"), 1);

	// nathan
    BtlSetSpecialMove(1, nathan, 0, CMND_GET_HASH("who0003"), 4);
    BtlSetSpecialMove(1, nathan, 1, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, nathan, 2, CMND_GET_HASH("whd0009"), 5);
    BtlSetSpecialMove(1, nathan, 3, CMND_GET_HASH("who0028"), 4);
    BtlSetSpecialMove(1, nathan, 4, CMND_GET_HASH("whp0019"), 1);

	// stonewall
    BtlSetSpecialMove(1, stonewall, 0, CMND_GET_HASH("whd0033"), 4);
    BtlSetSpecialMove(1, stonewall, 1, CMND_GET_HASH("whs0068"), 5);
    BtlSetSpecialMove(1, stonewall, 2, CMND_GET_HASH("who0014"), 4);
    BtlSetSpecialMove(1, stonewall, 3, CMND_GET_HASH("whs0075"), 5);
    BtlSetSpecialMove(1, stonewall, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, stonewall, 5, CMND_GET_HASH("whp0019"), 1);

	// jude
    BtlSetSpecialMove(1, jude, 0, CMND_GET_HASH("who0002"), 4);
    BtlSetSpecialMove(1, jude, 1, CMND_GET_HASH("whs0065"), 5);
    BtlSetSpecialMove(1, jude, 2, CMND_GET_HASH("whs0075"), 5);
    BtlSetSpecialMove(1, jude, 3, CMND_GET_HASH("whs0047"), 5);
    BtlSetSpecialMove(1, jude, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, jude, 5, CMND_GET_HASH("whp0019"), 1);

	// kevin
    BtlSetSpecialMove(1, kevin, 0, CMND_GET_HASH("whs0092"), 4);
    BtlSetSpecialMove(1, kevin, 1, CMND_GET_HASH("whs0008"), 4);
    BtlSetSpecialMove(1, kevin, 2, CMND_GET_HASH("who0021"), 4);
    BtlSetSpecialMove(1, kevin, 3, CMND_GET_HASH("whs0044"), 4);
    BtlSetSpecialMove(1, kevin, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, kevin, 5, CMND_GET_HASH("whp0019"), 1);

	// xavier
    BtlSetSpecialMove(1, xavier, 0, CMND_GET_HASH("whs0032"), 5);
    BtlSetSpecialMove(1, xavier, 1, CMND_GET_HASH("whs0124"), 5);
    BtlSetSpecialMove(1, xavier, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, xavier, 3, CMND_GET_HASH("who0017"), 5);
    BtlSetSpecialMove(1, xavier, 4, CMND_GET_HASH("whp0019"), 1);

	// froste
    BtlSetSpecialMove(1, froste, 0, CMND_GET_HASH("whs0002"), 5);
    BtlSetSpecialMove(1, froste, 1, CMND_GET_HASH("whd0011"), 4);
    BtlSetSpecialMove(1, froste, 2, CMND_GET_HASH("whs0043"), 5);
    BtlSetSpecialMove(1, froste, 3, CMND_GET_HASH("whs0045"), 5);
    BtlSetSpecialMove(1, froste, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, froste, 5, CMND_GET_HASH("whp0019"), 1);

	// axel
    BtlSetSpecialMove(1, axel, 0, CMND_GET_HASH("whs0057"), 4);
    BtlSetSpecialMove(1, axel, 1, CMND_GET_HASH("whd0037"), 4);
    BtlSetSpecialMove(1, axel, 2, CMND_GET_HASH("who0036"), 5);
    BtlSetSpecialMove(1, axel, 3, CMND_GET_HASH("whs0035"), 4);
    BtlSetSpecialMove(1, axel, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, axel, 5, CMND_GET_HASH("whp0019"), 1);
};

BtlSetting <- function () {

    GiveChronoStonesGalaxyUniform(0);
	if (CMND_GET_GLOBAL_BIT_FLAG(1750)) {
		SwapUniform(0);
	}
	GiveSpecialUniformToPlayer(0);

    BtlSetAvatar(1, mark, CMND_GET_HASH("ck0051"), 6);
    BtlSetAvatar(1, nathan, CMND_GET_HASH("ck0048"), 6);
    BtlSetAvatar(1, kevin, CMND_GET_HASH("ck0005"), 6);
    BtlSetAvatar(1, axel, CMND_GET_HASH("ck0010"), 6);

    CMND_TRAIN_RIVAL_PLAYER(mark, [90, 40, 40, 50, 36, 46, 110, 64], ["Catch", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(samford, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Technique", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(jack, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(kane, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(nathan, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(stonewall, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(jude, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(kevin, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(xavier, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(froste, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(axel, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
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
