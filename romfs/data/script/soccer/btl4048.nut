whyte <- "para_cp0201";
kotch <- "para_cp0202";
lacier <- "para_cp0203";
horne <- "para_cp0204";
igloo <- "para_cp0205";
sled <- "para_cp0206";
chills <- "para_cp0207";
tundra <- "para_cp0208";
aurora <- "para_cp0209";
njord <- "para_cp0210";
hoarfrost <- "para_cp0211";
aisu <- "para_cp0212";
himalaya <- "para_cp0213";
wintry <- "para_cp0214";
brisk <- "para_cp0215";
grisley <- "para_cp0216";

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

	// whyte
    BtlSetSpecialMove(1, whyte, 0, CMND_GET_HASH("whk0006a"), 5);
    BtlSetSpecialMove(1, whyte, 1, CMND_GET_HASH("whk0014a"), 5);
    BtlSetSpecialMove(1, whyte, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, whyte, 3, CMND_GET_HASH("whp0029"), 1);

    // kotch
    BtlSetSpecialMove(1, kotch, 0, CMND_GET_HASH("whd0011a"), 4);
    BtlSetSpecialMove(1, kotch, 1, CMND_GET_HASH("whd0022a"), 5);
    BtlSetSpecialMove(1, kotch, 2, CMND_GET_HASH("who0012a"), 5);
    BtlSetSpecialMove(1, kotch, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, kotch, 4, CMND_GET_HASH("whp0029"), 1);

    // lacier
    BtlSetSpecialMove(1, lacier, 0, CMND_GET_HASH("whd0049a"), 4);
    BtlSetSpecialMove(1, lacier, 1, CMND_GET_HASH("whd0011a"), 4);
    BtlSetSpecialMove(1, lacier, 2, CMND_GET_HASH("who0012a"), 5);
    BtlSetSpecialMove(1, lacier, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, lacier, 4, CMND_GET_HASH("whp0029"), 1);

    // horne
    BtlSetSpecialMove(1, horne, 0, CMND_GET_HASH("whd0011a"), 4);
    BtlSetSpecialMove(1, horne, 1, CMND_GET_HASH("whd0044"), 5);
    BtlSetSpecialMove(1, horne, 2, CMND_GET_HASH("who0012a"), 5);
    BtlSetSpecialMove(1, horne, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, horne, 4, CMND_GET_HASH("whp0029"), 1);

    // igloo
    BtlSetSpecialMove(1, igloo, 0, CMND_GET_HASH("whd0070a"), 4);
    BtlSetSpecialMove(1, igloo, 1, CMND_GET_HASH("whd0050a"), 5);
    BtlSetSpecialMove(1, igloo, 2, CMND_GET_HASH("who0012a"), 5);
    BtlSetSpecialMove(1, igloo, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, igloo, 4, CMND_GET_HASH("whp0029"), 1);

    // sled
    BtlSetSpecialMove(1, sled, 1, CMND_GET_HASH("who0016a"), 5);
    BtlSetSpecialMove(1, sled, 2, CMND_GET_HASH("who0012a"), 5);
    BtlSetSpecialMove(1, sled, 3, CMND_GET_HASH("whd0011a"), 4);
    BtlSetSpecialMove(1, sled, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, sled, 5, CMND_GET_HASH("whp0029"), 1);

    // chills
    BtlSetSpecialMove(1, chills, 0, CMND_GET_HASH("who0012a"), 5);
    BtlSetSpecialMove(1, chills, 1, CMND_GET_HASH("whd0011a"), 4);
    BtlSetSpecialMove(1, chills, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, chills, 3, CMND_GET_HASH("whp0032"), 1);

    // tundra
    BtlSetSpecialMove(1, tundra, 0, CMND_GET_HASH("who0012a"), 5);
    BtlSetSpecialMove(1, tundra, 1, CMND_GET_HASH("whs0043a"), 5);
    BtlSetSpecialMove(1, tundra, 2, CMND_GET_HASH("whd0011a"), 4);
    BtlSetSpecialMove(1, tundra, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, tundra, 4, CMND_GET_HASH("whp0029"), 1);

    // aurora
    BtlSetSpecialMove(1, aurora, 0, CMND_GET_HASH("who0012a"), 5);
    BtlSetSpecialMove(1, aurora, 1, CMND_GET_HASH("whs0098a"), 4);
    BtlSetSpecialMove(1, aurora, 2, CMND_GET_HASH("whd0011a"), 4);
    BtlSetSpecialMove(1, aurora, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, aurora, 4, CMND_GET_HASH("whp0034"), 1);

    // njord
    BtlSetSpecialMove(1, njord, 0, CMND_GET_HASH("whs0029a"), 5);
    BtlSetSpecialMove(1, njord, 1, CMND_GET_HASH("whs0045a"), 5);
    BtlSetSpecialMove(1, njord, 2, CMND_GET_HASH("whs0098a"), 4);
    BtlSetSpecialMove(1, njord, 3, CMND_GET_HASH("who0012a"), 4);
    BtlSetSpecialMove(1, njord, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, njord, 5, CMND_GET_HASH("whp0029"), 1);

    // hoarfrost
    BtlSetSpecialMove(1, hoarfrost, 0, CMND_GET_HASH("whs0002a"), 5);
    BtlSetSpecialMove(1, hoarfrost, 1, CMND_GET_HASH("whs0051a"), 4);
    BtlSetSpecialMove(1, hoarfrost, 2, CMND_GET_HASH("who0019a"), 5);
    BtlSetSpecialMove(1, hoarfrost, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, hoarfrost, 4, CMND_GET_HASH("whp0029"), 1);

    // aisu
    BtlSetSpecialMove(1, aisu, 0, CMND_GET_HASH("whk0006a"), 5);
    BtlSetSpecialMove(1, aisu, 1, CMND_GET_HASH("whk0014a"), 5);
    BtlSetSpecialMove(1, aisu, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, aisu, 3, CMND_GET_HASH("whp0032"), 1);

    // himalaya
    BtlSetSpecialMove(1, himalaya, 0, CMND_GET_HASH("whd0001a"), 4);
    BtlSetSpecialMove(1, himalaya, 1, CMND_GET_HASH("whd0011a"), 4);
    BtlSetSpecialMove(1, himalaya, 2, CMND_GET_HASH("who0012a"), 5);
    BtlSetSpecialMove(1, himalaya, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, himalaya, 4, CMND_GET_HASH("whp0029"), 1);

    // wintry
    BtlSetSpecialMove(1, wintry, 0, CMND_GET_HASH("who0012a"), 5);
    BtlSetSpecialMove(1, wintry, 1, CMND_GET_HASH("whd0011a"), 4);
    BtlSetSpecialMove(1, wintry, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, wintry, 3, CMND_GET_HASH("whp0032"), 1);

    // brisk
    BtlSetSpecialMove(1, brisk, 0, CMND_GET_HASH("who0012a"), 5);
    BtlSetSpecialMove(1, brisk, 1, CMND_GET_HASH("whd0011a"), 4);
    BtlSetSpecialMove(1, brisk, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, brisk, 3, CMND_GET_HASH("whp0029"), 1);

    // grisley
    BtlSetSpecialMove(1, grisley, 0, CMND_GET_HASH("whs0010a"), 4);
    BtlSetSpecialMove(1, grisley, 1, CMND_GET_HASH("who0007a"), 4);
    BtlSetSpecialMove(1, grisley, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, grisley, 3, CMND_GET_HASH("whp0029"), 1);

};

