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
    // para_cp0911a
    CMND_BTL_FORGET_SKILL(1, "para_cp0911", "whk0042", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0911", "whk0042", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0911", "whk0010", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0911", "whk0010", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0911", "whp0001", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0911", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp0911", "whk0031", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0911", "whk0031", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0911", "whp0019", 1);

    // para_cp0912a
    CMND_BTL_FORGET_SKILL(1, "para_cp0912", "whd0045", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0912", "whd0045", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0912", "whd0004", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0912", "whd0004", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0912", "who0053", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0912", "who0053", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0912", "whd0052", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0912", "whd0052", 4);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0912", "whp0021", 1);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0912", "whp0019", 1);

    // para_cp0913a
    CMND_BTL_FORGET_SKILL(1, "para_cp0913", "whd0045", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0913", "whd0045", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0913", "whd0033", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0913", "whd0033", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0913", "whp0038", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0913", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp0913", "who0004", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0913", "who0004", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0913", "whp0019", 1);

    // para_cp0914a
    CMND_BTL_FORGET_SKILL(1, "para_cp0914", "whd0045", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0914", "whd0045", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0914", "whp0002", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0914", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp0914", "whp0011", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0914", "whp0019", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp0914", "whd0014", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0914", "whd0014", 5);

    // para_cp0915a
    CMND_BTL_FORGET_SKILL(1, "para_cp0915", "whd0045", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0915", "whd0045", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0915", "whp0039", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0915", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp0915", "who0053", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0915", "who0053", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0915", "who0004", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0915", "who0004", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0915", "whp0019", 1);

    // para_cp0916a
    CMND_BTL_FORGET_SKILL(1, "para_cp0916", "who0053", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0916", "who0053", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0916", "who0007", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0916", "who0007", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0916", "whp0012", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0916", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp0916", "who0035", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0916", "who0035", 4);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0916", "whp0019", 1);

    // para_cp0917a
    CMND_BTL_FORGET_SKILL(1, "para_cp0917", "who0053", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0917", "who0053", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0917", "whp0038", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0917", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp0917", "whd0045", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0917", "whd0045", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0917", "whs0103", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0917", "whs0103", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0917", "whp0019", 1);

    // para_cp0918a
    CMND_BTL_FORGET_SKILL(1, "para_cp0918", "who0053", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0918", "who0053", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0918", "whp0040", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0918", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp0918", "who0048", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0918", "who0048", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0918", "who0023", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0918", "who0023", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0918", "whp0019", 1);

    // para_cp0919a
    CMND_BTL_FORGET_SKILL(1, "para_cp0919", "whs0103", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0919", "whs0103", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0919", "whp0016", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0919", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp0919", "whs0009", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0919", "whs0009", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0919", "whs0069", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0919", "whs0069", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0919", "whp0019", 1);

    // para_cp0920a
    CMND_BTL_FORGET_SKILL(1, "para_cp0920", "whs0103", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0920", "whs0103", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0920", "who0007", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0920", "who0007", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0920", "whp0037", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0920", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp0920", "whs0099", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0920", "whs0099", 4);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0920", "whp0019", 1);

    // para_cp0921a
    CMND_BTL_FORGET_SKILL(1, "para_cp0921", "whs0103", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0921", "whs0103", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0921", "whs0019", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0921", "whs0019", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0921", "whp0013", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0921", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp0921", "whs0009", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0921", "whs0009", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0921", "whp0019", 1);


};

BtlSetting <- function () {
    // Remove fighting spirit for user team
    CMND_SET_GLOBAL_BIT_FLAG(1402, 1);

    GiveChronoStonesGalaxyUniform(0);
    if (CMND_GET_GLOBAL_BIT_FLAG(1750)) {
		SwapUniform(0);
	}
	GiveSpecialUniformToPlayer(0);

    CMND_TRAIN_RIVAL_PLAYER("para_cp0911", [90, 40, 40, 50, 36, 46, 110, 64], ["Catch", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0912", [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0913", [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0914", [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0915", [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0916", [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0917", [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0918", [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0919", [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0920", [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0921", [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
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
