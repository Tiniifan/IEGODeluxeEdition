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
    // para_cp0990a
    CMND_BTL_FORGET_SKILL(1, "para_cp0990", "whk0052", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0990", "whk0052", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0990", "whd0062", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0990", "whd0062", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0990", "whp0022", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0990", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp0990", "whk0029", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0990", "whk0029", 4);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0990", "whp0019", 1);

    // para_cp0991a
    CMND_BTL_FORGET_SKILL(1, "para_cp0991", "whd0062", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0991", "whd0062", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0991", "whd0045", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0991", "whd0045", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0991", "who0060", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0991", "who0060", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0991", "whd0059", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0991", "whd0059", 4);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0991", "whp0021", 1);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0991", "whp0019", 1);

    // para_cp0992a
    CMND_BTL_FORGET_SKILL(1, "para_cp0992", "whd0062", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0992", "whd0062", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0992", "who0060", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0992", "who0060", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0992", "whd0052", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0992", "whd0052", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0992", "whk0052", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0992", "whk0052", 4);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0992", "whp0021", 1);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0992", "whp0019", 1);

    // para_cp0993a
    CMND_BTL_FORGET_SKILL(1, "para_cp0993", "who0060", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0993", "who0060", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0993", "whd0062", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0993", "whd0062", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0993", "whp0016", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0993", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp0993", "who0037", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0993", "who0037", 4);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0993", "whp0019", 1);

    // para_cp0994a
    CMND_BTL_FORGET_SKILL(1, "para_cp0994", "who0060", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0994", "who0060", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0994", "whd0062", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0994", "whd0062", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0994", "whp0029", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0994", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp0994", "whd0059", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0994", "whd0059", 4);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0994", "whp0019", 1);

    // para_cp0995a
    CMND_BTL_FORGET_SKILL(1, "para_cp0995", "who0060", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0995", "who0060", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0995", "whs0110", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0995", "whs0110", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0995", "whd0062", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0995", "whd0062", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0995", "who0057", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0995", "who0057", 4);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0995", "whp0021", 1);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0995", "whp0019", 1);

    // para_cp0996a
    CMND_BTL_FORGET_SKILL(1, "para_cp0996", "who0060", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0996", "who0060", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0996", "who0053", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0996", "who0053", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0996", "who0004", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0996", "who0004", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0996", "who0035", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0996", "who0035", 4);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0996", "whp0021", 1);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0996", "whp0019", 1);

    // para_cp0997a
    CMND_BTL_FORGET_SKILL(1, "para_cp0997", "whs0110", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0997", "whs0110", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0997", "who0060", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0997", "who0060", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0997", "whs0009", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0997", "whs0009", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0997", "whs0013", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0997", "whs0013", 4);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0997", "whp0021", 1);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0997", "whp0019", 1);

    // para_cp0998a
    CMND_BTL_FORGET_SKILL(1, "para_cp0998", "whs0110", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0998", "whs0110", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0998", "whs0011", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0998", "whs0011", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0998", "whp0013", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0998", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp0998", "whs0016", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0998", "whs0016", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0998", "whp0019", 1);

    // para_cp1543a
    CMND_BTL_FORGET_SKILL(1, "para_cp1543", "whs0113", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1543", "whs0113", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp1543", "whp0017", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1543", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp1543", "whd0045", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1543", "whd0045", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp1543", "whp0029", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1543", "whp0019", 1);

    // para_cp1000a
    CMND_BTL_FORGET_SKILL(1, "para_cp1000", "whs0110", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1000", "whs0110", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp1000", "who0060", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1000", "who0060", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp1000", "whs0001", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1000", "whs0001", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp1000", "whs0066", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1000", "whs0066", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1000", "whp0021", 1);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1000", "whp0019", 1);

    // para_cp0999a
    CMND_BTL_FORGET_SKILL(1, "para_cp0999", "whs0110", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0999", "whs0110", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0999", "whd0062", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0999", "whd0062", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0999", "who0037", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0999", "who0037", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0999", "whs0105", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0999", "whs0105", 4);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0999", "whp0021", 1);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0999", "whp0019", 1);
};

BtlSetting <- function () {
    CMND_BTL_CHANGE_UNIFORM(1, "para_cp1543", 9310, 0, 0);

    // Remove fighting spirit for user team
    CMND_SET_GLOBAL_BIT_FLAG(1402, 1);

    GiveChronoStonesGalaxyUniform(0);
    if (CMND_GET_GLOBAL_BIT_FLAG(1750)) {
		SwapUniform(0);
	}
	GiveSpecialUniformToPlayer(0);

    CMND_TRAIN_RIVAL_PLAYER("para_cp0990", [90, 40, 40, 50, 36, 46, 110, 64], ["Catch", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0991", [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0992", [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0993", [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0994", [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0995", [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0996", [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0997", [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0998", [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp1543", [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp1000", [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0999", [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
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
