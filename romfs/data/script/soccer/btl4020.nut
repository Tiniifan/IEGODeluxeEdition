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
    // para_cp0944a
    CMND_BTL_FORGET_SKILL(1, "para_cp0944", "whk0049", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0944", "whk0049", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0944", "whk0005", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0944", "whk0005", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0944", "whp0010", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0944", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp0944", "whk0040", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0944", "whk0040", 4);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0944", "whp0019", 1);

    // para_cp0945a
    CMND_BTL_FORGET_SKILL(1, "para_cp0945", "whd0058", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0945", "whd0058", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0945", "whk0049", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0945", "whk0049", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0945", "who0004", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0945", "who0004", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0945", "whs0056", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0945", "whs0056", 4);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0945", "whp0021", 1);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0945", "whp0019", 1);

    // para_cp0946a
    CMND_BTL_FORGET_SKILL(1, "para_cp0946", "whd0058", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0946", "whd0058", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0946", "whp0011", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0946", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp0946", "who0006", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0946", "who0006", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0946", "whd0018", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0946", "whd0018", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0946", "whp0019", 1);

    // para_cp0947a
    CMND_BTL_FORGET_SKILL(1, "para_cp0947", "whd0058", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0947", "whd0058", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0947", "who0056", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0947", "who0056", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0947", "whd0016", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0947", "whd0016", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0947", "who0015", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0947", "who0015", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0947", "whp0021", 1);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0947", "whp0019", 1);

    // para_cp0948a
    CMND_BTL_FORGET_SKILL(1, "para_cp0948", "who0056", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0948", "who0056", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0948", "who0048", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0948", "who0048", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0948", "whp0039", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0948", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp0948", "whs0007", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0948", "whs0007", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0948", "whp0019", 1);

    // para_cp0949a
    CMND_BTL_FORGET_SKILL(1, "para_cp0949", "who0056", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0949", "who0056", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0949", "whd0058", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0949", "whd0058", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0949", "whp0014", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0949", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp0949", "whs0009", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0949", "whs0009", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0949", "whp0019", 1);

    // para_cp0950a
    CMND_BTL_FORGET_SKILL(1, "para_cp0950", "who0056", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0950", "who0056", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0950", "whd0058", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0950", "whd0058", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0950", "whs0106", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0950", "whs0106", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0950", "whp0024", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0950", "whp0021", 1);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0950", "whp0019", 1);

    // para_cp0951a
    CMND_BTL_FORGET_SKILL(1, "para_cp0951", "who0056", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0951", "who0056", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0951", "who0010", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0951", "who0010", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0951", "whd0048", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0951", "whd0048", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0951", "whs0099", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0951", "whs0099", 4);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0951", "whp0021", 1);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0951", "whp0019", 1);

    // para_cp0952a
    CMND_BTL_FORGET_SKILL(1, "para_cp0952", "who0056", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0952", "who0056", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0952", "whs0106", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0952", "whs0106", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0952", "whs0098", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0952", "whs0098", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0952", "whs0009", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0952", "whs0009", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0952", "whp0021", 1);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0952", "whp0019", 1);

    // para_cp0953a
    CMND_BTL_FORGET_SKILL(1, "para_cp0953", "who0056", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0953", "who0056", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0953", "whs0106", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0953", "whs0106", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0953", "who0052", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0953", "who0052", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0953", "whs0059", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0953", "whs0059", 4);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0953", "whp0021", 1);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0953", "whp0019", 1);

    // para_cp0954a
    CMND_BTL_FORGET_SKILL(1, "para_cp0954", "whs0106", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0954", "whs0106", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0954", "who0056", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0954", "who0056", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0954", "whs0017", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0954", "whs0017", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0954", "whs0058", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0954", "whs0058", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0954", "whp0021", 1);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0954", "whp0019", 1);
};

BtlSetting <- function () {
    // Remove fighting spirit for user team
    CMND_SET_GLOBAL_BIT_FLAG(1402, 1);

    GiveChronoStonesGalaxyUniform(0);
	if (CMND_GET_GLOBAL_BIT_FLAG(1750)) {
		SwapUniform(0);
	}
	GiveSpecialUniformToPlayer(0);

    CMND_TRAIN_RIVAL_PLAYER("para_cp0944", [90, 40, 40, 50, 36, 46, 110, 64], ["Catch", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0945", [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0946", [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0947", [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0948", [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0949", [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0950", [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0951", [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0952", [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0953", [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0954", [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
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
