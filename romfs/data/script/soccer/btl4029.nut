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
    // para_cp1575a
    CMND_BTL_FORGET_SKILL(1, "para_cp1575", "whk0056", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1575", "whk0056", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp1575", "whp0018", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1575", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp1575", "whd0066", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1575", "whd0066", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp1575", "whk0018", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1575", "whk0018", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1575", "whp0019", 1);

    // para_cp1576a
    CMND_BTL_FORGET_SKILL(1, "para_cp1576", "whd0066", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1576", "whd0066", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp1576", "whd0056", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1576", "whd0056", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp1576", "whd0069", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1576", "whd0069", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp1576", "whd0015", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1576", "whd0015", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1576", "whp0021", 1);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1576", "whp0019", 1);

    // para_cp1577a
    CMND_BTL_FORGET_SKILL(1, "para_cp1577", "whd0066", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1577", "whd0066", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp1577", "whp0011", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1577", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp1577", "who0020", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1577", "who0020", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp1577", "whd0044", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1577", "whd0044", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1577", "whp0019", 1);

    // para_cp1578a
    CMND_BTL_FORGET_SKILL(1, "para_cp1578", "whd0066", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1578", "whd0066", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp1578", "whp0038", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1578", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp1578", "whd0052", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1578", "whd0052", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp1578", "whd0018", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1578", "whd0018", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1578", "whp0019", 1);

    // para_cp1579a
    CMND_BTL_FORGET_SKILL(1, "para_cp1579", "whd0066", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1579", "whd0066", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp1579", "whp0022", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1579", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp1579", "who0026", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1579", "who0026", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp1579", "whd0027", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1579", "whd0027", 4);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1579", "whp0019", 1);

    // para_cp1580a
    CMND_BTL_FORGET_SKILL(1, "para_cp1580", "whd0066", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1580", "whd0066", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp1580", "whd0011", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1580", "whd0011", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp1580", "whp0015", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1580", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp1580", "whd0041", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1580", "whd0041", 4);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1580", "whp0019", 1);

    // para_cp1581a
    CMND_BTL_FORGET_SKILL(1, "para_cp1581", "who0064", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1581", "who0064", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp1581", "whp0022", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1581", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp1581", "whd0052", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1581", "whd0052", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp1581", "who0016", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1581", "who0016", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1581", "whp0019", 1);

    // para_cp1582a
    CMND_BTL_FORGET_SKILL(1, "para_cp1582", "who0064", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1582", "who0064", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp1582", "who0009", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1582", "who0009", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp1582", "who0043", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1582", "who0043", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp1582", "who0032", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1582", "who0032", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1582", "whp0021", 1);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1582", "whp0019", 1);

    // para_cp1583a
    CMND_BTL_FORGET_SKILL(1, "para_cp1583", "whs0114", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1583", "whs0114", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp1583", "whp0036", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1583", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp1583", "who0001", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1583", "who0001", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp1583", "whs0093", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1583", "whs0093", 4);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1583", "whp0019", 1);

    // para_cp1584a
    CMND_BTL_FORGET_SKILL(1, "para_cp1584", "whs0115", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1584", "whs0115", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp1584", "whp0024", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1584", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp1584", "who0064", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1584", "who0064", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp1584", "whd0066", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1584", "whd0066", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1584", "whp0019", 1);

    // para_cp1585a
    CMND_BTL_FORGET_SKILL(1, "para_cp1585", "whs0114", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1585", "whs0114", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp1585", "whp0013", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1585", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp1585", "who0035", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1585", "who0035", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp1585", "whs0095", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1585", "whs0095", 4);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1585", "whp0019", 1);
};

BtlSetting <- function () {
    // Remove fighting spirit for user team
    CMND_SET_GLOBAL_BIT_FLAG(1402, 1);

    GiveChronoStonesGalaxyUniform(0);
    if (CMND_GET_GLOBAL_BIT_FLAG(1750)) {
		SwapUniform(0);
	}
	GiveSpecialUniformToPlayer(0);

    CMND_TRAIN_RIVAL_PLAYER("para_cp1575", [90, 40, 40, 50, 36, 46, 110, 64], ["Catch", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp1576", [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp1577", [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp1578", [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp1579", [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp1580", [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp1581", [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp1582", [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp1583", [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp1584", [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp1585", [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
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
