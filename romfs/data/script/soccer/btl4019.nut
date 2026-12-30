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
    // para_cp0933a
    CMND_BTL_FORGET_SKILL(1, "para_cp0933", "whk0048", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0933", "whk0048", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0933", "whk0019", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0933", "whk0019", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0933", "whp0010", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0933", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp0933", "whk0040", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0933", "whk0040", 4);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0933", "whp0019", 1);

    // para_cp0934a
    CMND_BTL_FORGET_SKILL(1, "para_cp0934", "whd0057", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0934", "whd0057", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0934", "whd0033", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0934", "whd0033", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0934", "whd0002", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0934", "whd0002", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0934", "whd0021", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0934", "whd0021", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0934", "whp0021", 1);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0934", "whp0019", 1);

    // para_cp0935a
    CMND_BTL_FORGET_SKILL(1, "para_cp0935", "whd0057", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0935", "whd0057", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0935", "whk0048", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0935", "whk0048", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0935", "whp0018", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0935", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp0935", "whd0052", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0935", "whd0052", 4);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0935", "whp0019", 1);

    // para_cp0936a
    CMND_BTL_FORGET_SKILL(1, "para_cp0936", "whd0057", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0936", "whd0057", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0936", "who0055", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0936", "who0055", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0936", "whd0013", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0936", "whd0013", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0936", "whp0014", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0936", "whp0021", 1);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0936", "whp0019", 1);

    // para_cp0937a
    CMND_BTL_FORGET_SKILL(1, "para_cp0937", "whd0057", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0937", "whd0057", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0937", "whp0039", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0937", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp0937", "whd0023", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0937", "whd0023", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0937", "who0010", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0937", "who0010", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0937", "whp0019", 1);

    // para_cp0938a
    CMND_BTL_FORGET_SKILL(1, "para_cp0938", "who0055", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0938", "who0055", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0938", "whs0105", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0938", "whs0105", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0938", "whd0014", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0938", "whd0014", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0938", "whp0019", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0938", "whp0021", 1);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0938", "whp0019", 1);

    // para_cp0939a
    CMND_BTL_FORGET_SKILL(1, "para_cp0939", "who0055", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0939", "who0055", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0939", "whd0057", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0939", "whd0057", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0939", "whs0105", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0939", "whs0105", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0939", "whp0023", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0939", "whp0021", 1);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0939", "whp0019", 1);

    // para_cp0940a
    CMND_BTL_FORGET_SKILL(1, "para_cp0940", "who0055", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0940", "who0055", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0940", "whs0034", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0940", "whs0034", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0940", "whp0016", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0940", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp0940", "whd0003", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0940", "whd0003", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0940", "whp0019", 1);

    // para_cp0941a
    CMND_BTL_FORGET_SKILL(1, "para_cp0941", "who0055", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0941", "who0055", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0941", "whs0105", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0941", "whs0105", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0941", "whd0016", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0941", "whd0016", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0941", "whs0012", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0941", "whs0012", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0941", "whp0021", 1);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0941", "whp0019", 1);

    // para_cp0942a
    CMND_BTL_FORGET_SKILL(1, "para_cp0942", "whs0105", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0942", "whs0105", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0942", "who0035", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0942", "who0035", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0942", "whp0013", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0942", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp0942", "whs0020", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0942", "whs0020", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0942", "whp0019", 1);

    // para_cp0943a
    CMND_BTL_FORGET_SKILL(1, "para_cp0943", "whs0105", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0943", "whs0105", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0943", "who0009", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0943", "who0009", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0943", "whp0013", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0943", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp0943", "whs0100", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0943", "whs0100", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0943", "whp0019", 1);
};

BtlSetting <- function () {
    // Remove fighting spirit for user team
    CMND_SET_GLOBAL_BIT_FLAG(1402, 1);

    GiveChronoStonesGalaxyUniform(0);
	if (CMND_GET_GLOBAL_BIT_FLAG(1750)) {
		SwapUniform(0);
	}
	GiveSpecialUniformToPlayer(0);

    CMND_TRAIN_RIVAL_PLAYER("para_cp0933", [90, 40, 40, 50, 36, 46, 110, 64], ["Catch", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0934", [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0935", [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0936", [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0937", [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0938", [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0939", [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0940", [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0941", [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0942", [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0943", [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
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
