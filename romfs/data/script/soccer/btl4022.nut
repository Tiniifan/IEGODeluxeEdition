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
    // para_cp0321a
    CMND_BTL_FORGET_SKILL(1, "para_cp0321", "whk0011", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0321", "whk0011", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0321", "whp0022", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0321", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp0321", "whs0020", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0321", "whs0020", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0321", "whk0018", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0321", "whk0018", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0321", "whp0019", 1);

    // para_cp0322a
    CMND_BTL_FORGET_SKILL(1, "para_cp0322", "whd0019", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0322", "whd0019", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0322", "who0001", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0322", "who0001", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0322", "whp0024", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0322", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp0322", "whd0009", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0322", "whd0009", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0322", "whp0019", 1);

    // para_cp0249a
    CMND_BTL_FORGET_SKILL(1, "para_cp0249", "whs0017", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0249", "whs0017", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0249", "who0002", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0249", "who0002", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0249", "whd0015", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0249", "whd0015", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0249", "whs0027", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0249", "whs0027", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0249", "whp0021", 1);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0249", "whp0019", 1);

    // para_cp0205a
    CMND_BTL_FORGET_SKILL(1, "para_cp0205", "whd0011", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0205", "whd0011", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0205", "whp0033", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0205", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp0205", "who0002", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0205", "who0002", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0205", "whs0005", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0205", "whs0005", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0205", "whp0019", 1);

    // para_cp0308a
    CMND_BTL_FORGET_SKILL(1, "para_cp0308", "whs0012", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0308", "whs0012", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0308", "who0017", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0308", "who0017", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0308", "whd0009", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0308", "whd0009", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0308", "whs2035", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0308", "whs2035", 4);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0308", "whp0021", 1);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0308", "whp0019", 1);

    // para_cp0229a
    CMND_BTL_FORGET_SKILL(1, "para_cp0229", "whs0013", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0229", "whs0013", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0229", "who0016", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0229", "who0016", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0229", "who0024", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0229", "who0024", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0229", "whs0012", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0229", "whs0012", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0229", "whp0021", 1);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0229", "whp0019", 1);

    // para_cp0210a
    CMND_BTL_FORGET_SKILL(1, "para_cp0210", "whs0029", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0210", "whs0029", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0210", "who0012", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0210", "who0012", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0210", "whp0024", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0210", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp0210", "who0019", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0210", "who0019", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0210", "whp0019", 1);

    // para_cp0089a
    CMND_BTL_FORGET_SKILL(1, "para_cp0089", "whs0010", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0089", "whs0010", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0089", "who0007", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0089", "who0007", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0089", "whp0022", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0089", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp0089", "whs0013", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0089", "whs0013", 4);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0089", "whp0019", 1);

    // para_cp0013a
    CMND_BTL_FORGET_SKILL(1, "para_cp0013", "whs0019", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0013", "whs0019", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0013", "whp0004", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0013", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp0013", "who0015", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0013", "who0015", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0013", "whs0002", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0013", "whs0002", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0013", "whp0019", 1);

    // para_cp0350a
    CMND_BTL_FORGET_SKILL(1, "para_cp0350", "whs0025", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0350", "whs0025", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0350", "who0019", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0350", "who0019", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0350", "whd0009", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0350", "whd0009", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0350", "whs0026", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0350", "whs0026", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0350", "whp0021", 1);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0350", "whp0019", 1);

    // para_cp0150a
    CMND_BTL_FORGET_SKILL(1, "para_cp0150", "whs0022", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0150", "whs0022", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0150", "who0001", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0150", "who0001", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0150", "whd0009", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0150", "whd0009", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0150", "whs0005", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0150", "whs0005", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0150", "whp0021", 1);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0150", "whp0019", 1);
};

BtlSetting <- function () {
    // Remove fighting spirit for user team
    CMND_SET_GLOBAL_BIT_FLAG(1402, 1);

    GiveChronoStonesGalaxyUniform(0);
	if (CMND_GET_GLOBAL_BIT_FLAG(1750)) {
		SwapUniform(0);
	}
	GiveSpecialUniformToPlayer(0);

    CMND_TRAIN_RIVAL_PLAYER("para_cp0321", [90, 40, 40, 50, 36, 46, 110, 64], ["Catch", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0322", [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0249", [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0205", [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0308", [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0229", [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0210", [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0089", [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0013", [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0350", [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0150", [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
};

ScBtlResult <- function () {
    local isWin = 0;
    isWin = CMND_BTL_GET_RESULT();
    if (isWin) { } else { }
};

CallMatchBeginMatch <- function ()
{
	// Remove fighting spirit for opponent team
	CMND_BTL_SET_DISABLE_AVATER("para_cp0321", true);
    CMND_BTL_SET_DISABLE_AVATER("para_cp0322", true);
    CMND_BTL_SET_DISABLE_AVATER("para_cp0249", true);
    CMND_BTL_SET_DISABLE_AVATER("para_cp0205", true);
	CMND_BTL_SET_DISABLE_AVATER("para_cp0308", true);
    CMND_BTL_SET_DISABLE_AVATER("para_cp0229", true);
    CMND_BTL_SET_DISABLE_AVATER("para_cp0210", true);
    // CMND_BTL_SET_DISABLE_AVATER("para_cp0089", true);
	// CMND_BTL_SET_DISABLE_AVATER("para_cp0013", true);
    CMND_BTL_SET_DISABLE_AVATER("para_cp0350", true);
    CMND_BTL_SET_DISABLE_AVATER("para_cp0150", true);
};

CallMatchKickoffFirst <- function () { };

CallMatchEndResultFirst <- function () { };

CallMatchEndHalf <- function ( teamWin, id0, id1 ) { };

CallMatchKickoffSecond <- function () { };

CallMatchEndMatch <- function ( teamWin, id0, id1 ) {
    // Enable fighting spirit for user team
    CMND_SET_GLOBAL_BIT_FLAG(1402, 0);
};
