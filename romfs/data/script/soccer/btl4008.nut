feduhm <- "para_cp0417";
tsync <- "para_cp0418";
driss <- "para_cp0419";
ludeau <- "para_cp0420";
deos <- "para_cp0437";
grigham <- "para_cp0438";
zatang <- "para_cp0439";
rodh <- "para_cp0440";
djibz <- "para_cp0447";
garreau <- "para_cp0448";
zanark <- "para_cp0356";
steiyah <- "para_cp0449";
mhadoor <- "para_cp0450";
heyze <- "para_cp0451";
kuhrach <- "para_cp0452";
torhm <- "para_cp0453";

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
	// feduhm
    BtlSetSpecialMove(1, feduhm, 0, CMND_GET_HASH("whk0039"), 5);
    BtlSetSpecialMove(1, feduhm, 1, CMND_GET_HASH("whk0010"), 5);
    BtlSetSpecialMove(1, feduhm, 2, CMND_GET_HASH("whk0032"), 5);
    BtlSetSpecialMove(1, feduhm, 3, CMND_GET_HASH("whk0017"), 5);
    BtlSetSpecialMove(1, feduhm, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, feduhm, 5, CMND_GET_HASH("whp0019"), 1);

	// tsync
    BtlSetSpecialMove(1, tsync, 0, CMND_GET_HASH("whd0013"), 5);
    BtlSetSpecialMove(1, tsync, 1, CMND_GET_HASH("who0053"), 4);
    BtlSetSpecialMove(1, tsync, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, tsync, 3, CMND_GET_HASH("whd0018"), 5);
    BtlSetSpecialMove(1, tsync, 4, CMND_GET_HASH("whp0019"), 1);

	// driss
    BtlSetSpecialMove(1, driss, 0, CMND_GET_HASH("whd0033"), 4);
    BtlSetSpecialMove(1, driss, 1, CMND_GET_HASH("who0007"), 4);
    BtlSetSpecialMove(1, driss, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, driss, 3, CMND_GET_HASH("whd0003"), 5);
    BtlSetSpecialMove(1, driss, 4, CMND_GET_HASH("whp0019"), 1);

	// ludeau
    BtlSetSpecialMove(1, ludeau, 0, CMND_GET_HASH("whd0016"), 4);
    BtlSetSpecialMove(1, ludeau, 1, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, ludeau, 2, CMND_GET_HASH("whd0014"), 5);
    BtlSetSpecialMove(1, ludeau, 3, CMND_GET_HASH("whd0028"), 5);
    BtlSetSpecialMove(1, ludeau, 4, CMND_GET_HASH("whp0019"), 1);

	// deos
    BtlSetSpecialMove(1, deos, 0, CMND_GET_HASH("who0045"), 5);
    BtlSetSpecialMove(1, deos, 1, CMND_GET_HASH("who0015"), 5);
    BtlSetSpecialMove(1, deos, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, deos, 3, CMND_GET_HASH("who0021"), 4);
    BtlSetSpecialMove(1, deos, 4, CMND_GET_HASH("whp0019"), 1);

	// grigham
    BtlSetSpecialMove(1, grigham, 0, CMND_GET_HASH("who0045"), 5);
    BtlSetSpecialMove(1, grigham, 1, CMND_GET_HASH("who0003"), 4);
    BtlSetSpecialMove(1, grigham, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, grigham, 3, CMND_GET_HASH("who0001"), 4);
    BtlSetSpecialMove(1, grigham, 4, CMND_GET_HASH("whp0019"), 1);

	// zatang
    BtlSetSpecialMove(1, zatang, 0, CMND_GET_HASH("who0045"), 5);
    BtlSetSpecialMove(1, zatang, 1, CMND_GET_HASH("who0007"), 4);
    BtlSetSpecialMove(1, zatang, 2, CMND_GET_HASH("who0004"), 5);
    BtlSetSpecialMove(1, zatang, 3, CMND_GET_HASH("who0036"), 5);
    BtlSetSpecialMove(1, zatang, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, zatang, 5, CMND_GET_HASH("whp0019"), 1);

	// rodh
    BtlSetSpecialMove(1, rodh, 0, CMND_GET_HASH("who0045"), 5);
    BtlSetSpecialMove(1, rodh, 1, CMND_GET_HASH("whs0088"), 5);
    BtlSetSpecialMove(1, rodh, 2, CMND_GET_HASH("who0046"), 5);
    BtlSetSpecialMove(1, rodh, 3, CMND_GET_HASH("who0012"), 5);
    BtlSetSpecialMove(1, rodh, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, rodh, 5, CMND_GET_HASH("whp0019"), 1);

	// djibz
    BtlSetSpecialMove(1, djibz, 0, CMND_GET_HASH("whs0088"), 5);
    BtlSetSpecialMove(1, djibz, 1, CMND_GET_HASH("who0045"), 5);
    BtlSetSpecialMove(1, djibz, 2, CMND_GET_HASH("who0053"), 4);
    BtlSetSpecialMove(1, djibz, 3, CMND_GET_HASH("whs0057"), 4);
    BtlSetSpecialMove(1, djibz, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, djibz, 5, CMND_GET_HASH("whp0019"), 1);

	// garreau
    BtlSetSpecialMove(1, garreau, 0, CMND_GET_HASH("whs0049"), 5);
    BtlSetSpecialMove(1, garreau, 1, CMND_GET_HASH("who0055"), 5);
    BtlSetSpecialMove(1, garreau, 2, CMND_GET_HASH("who0002"), 4);
    BtlSetSpecialMove(1, garreau, 3, CMND_GET_HASH("whs0042"), 4);
    BtlSetSpecialMove(1, garreau, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, garreau, 5, CMND_GET_HASH("whp0019"), 1);

	// zanark
    BtlSetSpecialMove(1, zanark, 0, CMND_GET_HASH("whs0060"), 5);
    BtlSetSpecialMove(1, zanark, 1, CMND_GET_HASH("who0035"), 4);
    BtlSetSpecialMove(1, zanark, 2, CMND_GET_HASH("whd0037"), 4);
    BtlSetSpecialMove(1, zanark, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, zanark, 4, CMND_GET_HASH("whp0019"), 1);

	// steiyah
    BtlSetSpecialMove(1, steiyah, 0, CMND_GET_HASH("whk0039"), 5);
    BtlSetSpecialMove(1, steiyah, 1, CMND_GET_HASH("whk0012"), 4);
    BtlSetSpecialMove(1, steiyah, 2, CMND_GET_HASH("whk0002"), 5);
    BtlSetSpecialMove(1, steiyah, 3, CMND_GET_HASH("whk0015"), 5);
    BtlSetSpecialMove(1, steiyah, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, steiyah, 5, CMND_GET_HASH("whp0019"), 1);

	// mhadoor
    BtlSetSpecialMove(1, mhadoor, 0, CMND_GET_HASH("whd0001"), 4);
    BtlSetSpecialMove(1, mhadoor, 1, CMND_GET_HASH("whd0033"), 4);
    BtlSetSpecialMove(1, mhadoor, 2, CMND_GET_HASH("whd0013"), 5);
    BtlSetSpecialMove(1, mhadoor, 3, CMND_GET_HASH("whk0010"), 5);
    BtlSetSpecialMove(1, mhadoor, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, mhadoor, 5, CMND_GET_HASH("whp0019"), 1);

	// heyze
    BtlSetSpecialMove(1, heyze, 0, CMND_GET_HASH("who0003"), 4);
    BtlSetSpecialMove(1, heyze, 1, CMND_GET_HASH("who0045"), 5);
    BtlSetSpecialMove(1, heyze, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, heyze, 3, CMND_GET_HASH("who0001"), 4);
    BtlSetSpecialMove(1, heyze, 4, CMND_GET_HASH("whp0019"), 1);

	// kuhrach
    BtlSetSpecialMove(1, kuhrach, 0, CMND_GET_HASH("whs0001"), 4);
    BtlSetSpecialMove(1, kuhrach, 1, CMND_GET_HASH("whs0057"), 4);
    BtlSetSpecialMove(1, kuhrach, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, kuhrach, 3, CMND_GET_HASH("whs0035"), 4);
    BtlSetSpecialMove(1, kuhrach, 4, CMND_GET_HASH("whp0019"), 1);

	// torhm
    BtlSetSpecialMove(1, torhm, 0, CMND_GET_HASH("whs0088"), 5);
    BtlSetSpecialMove(1, torhm, 1, CMND_GET_HASH("whs0049"), 5);
    BtlSetSpecialMove(1, torhm, 2, CMND_GET_HASH("who0054"), 5);
    BtlSetSpecialMove(1, torhm, 3, CMND_GET_HASH("whs0032"), 5);
    BtlSetSpecialMove(1, torhm, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, torhm, 5, CMND_GET_HASH("whp0019"), 1);
};

BtlSetting <- function () {

	GiveChronoStonesGalaxyUniform(0);
    if (CMND_GET_GLOBAL_BIT_FLAG(1750)) {
		SwapUniform(0);
	}
	GiveSpecialUniformToPlayer(0);

    BtlSetAvatarLevel(1, feduhm, 6);
    BtlSetAvatarLevel(1, tsync, 6);
    BtlSetAvatarLevel(1, rodh, 6);
    BtlSetAvatarLevel(1, garreau, 6);
    BtlSetAvatarLevel(1, zanark, 6);

    CMND_TRAIN_RIVAL_PLAYER(feduhm, [90, 40, 40, 50, 36, 46, 110, 64], ["Catch", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(tsync, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(driss, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(ludeau, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(deos, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(grigham, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(zatang, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(rodh, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(djibz, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(garreau, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(zanark, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(steiyah, [90, 40, 40, 50, 36, 46, 110, 64], ["Catch", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(mhadoor, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(heyze, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(kuhrach, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(torhm, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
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
