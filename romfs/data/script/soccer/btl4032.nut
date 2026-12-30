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
    // para_cp1597a
    CMND_BTL_FORGET_SKILL(1, "para_cp1597", "whk0058", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1597", "whk0058", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp1597", "whp0017", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1597", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp1597", "whk0014", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1597", "whk0014", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp1597", "whk0051", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1597", "whk0051", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1597", "whp0019", 1);

    // para_cp1600a
    CMND_BTL_FORGET_SKILL(1, "para_cp1600", "whd0068", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1600", "whd0068", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp1600", "whd0056", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1600", "whd0056", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp1600", "who0029", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1600", "who0029", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp1600", "whd0061", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1600", "whd0061", 4);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1600", "whp0021", 1);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1600", "whp0019", 1);

    // para_cp1592a
    CMND_BTL_FORGET_SKILL(1, "para_cp1592", "whd0067", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1592", "whd0067", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp1592", "whd0016", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1592", "whd0016", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp1592", "who0058", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1592", "who0058", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp1592", "whd0027", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1592", "whd0027", 4);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1592", "whp0021", 1);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1592", "whp0019", 1);

    // para_cp1587a
    CMND_BTL_FORGET_SKILL(1, "para_cp1587", "whd0067", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1587", "whd0067", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp1587", "who0026", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1587", "who0026", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp1587", "whd0037", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1587", "whd0037", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp1587", "whd0046", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1587", "whd0046", 4);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1587", "whp0021", 1);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1587", "whp0019", 1);

    // para_cp1622a
    CMND_BTL_FORGET_SKILL(1, "para_cp1622", "whd0068", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1622", "whd0068", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp1622", "whs0011", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1622", "whs0011", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp1622", "who0014", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1622", "who0014", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp1622", "whd0062", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1622", "whd0062", 4);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1622", "whp0021", 1);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1622", "whp0019", 1);

    // para_cp1589a
    CMND_BTL_FORGET_SKILL(1, "para_cp1589", "whd0067", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1589", "whd0067", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp1589", "whd0014", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1589", "whd0014", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp1589", "whd0022", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1589", "whd0022", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp1589", "whd0049", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1589", "whd0049", 4);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1589", "whp0021", 1);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1589", "whp0019", 1);

    // para_cp1596a
    CMND_BTL_FORGET_SKILL(1, "para_cp1596", "who0065", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1596", "who0065", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp1596", "whp0013", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1596", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp1596", "whs0024", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1596", "whs0024", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp1596", "whs0031", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1596", "whs0031", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1596", "whp0019", 1);

    // para_cp1624a
    CMND_BTL_FORGET_SKILL(1, "para_cp1624", "who0066", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1624", "who0066", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp1624", "who0010", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1624", "who0010", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp1624", "whd0034", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1624", "whd0034", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp1624", "whs0060", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1624", "whs0060", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1624", "whp0021", 1);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1624", "whp0019", 1);

    // para_cp1593a
    CMND_BTL_FORGET_SKILL(1, "para_cp1593", "who0065", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1593", "who0065", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp1593", "whp0024", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1593", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp1593", "whd0032", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1593", "whd0032", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp1593", "who0032", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1593", "who0032", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1593", "whp0019", 1);

    // para_cp1595a
    CMND_BTL_FORGET_SKILL(1, "para_cp1595", "whs0117", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1595", "whs0117", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp1595", "who0065", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1595", "who0065", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp1595", "whs0124", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1595", "whs0124", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp1595", "whs0119", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1595", "whs0119", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1595", "whp0021", 1);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1595", "whp0019", 1);

    // para_cp1626a
    CMND_BTL_FORGET_SKILL(1, "para_cp1626", "whs0118", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1626", "whs0118", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp1626", "who0066", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1626", "who0066", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp1626", "whs0125", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1626", "whs0125", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp1626", "whs0119", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1626", "whs0119", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1626", "whp0021", 1);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1626", "whp0019", 1);

    // para_cp1586a
    CMND_BTL_FORGET_SKILL(1, "para_cp1586", "whk0057", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1586", "whk0057", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp1586", "whp0018", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1586", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp1586", "whk0040", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1586", "whk0040", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp1586", "whk0016", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1586", "whk0016", 4);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1586", "whp0019", 1);

    // para_cp1599a
    CMND_BTL_FORGET_SKILL(1, "para_cp1599", "whd0068", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1599", "whd0068", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp1599", "whd0014", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1599", "whd0014", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp1599", "who0021", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1599", "who0021", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp1599", "whd0035", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1599", "whd0035", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1599", "whp0021", 1);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1599", "whp0019", 1);

    // para_cp1590a
    CMND_BTL_FORGET_SKILL(1, "para_cp1590", "whd0067", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1590", "whd0067", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp1590", "who0004", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1590", "who0004", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp1590", "who0035", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1590", "who0035", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp1590", "whd0065", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1590", "whd0065", 4);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1590", "whp0021", 1);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1590", "whp0019", 1);

    // para_cp1627a
    CMND_BTL_FORGET_SKILL(1, "para_cp1627", "who0066", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1627", "who0066", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp1627", "whp0015", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1627", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp1627", "whd0053", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1627", "whd0053", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp1627", "who0063", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1627", "who0063", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1627", "whp0019", 1);

    // para_cp1625a
    CMND_BTL_FORGET_SKILL(1, "para_cp1625", "who0066", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1625", "who0066", 5);
    CMND_BTL_FORGET_SKILL(1, "para_cp1625", "whp0024", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1625", "whp0021", 1);
    CMND_BTL_FORGET_SKILL(1, "para_cp1625", "whs0097", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1625", "whs0097", 4);
    CMND_BTL_FORGET_SKILL(1, "para_cp1625", "who0032", false);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1625", "who0032", 5);
    CMND_BTL_LEARNING_SKILL(1, "para_cp1625", "whp0019", 1);
};

BtlSetting <- function () {
    // Remove fighting spirit for user team
    CMND_SET_GLOBAL_BIT_FLAG(1402, 1);

    GiveChronoStonesGalaxyUniform(0);
    if (CMND_GET_GLOBAL_BIT_FLAG(1750)) {
		SwapUniform(0);
	}
	GiveSpecialUniformToPlayer(0);

    CMND_TRAIN_RIVAL_PLAYER("para_cp1597", [90, 40, 40, 50, 36, 46, 110, 64], ["Catch", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp1600", [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp1592", [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp1587", [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp1622", [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp1589", [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp1596", [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp1624", [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp1593", [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp1595", [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp1626", [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp1586", [90, 40, 40, 50, 36, 46, 110, 64], ["Catch", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp1599", [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp1590", [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp1627", [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER("para_cp1625", [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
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
