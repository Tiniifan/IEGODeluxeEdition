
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
    // para_cp0922a
    CMND_BTL_FORGET_SKILL(1, "para_cp0922", "whk0047", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0922", "whk0047", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0922", "whk0026", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0922", "whk0026", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0922", "whp0010", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0922", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp0922", "whk0001", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0922", "whk0001", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0922", "whp0019", 1);

    // para_cp0923a
    CMND_BTL_FORGET_SKILL(1, "para_cp0923", "whd0055", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0923", "whd0055", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0923", "whd0002", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0923", "whd0002", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0923", "whp0016", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0923", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp0923", "whk0007", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0923", "whk0007", 4);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0923", "whp0019", 1);

    // para_cp0924a
    CMND_BTL_FORGET_SKILL(1, "para_cp0924", "whd0055", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0924", "whd0055", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0924", "whp0022", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0924", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp0924", "whk0005", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0924", "whk0005", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0924", "who0015", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0924", "who0015", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0924", "whp0019", 1);

    // para_cp0925a
    CMND_BTL_FORGET_SKILL(1, "para_cp0925", "whd0055", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0925", "whd0055", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0925", "who0003", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0925", "who0003", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0925", "whp0016", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0925", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp0925", "who0046", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0925", "who0046", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0925", "whp0019", 1);

    // para_cp0926a
    CMND_BTL_FORGET_SKILL(1, "para_cp0926", "whd0055", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0926", "whd0055", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0926", "who0010", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0926", "who0010", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0926", "whp0022", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0926", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp0926", "whs0094", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0926", "whs0094", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0926", "whp0019", 1);

    // para_cp0927a
    CMND_BTL_FORGET_SKILL(1, "para_cp0927", "who0050", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0927", "who0050", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0927", "whs0091", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0927", "whs0091", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0927", "whd0055", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0927", "whd0055", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0927", "whp0016", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0927", "whp0021", 1);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0927", "whp0019", 1);

    // para_cp0928a
    CMND_BTL_FORGET_SKILL(1, "para_cp0928", "who0050", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0928", "who0050", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0928", "whd0047", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0928", "whd0047", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0928", "whp0014", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0928", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp0928", "who0020", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0928", "who0020", 4);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0928", "whp0019", 1);

    // para_cp0929a
    CMND_BTL_FORGET_SKILL(1, "para_cp0929", "who0050", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0929", "who0050", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0929", "whs0091", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0929", "whs0091", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0929", "whp0037", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0929", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp0929", "who0029", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0929", "who0029", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0929", "whp0019", 1);

    // para_cp0930a
    CMND_BTL_FORGET_SKILL(1, "para_cp0930", "who0050", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0930", "who0050", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0930", "whp0036", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0930", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp0930", "whd0048", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0930", "whd0048", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0930", "who0018", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0930", "who0018", 4);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0930", "whp0019", 1);

    // para_cp0931a
    CMND_BTL_FORGET_SKILL(1, "para_cp0931", "whs0091", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0931", "whs0091", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0931", "whs0098", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0931", "whs0098", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0931", "whp0018", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0931", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp0931", "whs0016", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0931", "whs0016", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0931", "whp0019", 1);

    // para_cp0932a
    CMND_BTL_FORGET_SKILL(1, "para_cp0932", "whs0091", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0932", "whs0091", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0932", "whs0022", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0932", "whs0022", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0932", "whp0015", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0932", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp0932", "whs0041", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0932", "whs0041", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0932", "whp0019", 1);


};

BtlSetting <- function () {
    // Remove fighting spirit for user team
    CMND_SET_GLOBAL_BIT_FLAG(1402, 1);

    GiveChronoStonesGalaxyUniform(0);
	if (CMND_GET_GLOBAL_BIT_FLAG(1750)) {
		SwapUniform(0);
	}
	GiveSpecialUniformToPlayer(0);

    CMND_TRAIN_RIVAL_PLAYER("para_cp0922", [90, 40, 40, 50, 36, 46, 110, 64], ["Catch", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0923", [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0924", [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0925", [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0926", [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0927", [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0928", [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0929", [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0930", [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0931", [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0932", [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);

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
