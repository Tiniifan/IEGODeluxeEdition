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
    // para_cp0966a
    CMND_BTL_FORGET_SKILL(1, "para_cp0966", "whk0050", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0966", "whk0050", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0966", "whd0060", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0966", "whd0060", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0966", "whp0029", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0966", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp0966", "whk0002", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0966", "whk0002", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0966", "whp0019", 1);

    // para_cp0967a
    CMND_BTL_FORGET_SKILL(1, "para_cp0967", "whd0060", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0967", "whd0060", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0967", "who0058", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0967", "who0058", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0967", "who0035", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0967", "who0035", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0967", "whd0059", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0967", "whd0059", 4);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0967", "whp0021", 1);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0967", "whp0019", 1);

    // para_cp0968a
    CMND_BTL_FORGET_SKILL(1, "para_cp0968", "whd0060", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0968", "whd0060", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0968", "whk0050", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0968", "whk0050", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp0968", "whp0011", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0968", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp0968", "whd0022", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0968", "whd0022", 4);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0968", "whp0019", 1);

    // para_cp0977a
    CMND_BTL_FORGET_SKILL(1, "para_cp0977", "whd0065", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0977", "whd0065", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0977", "whp0011", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0977", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp0977", "who0055", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0977", "who0055", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0977", "whp0029", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0977", "whp0019", 1);

    // para_cp0970a
    CMND_BTL_FORGET_SKILL(1, "para_cp0970", "whd0060", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0970", "whd0060", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0970", "who0052", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0970", "who0052", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0970", "whp0018", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0970", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp0970", "whd0059", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0970", "whd0059", 4);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0970", "whp0019", 1);

    // para_cp0971a
    CMND_BTL_FORGET_SKILL(1, "para_cp0971", "whd0060", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0971", "whd0060", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0971", "who0058", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0971", "who0058", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0971", "whp0015", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0971", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp0971", "whd0053", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0971", "whd0053", 4);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0971", "whp0019", 1);

    // para_cp0972a
    CMND_BTL_FORGET_SKILL(1, "para_cp0972", "who0058", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0972", "who0058", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0972", "whs0108", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0972", "whs0108", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0972", "whd0060", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0972", "whd0060", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0972", "whs0063", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0972", "whs0063", 4);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0972", "whp0021", 1);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0972", "whp0019", 1);

    // para_cp0973a
    CMND_BTL_FORGET_SKILL(1, "para_cp0973", "whs0108", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0973", "whs0108", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0973", "who0058", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0973", "who0058", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0973", "whs0034", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0973", "whs0034", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0973", "whs0058", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0973", "whs0058", 4);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0973", "whp0021", 1);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0973", "whp0019", 1);

    // para_cp0974a
    CMND_BTL_FORGET_SKILL(1, "para_cp0974", "whs0108", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0974", "whs0108", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0974", "who0058", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0974", "who0058", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0974", "whs0011", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0974", "whs0011", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0974", "whs0059", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0974", "whs0059", 4);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0974", "whp0021", 1);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0974", "whp0019", 1);

    // para_cp0975a
    CMND_BTL_FORGET_SKILL(1, "para_cp0975", "whs0108", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0975", "whs0108", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0975", "who0058", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0975", "who0058", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0975", "whs0049", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0975", "whs0049", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0975", "whs0099", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0975", "whs0099", 4);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0975", "whp0021", 1);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0975", "whp0019", 1);

    // para_cp0976a
    CMND_BTL_FORGET_SKILL(1, "para_cp0976", "whs0108", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0976", "whs0108", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0976", "who0058", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0976", "who0058", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0976", "whs0018", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0976", "whs0018", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0976", "whs0064", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0976", "whs0064", 4);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0976", "whp0021", 1);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0976", "whp0019", 1);

    // para_cp0969a
    CMND_BTL_FORGET_SKILL(1, "para_cp0969", "whd0060", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0969", "whd0060", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0969", "whs0108", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0969", "whs0108", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0969", "who0058", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0969", "who0058", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp0969", "who0015", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0969", "who0015", 4);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0969", "whp0021", 1);
    CMND_BTL_LEARNING_SKILL(1, "para_cp0969", "whp0019", 1);
};

BtlSetting <- function () {
    // Remove fighting spirit for user team
    CMND_SET_GLOBAL_BIT_FLAG(1402, 1);

    GiveChronoStonesGalaxyUniform(0);
	if (CMND_GET_GLOBAL_BIT_FLAG(1750)) {
		SwapUniform(0);
	}
	GiveSpecialUniformToPlayer(0);

    CMND_TRAIN_RIVAL_PLAYER("para_cp0895", [90, 40, 40, 50, 36, 46, 110, 64], ["Catch", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0896", [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0897", [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0898", [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0899", [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0900", [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0901", [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0008", [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0009", [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0010", [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0902", [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0903", [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp0005", [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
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
