chitoh <- "para_cp0470";
kazach <- "para_cp0471";
fumh <- "para_cp0472";
gumille <- "para_cp0473";
yurkeh <- "para_cp0474";
rokah <- "para_cp0475";
pinoh <- "para_cp0476";
tahk <- "para_cp0477";
fei <- "para_cp0060";
dekih <- "para_cp0478";
yuh <- "para_cp0479";
bhabass <- "para_cp0480";
sheenai <- "para_cp0481";
tessell <- "para_cp0482";
chikka <- "para_cp0483";
mahrsa <- "para_cp0484";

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
	// chitoh
    BtlSetSpecialMove(1, chitoh, 0, CMND_GET_HASH("whk0039"), 5);
    BtlSetSpecialMove(1, chitoh, 1, CMND_GET_HASH("whk0033"), 4);
    BtlSetSpecialMove(1, chitoh, 2, CMND_GET_HASH("whk0007"), 4);
    BtlSetSpecialMove(1, chitoh, 3, CMND_GET_HASH("whk0018"), 5);
    BtlSetSpecialMove(1, chitoh, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, chitoh, 5, CMND_GET_HASH("whp0019"), 1);

	// kazach
    BtlSetSpecialMove(1, kazach, 0, CMND_GET_HASH("whd0028"), 5);
    BtlSetSpecialMove(1, kazach, 1, CMND_GET_HASH("who0013"), 4);
    BtlSetSpecialMove(1, kazach, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, kazach, 3, CMND_GET_HASH("whd0040"), 4);
    BtlSetSpecialMove(1, kazach, 4, CMND_GET_HASH("whp0019"), 1);

	// fumh
    BtlSetSpecialMove(1, fumh, 0, CMND_GET_HASH("whd0005"), 5);
    BtlSetSpecialMove(1, fumh, 1, CMND_GET_HASH("whd0023"), 4);
    BtlSetSpecialMove(1, fumh, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, fumh, 3, CMND_GET_HASH("whd0009"), 5);
    BtlSetSpecialMove(1, fumh, 4, CMND_GET_HASH("whp0019"), 1);

	// gumille
    BtlSetSpecialMove(1, gumille, 0, CMND_GET_HASH("whd0039"), 5);
    BtlSetSpecialMove(1, gumille, 1, CMND_GET_HASH("who0023"), 5);
    BtlSetSpecialMove(1, gumille, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, gumille, 3, CMND_GET_HASH("whd0036"), 4);
    BtlSetSpecialMove(1, gumille, 4, CMND_GET_HASH("whp0019"), 1);

	// yurkeh
    BtlSetSpecialMove(1, yurkeh, 0, CMND_GET_HASH("who0034"), 5);
    BtlSetSpecialMove(1, yurkeh, 1, CMND_GET_HASH("whs0077"), 4);
    BtlSetSpecialMove(1, yurkeh, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, yurkeh, 3, CMND_GET_HASH("whs0020"), 5);
    BtlSetSpecialMove(1, yurkeh, 4, CMND_GET_HASH("whp0019"), 1);

	// rokah
    BtlSetSpecialMove(1, rokah, 0, CMND_GET_HASH("who0045"), 5);
    BtlSetSpecialMove(1, rokah, 1, CMND_GET_HASH("whd0002"), 5);
    BtlSetSpecialMove(1, rokah, 2, CMND_GET_HASH("who0030"), 5);
    BtlSetSpecialMove(1, rokah, 3, CMND_GET_HASH("who0020"), 4);
    BtlSetSpecialMove(1, rokah, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, rokah, 5, CMND_GET_HASH("whp0019"), 1);

	// pinoh
    BtlSetSpecialMove(1, pinoh, 0, CMND_GET_HASH("who0045"), 5);
    BtlSetSpecialMove(1, pinoh, 1, CMND_GET_HASH("whs0011"), 5);
    BtlSetSpecialMove(1, pinoh, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, pinoh, 3, CMND_GET_HASH("who0014"), 4);
    BtlSetSpecialMove(1, pinoh, 4, CMND_GET_HASH("whp0019"), 1);

	// tahk
    BtlSetSpecialMove(1, tahk, 0, CMND_GET_HASH("who0045"), 5);
    BtlSetSpecialMove(1, tahk, 1, CMND_GET_HASH("whd0024"), 5);
    BtlSetSpecialMove(1, tahk, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, tahk, 3, CMND_GET_HASH("whs0012"), 5);
    BtlSetSpecialMove(1, tahk, 4, CMND_GET_HASH("whp0019"), 1);

	// fei
    BtlSetSpecialMove(1, fei, 0, CMND_GET_HASH("whs0036"), 4);
    BtlSetSpecialMove(1, fei, 1, CMND_GET_HASH("who0018"), 4);
    BtlSetSpecialMove(1, fei, 2, CMND_GET_HASH("whd0009"), 5);
    BtlSetSpecialMove(1, fei, 3, CMND_GET_HASH("whs0072"), 4);
    BtlSetSpecialMove(1, fei, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, fei, 5, CMND_GET_HASH("whp0019"), 1);

	// dekih
    BtlSetSpecialMove(1, dekih, 0, CMND_GET_HASH("whs0088"), 5);
    BtlSetSpecialMove(1, dekih, 1, CMND_GET_HASH("who0030"), 5);
    BtlSetSpecialMove(1, dekih, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, dekih, 3, CMND_GET_HASH("whs0021"), 5);
    BtlSetSpecialMove(1, dekih, 4, CMND_GET_HASH("whp0019"), 1);

	// yuh
    BtlSetSpecialMove(1, yuh, 0, CMND_GET_HASH("whs0043"), 5);
    BtlSetSpecialMove(1, yuh, 1, CMND_GET_HASH("who0045"), 5);
    BtlSetSpecialMove(1, yuh, 2, CMND_GET_HASH("whd0011"), 4);
    BtlSetSpecialMove(1, yuh, 3, CMND_GET_HASH("whs0045"), 5);
    BtlSetSpecialMove(1, yuh, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, yuh, 5, CMND_GET_HASH("whp0019"), 1);

	// bhabass
    BtlSetSpecialMove(1, bhabass, 0, CMND_GET_HASH("whk0039"), 5);
    BtlSetSpecialMove(1, bhabass, 1, CMND_GET_HASH("whk0045"), 5);
    BtlSetSpecialMove(1, bhabass, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, bhabass, 3, CMND_GET_HASH("whk0002"), 5);
    BtlSetSpecialMove(1, bhabass, 4, CMND_GET_HASH("whp0019"), 1);

	// sheenai
    BtlSetSpecialMove(1, sheenai, 0, CMND_GET_HASH("whd0039"), 5);
    BtlSetSpecialMove(1, sheenai, 1, CMND_GET_HASH("whk0022"), 4);
    BtlSetSpecialMove(1, sheenai, 2, CMND_GET_HASH("who0023"), 5);
    BtlSetSpecialMove(1, sheenai, 3, CMND_GET_HASH("whd0034"), 5);
    BtlSetSpecialMove(1, sheenai, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, sheenai, 5, CMND_GET_HASH("whp0019"), 1);

	// tessell
    BtlSetSpecialMove(1, tessell, 0, CMND_GET_HASH("who0045"), 5);
    BtlSetSpecialMove(1, tessell, 1, CMND_GET_HASH("who0013"), 4);
    BtlSetSpecialMove(1, tessell, 2, CMND_GET_HASH("whd0016"), 4);
    BtlSetSpecialMove(1, tessell, 3, CMND_GET_HASH("whs0038"), 4);
    BtlSetSpecialMove(1, tessell, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, tessell, 5, CMND_GET_HASH("whp0019"), 1);

	// chikka
    BtlSetSpecialMove(1, chikka, 0, CMND_GET_HASH("who0045"), 5);
    BtlSetSpecialMove(1, chikka, 1, CMND_GET_HASH("who0038"), 4);
    BtlSetSpecialMove(1, chikka, 2, CMND_GET_HASH("who0030"), 5);
    BtlSetSpecialMove(1, chikka, 3, CMND_GET_HASH("who0010"), 5);
    BtlSetSpecialMove(1, chikka, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, chikka, 5, CMND_GET_HASH("whp0019"), 1);

	// mahrsa
    BtlSetSpecialMove(1, mahrsa, 0, CMND_GET_HASH("whs0088"), 5);
    BtlSetSpecialMove(1, mahrsa, 1, CMND_GET_HASH("who0005"), 4);
    BtlSetSpecialMove(1, mahrsa, 2, CMND_GET_HASH("whd0008"), 5);
    BtlSetSpecialMove(1, mahrsa, 3, CMND_GET_HASH("whs0043"), 5);
    BtlSetSpecialMove(1, mahrsa, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, mahrsa, 5, CMND_GET_HASH("whp0019"), 1);
};

BtlSetting <- function () {

    GiveChronoStonesGalaxyUniform(0);
	if (CMND_GET_GLOBAL_BIT_FLAG(1750)) {
		SwapUniform(0);
	}
	GiveSpecialUniformToPlayer(0);

    BtlSetAvatarLevel(1, chitoh, 6);
    BtlSetAvatarLevel(1, yurkeh, 6);
    BtlSetAvatarLevel(1, fei, 6);
    BtlSetAvatarLevel(1, dekih, 6);
    BtlSetAvatarLevel(1, yuh, 6);

    CMND_BTL_CHANGE_UNIFORM(1, fei, 9212, 0, 0);

    CMND_TRAIN_RIVAL_PLAYER(chitoh, [90, 40, 40, 50, 36, 46, 110, 64], ["Catch", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(kazach, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(fumh, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(gumille, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(yurkeh, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(rokah, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(pinoh, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(tahk, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(fei, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(dekih, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(yuh, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(bhabass, [90, 40, 40, 50, 36, 46, 110, 64], ["Catch", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(sheenai, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(tessell, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(chikka, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(mahrsa, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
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
