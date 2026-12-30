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
    // para_cp0895a
    CMND_BTL_FORGET_SKILL(1, "para_cp0895", "whp0039", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0895", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp0895", "whk0045", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0895", "whk0045", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0895", "whk0055", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0895", "whk0055", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0895", "whk0060", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0895", "whk0060", 4);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0895", "whp0019", 1);

    // para_cp0897a
    CMND_BTL_FORGET_SKILL(1, "para_cp0897", "whd0054", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0897", "whd0054", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0897", "whp0019", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0897", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp0897", "who0013", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0897", "who0013", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0897", "whd0069", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0897", "whd0069", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0897", "whp0019", 1);

    // para_cp0898a
    CMND_BTL_FORGET_SKILL(1, "para_cp0898", "whd0051", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0898", "whd0051", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0898", "whd0007", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0898", "whd0007", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0898", "who0008", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0898", "who0008", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0898", "whd0069", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0898", "whd0069", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0898", "whp0021", 1);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0898", "whp0019", 1);

    // para_cp0896a
    CMND_BTL_FORGET_SKILL(1, "para_cp0896", "whd0053", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0896", "whd0053", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0896", "who0034", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0896", "who0034", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0896", "whd0047", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0896", "whd0047", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0896", "who0069", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0896", "who0069", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0896", "whp0021", 1);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0896", "whp0019", 1);

    // para_cp0899a
    CMND_BTL_FORGET_SKILL(1, "para_cp0899", "whp0024", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0899", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp0899", "whd0052", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0899", "whd0052", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0899", "whs0122", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0899", "whs0122", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0899", "whp0021", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0899", "whp0019", 1);

    // para_cp0009a
    CMND_BTL_FORGET_SKILL(1, "para_cp0009", "whs0015", false);
    CMND_BTL_FORGET_SKILL(1, "para_cp0009", "who0010", false);
    CMND_BTL_FORGET_SKILL(1, "para_cp0009", "whs0021", false);
    CMND_BTL_FORGET_SKILL(1, "para_cp0009", "who0022", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0009", "whs0015", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0009", "who0022", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0009", "whd0056", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0009", "who0068", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0009", "whp0021", 1);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0009", "whp0019", 1);

    // para_cp0900a
    CMND_BTL_FORGET_SKILL(1, "para_cp0900", "whp0038", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0900", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp0900", "who0052", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0900", "who0052", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0900", "whs0102", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0900", "whs0102", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0900", "whd0049", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0900", "whd0049", 4);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0900", "whp0019", 1);

    // para_cp0901a
    CMND_BTL_FORGET_SKILL(1, "para_cp0901", "who0051", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0901", "who0051", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0901", "whs0101", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0901", "whs0101", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0901", "who0047", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0901", "who0047", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0901", "whs0096", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0901", "whs0096", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0901", "whp0021", 1);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0901", "whp0019", 1);

    // para_cp0008a
    CMND_BTL_FORGET_SKILL(1, "para_cp0008", "who0011", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0008", "whd0025", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0008", "whs0003", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0008", "who0054", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0008", "whd0008", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0008", "who0028", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0008", "whs0028", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0008", "whs0126", 4);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0008", "whp0021", 1);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0008", "whp0019", 1);

    // para_cp0010a
    CMND_BTL_FORGET_SKILL(1, "para_cp0010", "whs0004", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0010", "whs0024", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0010", "whs0016", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0010", "whs0104", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0010", "whs0035", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0010", "whs0035", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0010", "whs0024", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0010", "whs0121", 4);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0010", "whp0021", 1);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0010", "whp0019", 1);

    // para_cp1985a
    CMND_BTL_FORGET_SKILL(1, "para_cp1985", "whp0014", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1985", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp1985", "whs0100", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1985", "whs0100", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp1985", "whs0099", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1985", "whs0099", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp1985", "whs0123", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1985", "whs0123", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1985", "whp0019", 1);

    // para_cp0903a
    CMND_BTL_FORGET_SKILL(1, "para_cp0903", "whp0024", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0903", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp0903", "whs0116", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0903", "whs0116", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0903", "who0032", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0903", "who0032", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0903", "whs0089", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0903", "whs0089", 4);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0903", "whp0019", 1);

    // para_cp0005a
    CMND_BTL_FORGET_SKILL(1, "para_cp0005", "whs0007", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0005", "whk0003", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0005", "whd0012", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0005", "whd0012", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0005", "who0018", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0005", "whk0033", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0005", "whk0012", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0005", "whk0059", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0005", "whp0021", 1);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0005", "whp0019", 1);
};

BtlSetting <- function () {
    CMND_BTL_CHANGE_UNIFORM(1, "para_cp0005a", 223, 1, 1, 223);

    // Remove fighting spirit for user team
    CMND_SET_GLOBAL_BIT_FLAG(1402, 1);

    GiveChronoStonesGalaxyUniform(0);
    if (CMND_GET_GLOBAL_BIT_FLAG(1750)) {
		SwapUniform(0);
	}
	GiveSpecialUniformToPlayer(0);

    CMND_TRAIN_RIVAL_PLAYER("para_cp0895", [90, 40, 40, 50, 36, 46, 110, 64], ["Catch", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0897", [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0898", [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0896", [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0899", [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0009", [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0900", [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0901", [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0008", [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Kick"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0010", [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp1985", [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0903", [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0005", [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
};

ScBtlResult <- function () {
    local isWin = 0;
    isWin = CMND_BTL_GET_RESULT();
    if (isWin) { } else { }
};

CallMatchBeginMatch <- function ()
{
	// Remove fighting spirit for opponent team
	CMND_BTL_SET_DISABLE_AVATER("para_cp0008", true);
    CMND_BTL_SET_DISABLE_AVATER("para_cp0009", true);
    CMND_BTL_SET_DISABLE_AVATER("para_cp0010", true);
    CMND_BTL_SET_DISABLE_AVATER("para_cp0005", true);
};

CallMatchKickoffFirst <- function () { };

CallMatchEndResultFirst <- function () { };

CallMatchEndHalf <- function ( teamWin, id0, id1 ) { };

CallMatchKickoffSecond <- function () { };

CallMatchEndMatch <- function ( teamWin, id0, id1 ) {
    // Enable fighting spirit for user team
    CMND_SET_GLOBAL_BIT_FLAG(1402, 0);
};
