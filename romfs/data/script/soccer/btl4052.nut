divine <- "para_cp0301";
pool <- "para_cp0302";
destroyer <- "para_cp0303";
pierce <- "para_cp0304";
moonlight <- "para_cp0305";
godmother <- "para_cp0306";
wise <- "para_cp0307";
fourseasons <- "para_cp0308";
worldstream <- "para_cp0309";
heavens <- "para_cp0310";
aqua <- "para_cp0311";
dawn <- "para_cp0312";
brandish <- "para_cp0313";
law <- "para_cp0314";
carrier <- "para_cp0315";
hunter <- "para_cp0316";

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

	// divine
    BtlSetSpecialMove(1, divine, 0, CMND_GET_HASH("whk0011a"), 5);
    BtlSetSpecialMove(1, divine, 1, CMND_GET_HASH("whk0013a"), 4);
    BtlSetSpecialMove(1, divine, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, divine, 3, CMND_GET_HASH("whp0034"), 1);

    // pool
    BtlSetSpecialMove(1, pool, 0, CMND_GET_HASH("whd0009a"), 5);
    BtlSetSpecialMove(1, pool, 1, CMND_GET_HASH("whd0018a"), 5);
    BtlSetSpecialMove(1, pool, 2, CMND_GET_HASH("who0017a"), 5);
    BtlSetSpecialMove(1, pool, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, pool, 4, CMND_GET_HASH("whp0029"), 1);

    // destroyer
    BtlSetSpecialMove(1, destroyer, 0, CMND_GET_HASH("whd0009a"), 5);
    BtlSetSpecialMove(1, destroyer, 1, CMND_GET_HASH("whd0022a"), 5);
    BtlSetSpecialMove(1, destroyer, 2, CMND_GET_HASH("who0065a"), 4);
    BtlSetSpecialMove(1, destroyer, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, destroyer, 4, CMND_GET_HASH("whp0029"), 1);

    // pierce
    BtlSetSpecialMove(1, pierce, 0, CMND_GET_HASH("whd0009a"), 5);
    BtlSetSpecialMove(1, pierce, 1, CMND_GET_HASH("whd0046a"), 4);
    BtlSetSpecialMove(1, pierce, 2, CMND_GET_HASH("who0022a"), 5);
    BtlSetSpecialMove(1, pierce, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, pierce, 4, CMND_GET_HASH("whp0029"), 1);

    // moonlight
    BtlSetSpecialMove(1, moonlight, 0, CMND_GET_HASH("whd0009a"), 5);
    BtlSetSpecialMove(1, moonlight, 1, CMND_GET_HASH("whd0067a"), 5);
    BtlSetSpecialMove(1, moonlight, 2, CMND_GET_HASH("who0017a"), 5);
    BtlSetSpecialMove(1, moonlight, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, moonlight, 4, CMND_GET_HASH("whp0029"), 1);

    // godmother
    BtlSetSpecialMove(1, godmother, 0, CMND_GET_HASH("who0017a"), 5);
    BtlSetSpecialMove(1, godmother, 1, CMND_GET_HASH("who0027a"), 4);
    BtlSetSpecialMove(1, godmother, 2, CMND_GET_HASH("whd0009a"), 5);
    BtlSetSpecialMove(1, godmother, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, godmother, 4, CMND_GET_HASH("whp0029"), 1);

    // wise
    BtlSetSpecialMove(1, wise, 0, CMND_GET_HASH("whs0001a"), 4);
    BtlSetSpecialMove(1, wise, 1, CMND_GET_HASH("whs0012a"), 5);
    BtlSetSpecialMove(1, wise, 2, CMND_GET_HASH("who0017a"), 5);
    BtlSetSpecialMove(1, wise, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, wise, 4, CMND_GET_HASH("whp0029"), 1);

    // fourseasons
    BtlSetSpecialMove(1, fourseasons, 0, CMND_GET_HASH("whs0035a"), 4);
    BtlSetSpecialMove(1, fourseasons, 1, CMND_GET_HASH("whs0012a"), 5);
    BtlSetSpecialMove(1, fourseasons, 2, CMND_GET_HASH("who0017a"), 5);
    BtlSetSpecialMove(1, fourseasons, 3, CMND_GET_HASH("whd0009a"), 5);
    BtlSetSpecialMove(1, fourseasons, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, fourseasons, 5, CMND_GET_HASH("whp0029"), 1);

    // worldstream
    BtlSetSpecialMove(1, worldstream, 0, CMND_GET_HASH("whs0001a"), 4);
    BtlSetSpecialMove(1, worldstream, 1, CMND_GET_HASH("whs0012a"), 5);
    BtlSetSpecialMove(1, worldstream, 2, CMND_GET_HASH("who0017a"), 5);
    BtlSetSpecialMove(1, worldstream, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, worldstream, 4, CMND_GET_HASH("whp0029"), 1);

    // heavens
    BtlSetSpecialMove(1, heavens, 0, CMND_GET_HASH("whs0129a"), 4);
    BtlSetSpecialMove(1, heavens, 1, CMND_GET_HASH("whs0012a"), 5);
    BtlSetSpecialMove(1, heavens, 2, CMND_GET_HASH("who0017a"), 5);
    BtlSetSpecialMove(1, heavens, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, heavens, 4, CMND_GET_HASH("whp0029"), 1);

    // aqua
    BtlSetSpecialMove(1, aqua, 0, CMND_GET_HASH("whs0057a"), 4);
    BtlSetSpecialMove(1, aqua, 1, CMND_GET_HASH("whs0012a"), 5);
    BtlSetSpecialMove(1, aqua, 2, CMND_GET_HASH("who0017a"), 5);
    BtlSetSpecialMove(1, aqua, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, aqua, 4, CMND_GET_HASH("whp0029"), 1);

    // dawn
    BtlSetSpecialMove(1, dawn, 0, CMND_GET_HASH("whk0011a"), 5);
    BtlSetSpecialMove(1, dawn, 1, CMND_GET_HASH("whk0012a"), 4);
    BtlSetSpecialMove(1, dawn, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, dawn, 3, CMND_GET_HASH("whp0034"), 1);

    // brandish
    BtlSetSpecialMove(1, brandish, 0, CMND_GET_HASH("whd0009a"), 5);
    BtlSetSpecialMove(1, brandish, 1, CMND_GET_HASH("whd0022a"), 5);
    BtlSetSpecialMove(1, brandish, 2, CMND_GET_HASH("who0065a"), 4);
    BtlSetSpecialMove(1, brandish, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, brandish, 4, CMND_GET_HASH("whp0029"), 1);

    // law
    BtlSetSpecialMove(1, law, 0, CMND_GET_HASH("who0022a"), 5);
    BtlSetSpecialMove(1, law, 1, CMND_GET_HASH("who0020a"), 4);
    BtlSetSpecialMove(1, law, 2, CMND_GET_HASH("whd0009a"), 5);
    BtlSetSpecialMove(1, law, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, law, 4, CMND_GET_HASH("whp0029"), 1);

    // carrier
    BtlSetSpecialMove(1, carrier, 0, CMND_GET_HASH("whs0012a"), 5);
    BtlSetSpecialMove(1, carrier, 1, CMND_GET_HASH("who0017a"), 5);
    BtlSetSpecialMove(1, carrier, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, carrier, 3, CMND_GET_HASH("whp0029"), 1);

    // hunter
    BtlSetSpecialMove(1, hunter, 0, CMND_GET_HASH("who0017a"), 5);
    BtlSetSpecialMove(1, hunter, 1, CMND_GET_HASH("whd0009a"), 5);
    BtlSetSpecialMove(1, hunter, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, hunter, 3, CMND_GET_HASH("whp0029"), 1);

};