BtlSetting <- function () {

    GiveChronoStonesGalaxyUniform(0);
    if (CMND_GET_GLOBAL_BIT_FLAG(1750)) {
		SwapUniform(0);
	}
	GiveSpecialUniformToPlayer(0);

    BtlSetAvatarLevel(1, igloo, 6);
    BtlSetAvatarLevel(1, sled, 6);
    BtlSetAvatarLevel(1, njord, 6);
    BtlSetAvatar(1, whyte, CMND_GET_HASH("ck0095"), 6);

    CMND_TRAIN_RIVAL_PLAYER(whyte, [90, 40, 40, 50, 36, 46, 110, 64], ["Catch", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(kotch, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(lacier, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(horne, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(igloo, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(sled, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(chills, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(tundra, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Kick", "Speed", "Block"]);
    CMND_TRAIN_RIVAL_PLAYER(aurora, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(njord, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(hoarfrost, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);

    CMND_TRAIN_RIVAL_PLAYER(aisu, [90, 40, 40, 50, 36, 46, 110, 64], ["Catch", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(himalaya, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(wintry, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(brisk, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(grisley, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
};

ScBtlResult <- function () {
    local isWin = 0;
    isWin = CMND_BTL_GET_RESULT();
    if (isWin) { } else { }
};

CallMatchBeginMatch <- function () {};

CallMatchKickoffFirst <- function () { };

CallMatchEndResultFirst <- function () { };

CallMatchEndHalf <- function ( teamWin, id0, id1 ) { };

CallMatchKickoffSecond <- function () {};

CallMatchEndMatch <- function ( teamWin, id0, id1 ) { };
