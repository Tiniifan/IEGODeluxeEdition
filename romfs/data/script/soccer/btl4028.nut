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
    // para_cp1569a
    CMND_BTL_FORGET_SKILL(1, "para_cp1569", "whk0054", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1569", "whk0054", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp1569", "whk0026", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1569", "whk0026", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp1569", "whp0010", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1569", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp1569", "whk0023", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1569", "whk0023", 4);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1569", "whp0019", 1);

    // para_cp1570a
    CMND_BTL_FORGET_SKILL(1, "para_cp1570", "whd0064", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1570", "whd0064", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp1570", "who0062", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1570", "who0062", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp1570", "whp0024", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1570", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp1570", "whd0050", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1570", "whd0050", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1570", "whp0019", 1);

    // para_cp0977a
    CMND_BTL_FORGET_SKILL(1, "para_cp0977", "whd0065", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0977", "whd0065", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0977", "whp0011", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0977", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp0977", "who0055", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0977", "who0055", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0977", "whp0029", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0977", "whp0019", 1);

    // para_cp1571a
    CMND_BTL_FORGET_SKILL(1, "para_cp1571", "whd0064", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1571", "whd0064", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp1571", "who0062", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1571", "who0062", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp1571", "whp0040", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1571", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp1571", "whd0034", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1571", "whd0034", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1571", "whp0019", 1);

    // para_cp1572a
    CMND_BTL_FORGET_SKILL(1, "para_cp1572", "who0062", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1572", "who0062", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp1572", "whs0112", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1572", "whs0112", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp1572", "whp0036", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1572", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp1572", "whd0039", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1572", "whd0039", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1572", "whp0019", 1);

    // para_cp0989a
    CMND_BTL_FORGET_SKILL(1, "para_cp0989", "who0063", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0989", "who0063", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0989", "whp0012", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0989", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp0989", "whs0067", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0989", "whs0067", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0989", "whp0029", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0989", "whp0019", 1);

    // para_cp1573a
    CMND_BTL_FORGET_SKILL(1, "para_cp1573", "who0062", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1573", "who0062", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp1573", "whs0112", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1573", "whs0112", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp1573", "whp0016", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1573", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp1573", "whd0036", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1573", "whd0036", 4);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1573", "whp0019", 1);

    // para_cp1556a
    CMND_BTL_FORGET_SKILL(1, "para_cp1556", "whs0120", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1556", "whs0120", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp1556", "whp0013", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1556", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp1556", "who0056", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1556", "who0056", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp1556", "whp0029", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1556", "whp0019", 1);

    // para_cp1555a
    CMND_BTL_FORGET_SKILL(1, "para_cp1555", "whs0120", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1555", "whs0120", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp1555", "whp0014", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1555", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp1555", "who0002", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1555", "who0002", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp1555", "whp0029", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1555", "whp0019", 1);

    // para_cp0010a
    CMND_BTL_FORGET_SKILL(1, "para_cp0010", "whs0004", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0010", "whs0004", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0010", "whs0016", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0010", "whs0016", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0010", "whs0035", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0010", "whs0035", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0010", "whs0024", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0010", "whs0024", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0010", "whp0021", 1);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0010", "whp0019", 1);

    // para_cp1543a
    CMND_BTL_FORGET_SKILL(1, "para_cp1543", "whs0113", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1543", "whs0113", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp1543", "whp0017", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1543", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp1543", "whd0045", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1543", "whd0045", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp1543", "whp0029", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1543", "whp0019", 1);

    // para_cp1574a
    CMND_BTL_FORGET_SKILL(1, "para_cp1574", "whs0112", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1574", "whs0112", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp1574", "who0062", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1574", "who0062", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp1574", "whp0013", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1574", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp1574", "whs0063", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1574", "whs0063", 4);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1574", "whp0019", 1);
};

BtlSetting <- function () {
    // Remove fighting spirit for user team
    CMND_SET_GLOBAL_BIT_FLAG(1402, 1);

    GiveChronoStonesGalaxyUniform(0);
    if (CMND_GET_GLOBAL_BIT_FLAG(1750)) {
		SwapUniform(0);
	}
	GiveSpecialUniformToPlayer(0);

    CMND_TRAIN_RIVAL_PLAYER("para_cp1569", [90, 40, 40, 50, 36, 46, 110, 64], ["Catch", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp1570", [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0977", [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp1571", [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp1572", [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0989", [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Kick"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp1573", [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp1556", [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp1555", [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0010", [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp1543", [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp1574", [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
};

ScBtlResult <- function () {
    local isWin = 0;
    isWin = CMND_BTL_GET_RESULT();
    if (isWin) { } else { }
};

CallMatchBeginMatch <- function ()
{
	// Remove fighting spirit for opponent team
    CMND_BTL_SET_DISABLE_AVATER("para_cp0010", true);
};


CallMatchKickoffFirst <- function () { };

CallMatchEndResultFirst <- function () { };

CallMatchEndHalf <- function ( teamWin, id0, id1 ) { };

CallMatchKickoffSecond <- function () { };

CallMatchEndMatch <- function ( teamWin, id0, id1 ) {
    // Enable fighting spirit for user team
    CMND_SET_GLOBAL_BIT_FLAG(1402, 0);
};