BtlSetting <- function () {

    GiveChronoStonesGalaxyUniform(0);
    if (CMND_GET_GLOBAL_BIT_FLAG(1750)) {
		SwapUniform(0);
	}
	GiveSpecialUniformToPlayer(0);

    BtlSetAvatarLevel(1, fourseasons, 6);
    BtlSetAvatarLevel(1, godmother, 6);
    BtlSetAvatarLevel(1, wise, 6);
    BtlSetAvatar(1, divine, CMND_GET_HASH("ck0039"), 6);

    CMND_TRAIN_RIVAL_PLAYER(divine, [90, 40, 40, 50, 36, 46, 110, 64], ["Catch", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(pool, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(destroyer, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(pierce, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(moonlight, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(godmother, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(wise, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(fourseasons, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(worldstream, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(aqua, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(heavens, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);

    CMND_TRAIN_RIVAL_PLAYER(dawn, [90, 40, 40, 50, 36, 46, 110, 64], ["Catch", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(brandish, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(law, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(carrier, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(hunter, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
};

ScBtlResult <- function () {
    local isWin = 0;
    isWin = CMND_BTL_GET_RESULT();
    if (isWin) { } else { }
};

CallMatchBeginMatch <- function () {

    CMND_BTL_SET_DISABLE_AVATER(godmother, true);

 };

CallMatchKickoffFirst <- function () { };

CallMatchEndResultFirst <- function () { };

CallMatchEndHalf <- function ( teamWin, id0, id1 ) { };

CallMatchKickoffSecond <- function () {

    CMND_BTL_SET_DISABLE_AVATER(godmother, false);

 };

CallMatchEndMatch <- function ( teamWin, id0, id1 ) { };
