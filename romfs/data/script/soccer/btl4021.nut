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
    // para_cp0955a
    CMND_BTL_FORGET_SKILL(1, "para_cp0955", "whk0046", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0955", "whk0046", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0955", "whk0014", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0955", "whk0014", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0955", "whp0018", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0955", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp0955", "whk0043", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0955", "whk0043", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0955", "whp0019", 1);

    // para_cp0956a
    CMND_BTL_FORGET_SKILL(1, "para_cp0956", "whd0059", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0956", "whd0059", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0956", "whk0046", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0956", "whk0046", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0956", "whp0011", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0956", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp0956", "whd0050", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0956", "whd0050", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0956", "whp0019", 1);

    // para_cp0957a
    CMND_BTL_FORGET_SKILL(1, "para_cp0957", "whd0059", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0957", "whd0059", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0957", "whs0098", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0957", "whs0098", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0957", "whs0049", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0957", "whs0049", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0957", "whp0011", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0957", "whp0021", 1);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0957", "whp0019", 1);

    // para_cp0958a
    CMND_BTL_FORGET_SKILL(1, "para_cp0958", "whd0059", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0958", "whd0059", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0958", "who0057", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0958", "who0057", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0958", "whp0037", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0958", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp0958", "whd0003", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0958", "whd0003", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0958", "whp0019", 1);

    // para_cp0959a
    CMND_BTL_FORGET_SKILL(1, "para_cp0959", "whd0059", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0959", "whd0059", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0959", "whp0039", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0959", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp0959", "whd0016", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0959", "whd0016", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0959", "who0015", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0959", "who0015", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0959", "whp0019", 1);

    // para_cp0960a
    CMND_BTL_FORGET_SKILL(1, "para_cp0960", "who0057", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0960", "who0057", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0960", "whd0013", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0960", "whd0013", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0960", "who0020", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0960", "who0020", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0960", "who0029", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0960", "who0029", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0960", "whp0021", 1);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0960", "whp0019", 1);

    // para_cp0961a
    CMND_BTL_FORGET_SKILL(1, "para_cp0961", "who0057", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0961", "who0057", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0961", "whd0059", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0961", "whd0059", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0961", "whs0107", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0961", "whs0107", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0961", "whp0016", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0961", "whp0021", 1);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0961", "whp0019", 1);

    // para_cp0962a
    CMND_BTL_FORGET_SKILL(1, "para_cp0962", "who0057", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0962", "who0057", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0962", "whs0107", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0962", "whs0107", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0962", "who0004", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0962", "who0004", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0962", "whs0056", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0962", "whs0056", 4);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0962", "whp0021", 1);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0962", "whp0019", 1);

    // para_cp0963a
    CMND_BTL_FORGET_SKILL(1, "para_cp0963", "whs0107", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0963", "whs0107", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0963", "whs0102", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0963", "whs0102", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0963", "whs0009", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0963", "whs0009", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0963", "whs0021", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0963", "whs0021", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0963", "whp0021", 1);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0963", "whp0019", 1);

    // para_cp0964a
    CMND_BTL_FORGET_SKILL(1, "para_cp0964", "whs0107", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0964", "whs0107", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0964", "who0057", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0964", "who0057", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0964", "whp0013", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0964", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp0964", "whs0060", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0964", "whs0060", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0964", "whp0019", 1);

    // para_cp0965a
    CMND_BTL_FORGET_SKILL(1, "para_cp0965", "whs0107", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0965", "whs0107", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0965", "whs0019", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0965", "whs0019", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0965", "whs0100", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0965", "whs0100", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0965", "whs0032", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0965", "whs0032", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0965", "whp0021", 1);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0965", "whp0019", 1);
};

BtlSetting <- function () {
    // Remove fighting spirit for user team
    CMND_SET_GLOBAL_BIT_FLAG(1402, 1);

    GiveChronoStonesGalaxyUniform(0);
	if (CMND_GET_GLOBAL_BIT_FLAG(1750)) {
		SwapUniform(0);
	}
	GiveSpecialUniformToPlayer(0);

    CMND_TRAIN_RIVAL_PLAYER("para_cp0955", [90, 40, 40, 50, 36, 46, 110, 64], ["Catch", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0956", [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0957", [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0958", [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0959", [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0960", [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0961", [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0962", [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0963", [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0964", [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0965", [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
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

CallMatchEndMatch <- function ( teamWin, id0, id1 ) {
    // Enable fighting spirit for user team
    CMND_SET_GLOBAL_BIT_FLAG(1402, 0);
};
