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
    // para_cp1544a
    CMND_BTL_FORGET_SKILL(1, "para_cp1544", "whk0053", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1544", "whk0053", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp1544", "whd0063", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1544", "whd0063", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp1544", "whp0010", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1544", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp1544", "whp0019", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1544", "whp0019", 1);

    // para_cp1545a
    CMND_BTL_FORGET_SKILL(1, "para_cp1545", "whd0063", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1545", "whd0063", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp1545", "whk0053", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1545", "whk0053", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp1545", "who0030", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1545", "who0030", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp1545", "whd0046", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1545", "whd0046", 4);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1545", "whp0021", 1);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1545", "whp0019", 1);

    // para_cp1546a
    CMND_BTL_FORGET_SKILL(1, "para_cp1546", "whd0063", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1546", "whd0063", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp1546", "who0061", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1546", "who0061", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp1546", "whd0029", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1546", "whd0029", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp1546", "whd0003", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1546", "whd0003", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1546", "whp0021", 1);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1546", "whp0019", 1);

    // para_cp1547a
    CMND_BTL_FORGET_SKILL(1, "para_cp1547", "who0061", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1547", "who0061", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp1547", "who0030", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1547", "who0030", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp1547", "whp0029", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1547", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp1547", "whd0046", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1547", "whd0046", 4);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1547", "whp0019", 1);

    // para_cp1548a
    CMND_BTL_FORGET_SKILL(1, "para_cp1548", "who0061", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1548", "who0061", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp1548", "whd0063", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1548", "whd0063", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp1548", "whd0056", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1548", "whd0056", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp1548", "who0006", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1548", "who0006", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1548", "whp0021", 1);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1548", "whp0019", 1);

    // para_cp1549a
    CMND_BTL_FORGET_SKILL(1, "para_cp1549", "who0061", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1549", "who0061", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp1549", "whd0063", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1549", "whd0063", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp1549", "whp0015", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1549", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp1549", "whd0048", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1549", "whd0048", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1549", "whp0019", 1);

    // para_cp1553a
    CMND_BTL_FORGET_SKILL(1, "para_cp1553", "who0061", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1553", "who0061", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp1553", "whs0111", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1553", "whs0111", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp1553", "whs0092", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1553", "whs0092", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp1553", "whs0050", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1553", "whs0050", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1553", "whp0021", 1);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1553", "whp0019", 1);

    // para_cp1551a
    CMND_BTL_FORGET_SKILL(1, "para_cp1551", "whs0111", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1551", "whs0111", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp1551", "who0061", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1551", "who0061", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp1551", "whd0063", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1551", "whd0063", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp1551", "whp0015", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1551", "whp0021", 1);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1551", "whp0019", 1);

    // para_cp1552a
    CMND_BTL_FORGET_SKILL(1, "para_cp1552", "whs0111", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1552", "whs0111", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp1552", "who0061", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1552", "who0061", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp1552", "whd0063", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1552", "whd0063", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp1552", "who0032", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1552", "who0032", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1552", "whp0021", 1);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1552", "whp0019", 1);

    // para_cp1555a
    CMND_BTL_FORGET_SKILL(1, "para_cp1555", "whs0120", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1555", "whs0120", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp1555", "whp0014", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1555", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp1555", "who0002", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1555", "who0002", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp1555", "whp0029", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1555", "whp0019", 1);

    // para_cp1556a
    CMND_BTL_FORGET_SKILL(1, "para_cp1556", "whs0120", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1556", "whs0120", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp1556", "whp0013", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1556", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp1556", "who0056", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1556", "who0056", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp1556", "whp0029", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1556", "whp0019", 1);

    // para_cp1550a
    CMND_BTL_FORGET_SKILL(1, "para_cp1550", "whs0111", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1550", "whs0111", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp1550", "who0054", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1550", "who0054", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp1550", "who0020", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1550", "who0020", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp1550", "whs0100", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1550", "whs0100", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1550", "whp0021", 1);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1550", "whp0019", 1);
};

BtlSetting <- function () {
    CMND_BTL_CHANGE_UNIFORM(1, "para_cp1555", 9311, 0, 0);
    CMND_BTL_CHANGE_UNIFORM(1, "para_cp1556", 9312, 0, 0);

    // Remove fighting spirit for user team
    CMND_SET_GLOBAL_BIT_FLAG(1402, 1);

    GiveChronoStonesGalaxyUniform(0);
    if (CMND_GET_GLOBAL_BIT_FLAG(1750)) {
		SwapUniform(0);
	}
	GiveSpecialUniformToPlayer(0);

    CMND_TRAIN_RIVAL_PLAYER("para_cp1544", [90, 40, 40, 50, 36, 46, 110, 64], ["Catch", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp1545", [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp1546", [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp1547", [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp1548", [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp1549", [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp1553", [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp1551", [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp1552", [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp1555", [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp1556", [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp1550", [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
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
