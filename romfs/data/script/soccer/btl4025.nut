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
    // para_cp0978a
    CMND_BTL_FORGET_SKILL(1, "para_cp0978", "whk0051", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0978", "whk0051", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0978", "whd0061", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0978", "whd0061", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0978", "whp0018", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0978", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp0978", "whk0055", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0978", "whk0055", 4);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0978", "whp0019", 1);

    // para_cp0979a
    CMND_BTL_FORGET_SKILL(1, "para_cp0979", "whd0061", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0979", "whd0061", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0979", "whd0011", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0979", "whd0011", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0979", "whp0032", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0979", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp0979", "whd0069", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0979", "whd0069", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0979", "whp0019", 1);

    // para_cp0980a
    CMND_BTL_FORGET_SKILL(1, "para_cp0980", "whd0061", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0980", "whd0061", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0980", "whk0051", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0980", "whk0051", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0980", "who0026", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0980", "who0026", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0980", "whd0050", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0980", "whd0050", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0980", "whp0021", 1);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0980", "whp0019", 1);

    // para_cp0981a
    CMND_BTL_FORGET_SKILL(1, "para_cp0981", "who0059", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0981", "who0059", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0981", "whd0061", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0981", "whd0061", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0981", "whs0109", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0981", "whs0109", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0981", "whp0012", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0981", "whp0021", 1);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0981", "whp0019", 1);

    // para_cp0982a
    CMND_BTL_FORGET_SKILL(1, "para_cp0982", "who0059", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0982", "who0059", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0982", "whd0061", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0982", "whd0061", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0982", "whp0016", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0982", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp0982", "who0063", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0982", "who0063", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0982", "whp0019", 1);

    // para_cp0983a
    CMND_BTL_FORGET_SKILL(1, "para_cp0983", "who0059", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0983", "who0059", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0983", "whs0109", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0983", "whs0109", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0983", "who0047", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0983", "who0047", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0983", "whp0036", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0983", "whp0021", 1);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0983", "whp0019", 1);

    // para_cp0984a
    CMND_BTL_FORGET_SKILL(1, "para_cp0984", "who0059", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0984", "who0059", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0984", "whs0109", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0984", "whs0109", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0984", "whp0017", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0984", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp0984", "whd0028", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0984", "whd0028", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0984", "whp0019", 1);

    // para_cp0985a
    CMND_BTL_FORGET_SKILL(1, "para_cp0985", "who0059", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0985", "who0059", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0985", "whs0109", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0985", "whs0109", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0985", "whd0011", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0985", "whd0011", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0985", "who0047", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0985", "who0047", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0985", "whp0021", 1);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0985", "whp0019", 1);

    // para_cp0986a
    CMND_BTL_FORGET_SKILL(1, "para_cp0986", "whs0109", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0986", "whs0109", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0986", "whd0061", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0986", "whd0061", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0986", "whs0043", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0986", "whs0043", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0986", "who0043", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0986", "who0043", 4);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0986", "whp0021", 1);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0986", "whp0019", 1);

    // para_cp0987a
    CMND_BTL_FORGET_SKILL(1, "para_cp0987", "whs0109", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0987", "whs0109", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0987", "who0059", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0987", "who0059", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0987", "whp0014", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0987", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp0987", "whs0029", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0987", "whs0029", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0987", "whp0019", 1);

    // para_cp0988a
    CMND_BTL_FORGET_SKILL(1, "para_cp0988", "whs0109", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0988", "whs0109", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0988", "whs0091", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0988", "whs0091", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0988", "who0046", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0988", "who0046", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0988", "whs0122", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0988", "whs0122", 4);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0988", "whp0021", 1);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0988", "whp0019", 1);

    // para_cp0989a
    CMND_BTL_FORGET_SKILL(1, "para_cp0989", "who0063", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0989", "who0063", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0989", "whp0012", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0989", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp0989", "whs0067", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0989", "whs0067", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0989", "whp0029", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0989", "whp0019", 1);
};

BtlSetting <- function () {
    CMND_BTL_CHANGE_UNIFORM(1, "para_cp0989", 9309, 0, 0);

    // Remove fighting spirit for user team
    CMND_SET_GLOBAL_BIT_FLAG(1402, 1);

    GiveChronoStonesGalaxyUniform(0);
    if (CMND_GET_GLOBAL_BIT_FLAG(1750)) {
		SwapUniform(0);
	}
	GiveSpecialUniformToPlayer(0);

    CMND_TRAIN_RIVAL_PLAYER("para_cp0978", [90, 40, 40, 50, 36, 46, 110, 64], ["Catch", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0979", [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0980", [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0981", [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0982", [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0983", [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0989", [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Kick"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0985", [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0986", [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0987", [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0988", [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0984", [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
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
