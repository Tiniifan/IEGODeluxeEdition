doosley	<- "para_cp0421"
muller <- "para_cp0422"
roof <- "para_cp0423"
tucker <- "para_cp0424"
headwood <- "para_cp0425"
shea <- "para_cp0426"
higgins <- "para_cp0427"
cool <- "para_cp0428"
hall <- "para_cp0429"
riverside <- "para_cp0430"
buble <- "para_cp0431"
alhare <- "para_cp0432"
fishley <- "para_cp0433"
maind <- "para_cp0434"
rabbit <- "para_cp0435"
trapper <- "para_cp0436"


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

	// doosley
    BtlSetSpecialMove(1, doosley, 0, CMND_GET_HASH("whk0003a"), 4);
    BtlSetSpecialMove(1, doosley, 1, CMND_GET_HASH("whk0012a"), 4);
    BtlSetSpecialMove(1, doosley, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, doosley, 3, CMND_GET_HASH("whp0029"), 1);

    // muller
    BtlSetSpecialMove(1, muller, 0, CMND_GET_HASH("whd0016a"), 4);
    BtlSetSpecialMove(1, muller, 1, CMND_GET_HASH("whd0001a"), 4);
    BtlSetSpecialMove(1, muller, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, muller, 3, CMND_GET_HASH("whp0029"), 1);

    // roof
    BtlSetSpecialMove(1, roof, 0, CMND_GET_HASH("whd0003a"), 5);
    BtlSetSpecialMove(1, roof, 1, CMND_GET_HASH("whd0012a"), 5);
    BtlSetSpecialMove(1, roof, 2, CMND_GET_HASH("who0003a"), 4);
    BtlSetSpecialMove(1, roof, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, roof, 4, CMND_GET_HASH("whp0029"), 1);

    // tucker he's MF despite being a DF in the game
    BtlSetSpecialMove(1, tucker, 0, CMND_GET_HASH("whd0004a"), 4);
    BtlSetSpecialMove(1, tucker, 1, CMND_GET_HASH("who0005a"), 4);
    BtlSetSpecialMove(1, tucker, 2, CMND_GET_HASH("who0048a"), 5);
    BtlSetSpecialMove(1, tucker, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, tucker, 4, CMND_GET_HASH("whp0034"), 1);

    // headwood he's MF despite being a DF in the game
    BtlSetSpecialMove(1, headwood, 0, CMND_GET_HASH("who0002a"), 4);
    BtlSetSpecialMove(1, headwood, 1, CMND_GET_HASH("whd0008a"), 5);
    BtlSetSpecialMove(1, headwood, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, headwood, 3, CMND_GET_HASH("whp0029"), 1);

    // shea
    BtlSetSpecialMove(1, shea, 0, CMND_GET_HASH("who0004a"), 5);
    BtlSetSpecialMove(1, shea, 1, CMND_GET_HASH("whd0004a"), 4);
    BtlSetSpecialMove(1, shea, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, shea, 3, CMND_GET_HASH("whp0029"), 1);

    // higgins he's DF despite being a MF in the game
    BtlSetSpecialMove(1, higgins, 0, CMND_GET_HASH("whd0003a"), 5);
    BtlSetSpecialMove(1, higgins, 1, CMND_GET_HASH("whd0012a"), 5);
    BtlSetSpecialMove(1, higgins, 2, CMND_GET_HASH("who0048a"), 5);
    BtlSetSpecialMove(1, higgins, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, higgins, 4, CMND_GET_HASH("whp0029"), 1);

    // cool he's DF despite being a FW in the game
    BtlSetSpecialMove(1, cool, 0, CMND_GET_HASH("whd0004a"), 4);
    BtlSetSpecialMove(1, cool, 1, CMND_GET_HASH("who0005a"), 4);
    BtlSetSpecialMove(1, cool, 2, CMND_GET_HASH("who0048a"), 5);
    BtlSetSpecialMove(1, cool, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, cool, 4, CMND_GET_HASH("whp0029"), 1);

    // hall
    BtlSetSpecialMove(1, hall, 0, CMND_GET_HASH("who0024a"), 5);
    BtlSetSpecialMove(1, hall, 1, CMND_GET_HASH("whd0012a"), 5);
    BtlSetSpecialMove(1, hall, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, hall, 3, CMND_GET_HASH("whp0029"), 1);

    // riverside he's FW despite being MF
    BtlSetSpecialMove(1, riverside, 0, CMND_GET_HASH("whs0019a"), 5);
    BtlSetSpecialMove(1, riverside, 1, CMND_GET_HASH("who0068a"), 5);
    BtlSetSpecialMove(1, riverside, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, riverside, 3, CMND_GET_HASH("whp0029"), 1);

    // buble
    BtlSetSpecialMove(1, buble, 0, CMND_GET_HASH("whs0016a"), 5);
    BtlSetSpecialMove(1, buble, 1, CMND_GET_HASH("who0048a"), 5);
    BtlSetSpecialMove(1, buble, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, buble, 3, CMND_GET_HASH("whp0029"), 1);

    // alhare
    BtlSetSpecialMove(1, alhare, 0, CMND_GET_HASH("whk0003a"), 4);
    BtlSetSpecialMove(1, alhare, 1, CMND_GET_HASH("whk0012a"), 4);
    BtlSetSpecialMove(1, alhare, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, alhare, 3, CMND_GET_HASH("whp0034"), 1);

    // fishley
    BtlSetSpecialMove(1, fishley, 0, CMND_GET_HASH("whd0003a"), 5);
    BtlSetSpecialMove(1, fishley, 1, CMND_GET_HASH("whd0012a"), 5);
    BtlSetSpecialMove(1, fishley, 2, CMND_GET_HASH("who0003a"), 4);
    BtlSetSpecialMove(1, fishley, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, fishley, 4, CMND_GET_HASH("whp0029"), 1);

    // maind
    BtlSetSpecialMove(1, maind, 0, CMND_GET_HASH("who0024a"), 5);
    BtlSetSpecialMove(1, maind, 1, CMND_GET_HASH("whd0012a"), 5);
    BtlSetSpecialMove(1, maind, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, maind, 3, CMND_GET_HASH("whp0029"), 1);

    // rabbit
    BtlSetSpecialMove(1, rabbit, 0, CMND_GET_HASH("whs0072a"), 4);
    BtlSetSpecialMove(1, rabbit, 1, CMND_GET_HASH("who0018a"), 4);
    BtlSetSpecialMove(1, rabbit, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, rabbit, 3, CMND_GET_HASH("whp0029"), 1);

    // trapper
    BtlSetSpecialMove(1, trapper, 0, CMND_GET_HASH("whd0004a"), 4);
    BtlSetSpecialMove(1, trapper, 1, CMND_GET_HASH("who0005a"), 4);
    BtlSetSpecialMove(1, trapper, 2, CMND_GET_HASH("who0048a"), 5);
    BtlSetSpecialMove(1, trapper, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, trapper, 4, CMND_GET_HASH("whp0034"), 1);

};

BtlSetting <- function () {

    GiveChronoStonesGalaxyUniform(0);
    if (CMND_GET_GLOBAL_BIT_FLAG(1750)) {
		SwapUniform(0);
	}
	GiveSpecialUniformToPlayer(0);

    BtlSetAvatar(1, doosley, CMND_GET_HASH("ck0050"), 6);
    BtlSetAvatar(1, higgins, CMND_GET_HASH("ck0070"), 6);
    BtlSetAvatar(1, buble, CMND_GET_HASH("ck0061"), 6);

    CMND_TRAIN_RIVAL_PLAYER(doosley, [90, 40, 40, 50, 36, 46, 110, 64], ["Catch", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(roof, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(tucker, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(higgins, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(cool, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Kick", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(tucker, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(headwood, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(shea, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(hall, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(riverside, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(buble, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);

    CMND_TRAIN_RIVAL_PLAYER(alhare, [90, 40, 40, 50, 36, 46, 110, 64], ["Catch", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(trapper, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(fishley, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(maind, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(rabbit, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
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

CallMatchEndMatch <- function ( teamWin, id0, id1 ) { };
