tabano <- "para_cp0021"
gato <- "para_cp0022"
coronado <- "para_cp0023"
briain <- "para_cp0024"
starsky <- "para_cp0025"
shun <- "para_cp0026"
woodchuck <- "para_cp0027"
mahican <- "para_cp0028"
hugues <- "para_cp0029"
meister <- "para_cp0030"
friedrich <- "para_cp0031"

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

	// tabano
    BtlSetSpecialMove(1, tabano, 0, CMND_GET_HASH("whk0005a"), 5);
    BtlSetSpecialMove(1, tabano, 1, CMND_GET_HASH("whk0003a"), 4);
    BtlSetSpecialMove(1, tabano, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, tabano, 3, CMND_GET_HASH("whp0029"), 1);

    // gato
    BtlSetSpecialMove(1, gato, 0, CMND_GET_HASH("whd0003a"), 5);
    BtlSetSpecialMove(1, gato, 1, CMND_GET_HASH("whd0050a"), 5);
    BtlSetSpecialMove(1, gato, 2, CMND_GET_HASH("who0030a"), 5);
    BtlSetSpecialMove(1, gato, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, gato, 4, CMND_GET_HASH("whp0029"), 1);

    // coronado
    BtlSetSpecialMove(1, coronado, 0, CMND_GET_HASH("whd0004a"), 4);
    BtlSetSpecialMove(1, coronado, 1, CMND_GET_HASH("whd0038a"), 4);
    BtlSetSpecialMove(1, coronado, 2, CMND_GET_HASH("who0004a"), 5);
    BtlSetSpecialMove(1, coronado, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, coronado, 4, CMND_GET_HASH("whp0029"), 1);

    // briain
    BtlSetSpecialMove(1, briain, 0, CMND_GET_HASH("whd0002a"), 5);
    BtlSetSpecialMove(1, briain, 1, CMND_GET_HASH("whd0056a"), 5);
    BtlSetSpecialMove(1, briain, 2, CMND_GET_HASH("who0018a"), 4);
    BtlSetSpecialMove(1, briain, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, briain, 4, CMND_GET_HASH("whp0029"), 1);

    // starsky
    BtlSetSpecialMove(1, starsky, 0, CMND_GET_HASH("whs0046a"), 5);
    BtlSetSpecialMove(1, starsky, 1, CMND_GET_HASH("who0005a"), 4);
    BtlSetSpecialMove(1, starsky, 2, CMND_GET_HASH("whd0025a"), 5);
    BtlSetSpecialMove(1, starsky, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, starsky, 4, CMND_GET_HASH("whp0029"), 1);

    // shun
    BtlSetSpecialMove(1, shun, 0, CMND_GET_HASH("who0056a"), 5);
    BtlSetSpecialMove(1, shun, 1, CMND_GET_HASH("whd0007a"), 4);
    BtlSetSpecialMove(1, shun, 2, CMND_GET_HASH("whs0005a"), 5);
    BtlSetSpecialMove(1, shun, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, shun, 4, CMND_GET_HASH("whp0029"), 1);

    // woodchuck
    BtlSetSpecialMove(1, woodchuck, 0, CMND_GET_HASH("who0024a"), 5);
    BtlSetSpecialMove(1, woodchuck, 1, CMND_GET_HASH("who0031a"), 5);
    BtlSetSpecialMove(1, woodchuck, 2, CMND_GET_HASH("whd0053a"), 4);
    BtlSetSpecialMove(1, woodchuck, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, woodchuck, 4, CMND_GET_HASH("whp0029"), 1);

    // mahican
    BtlSetSpecialMove(1, mahican, 0, CMND_GET_HASH("whs0007a"), 5);
    BtlSetSpecialMove(1, mahican, 1, CMND_GET_HASH("who0013a"), 4);
    BtlSetSpecialMove(1, mahican, 2, CMND_GET_HASH("who0005a"), 4);
    BtlSetSpecialMove(1, mahican, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, mahican, 4, CMND_GET_HASH("whp0029"), 1);

    // hugues
    BtlSetSpecialMove(1, hugues, 0, CMND_GET_HASH("who0001a"), 4);
    BtlSetSpecialMove(1, hugues, 1, CMND_GET_HASH("who0016a"), 5);
    BtlSetSpecialMove(1, hugues, 2, CMND_GET_HASH("whd0009a"), 5);
    BtlSetSpecialMove(1, hugues, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, hugues, 4, CMND_GET_HASH("whp0029"), 1);

    // meister
    BtlSetSpecialMove(1, meister, 0, CMND_GET_HASH("whs0060a"), 5);
    BtlSetSpecialMove(1, meister, 1, CMND_GET_HASH("whs0010a"), 4);
    BtlSetSpecialMove(1, meister, 2, CMND_GET_HASH("who0021a"), 4);
    BtlSetSpecialMove(1, meister, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, meister, 4, CMND_GET_HASH("whp0035"), 1);

    // friedrich
    BtlSetSpecialMove(1, friedrich, 0, CMND_GET_HASH("whs0009a"), 5);
    BtlSetSpecialMove(1, friedrich, 1, CMND_GET_HASH("who0016a"), 5);
    BtlSetSpecialMove(1, friedrich, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, friedrich, 3, CMND_GET_HASH("whp0029"), 1);

};

BtlSetting <- function () {

    GiveChronoStonesGalaxyUniform(0);
    if (CMND_GET_GLOBAL_BIT_FLAG(1750)) {
		SwapUniform(0);
	}
	GiveSpecialUniformToPlayer(0);

    BtlSetAvatar(1, tabano, CMND_GET_HASH("ck0094"), 6);
    BtlSetAvatar(1, shun, CMND_GET_HASH("ck0034"), 6);
    BtlSetAvatar(1, hugues, CMND_GET_HASH("ck0018"), 6);
    BtlSetAvatar(1, friedrich, CMND_GET_HASH("ck0061"), 6);

    CMND_TRAIN_RIVAL_PLAYER(tabano, [90, 40, 40, 50, 36, 46, 110, 64], ["Catch", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(gato, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(coronado, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(briain, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(starsky, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(shun, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(woodchuck, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(mahican, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(hugues, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(meister, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(friedrich, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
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
