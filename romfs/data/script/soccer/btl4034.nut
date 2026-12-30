anlace <- "para_cp0042";
ballista <- "para_cp0056";
baton <- "para_cp0046";
berger <- "para_cp0051";
byrd <- "para_cp0054";
chetty <- "para_cp0052";
chuck <- "para_cp0044";
gunne <- "para_cp0048";
itzer <- "para_cp0049";
knife <- "para_cp0047";
moor <- "para_cp0043";
shields <- "para_cp0053";
speares <- "para_cp0041";
stern <- "para_cp0055";
stiletto <- "para_cp0045";
victor <- "para_cp0010";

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

	// speares
    BtlSetSpecialMove(1, speares, 0, CMND_GET_HASH("whk0005a"), 5);
    BtlSetSpecialMove(1, speares, 1, CMND_GET_HASH("whk0032a"), 5);
    BtlSetSpecialMove(1, speares, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, speares, 3, CMND_GET_HASH("whp0032"), 1);

    // anlace
    BtlSetSpecialMove(1, anlace, 0, CMND_GET_HASH("whd0058a"), 5);
    BtlSetSpecialMove(1, anlace, 1, CMND_GET_HASH("whd0012a"), 5);
    BtlSetSpecialMove(1, anlace, 2, CMND_GET_HASH("who0066a"), 5);
    BtlSetSpecialMove(1, anlace, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, anlace, 4, CMND_GET_HASH("whp0029"), 1);

    // moor
    BtlSetSpecialMove(1, moor, 0, CMND_GET_HASH("whd0058a"), 5);
    BtlSetSpecialMove(1, moor, 1, CMND_GET_HASH("whd0012a"), 5);
    BtlSetSpecialMove(1, moor, 2, CMND_GET_HASH("who0015a"), 5);
    BtlSetSpecialMove(1, moor, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, moor, 4, CMND_GET_HASH("whp0029"), 1);

    // chuck
    BtlSetSpecialMove(1, chuck, 0, CMND_GET_HASH("whd0016a"), 4);
    BtlSetSpecialMove(1, chuck, 1, CMND_GET_HASH("whd0001a"), 4);
    BtlSetSpecialMove(1, chuck, 2, CMND_GET_HASH("who0015a"), 5);
    BtlSetSpecialMove(1, chuck, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, chuck, 4, CMND_GET_HASH("whp0029"), 1);

    // stiletto
    BtlSetSpecialMove(1, stiletto, 0, CMND_GET_HASH("whd0050a"), 4);
    BtlSetSpecialMove(1, stiletto, 1, CMND_GET_HASH("whd0013a"), 5);
    BtlSetSpecialMove(1, stiletto, 2, CMND_GET_HASH("who0014a"), 4);
    BtlSetSpecialMove(1, stiletto, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, stiletto, 4, CMND_GET_HASH("whp0029"), 1);

    // baton
    BtlSetSpecialMove(1, baton, 0, CMND_GET_HASH("who0056a"), 5);
    BtlSetSpecialMove(1, baton, 1, CMND_GET_HASH("who0014a"), 4);
    BtlSetSpecialMove(1, baton, 2, CMND_GET_HASH("whd0058a"), 5);
    BtlSetSpecialMove(1, baton, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, baton, 4, CMND_GET_HASH("whp0029"), 1);

    // knife
    BtlSetSpecialMove(1, knife, 0, CMND_GET_HASH("who0015a"), 5);
    BtlSetSpecialMove(1, knife, 1, CMND_GET_HASH("who0056a"), 5);
    BtlSetSpecialMove(1, knife, 2, CMND_GET_HASH("whd0058a"), 5);
    BtlSetSpecialMove(1, knife, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, knife, 4, CMND_GET_HASH("whp0029"), 1);

    // gunne
    BtlSetSpecialMove(1, gunne, 0, CMND_GET_HASH("who0063a"), 5);
    BtlSetSpecialMove(1, gunne, 1, CMND_GET_HASH("who0014a"), 4);
    BtlSetSpecialMove(1, gunne, 2, CMND_GET_HASH("whd0058a"), 5);
    BtlSetSpecialMove(1, gunne, 3, CMND_GET_HASH("whs0054a"), 4);
    BtlSetSpecialMove(1, gunne, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, gunne, 5, CMND_GET_HASH("whp0029"), 1);

    // itzer
    BtlSetSpecialMove(1, itzer, 0, CMND_GET_HASH("whs0004a"), 4);
    BtlSetSpecialMove(1, itzer, 1, CMND_GET_HASH("who0010a"), 5);
    BtlSetSpecialMove(1, itzer, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, itzer, 3, CMND_GET_HASH("whp0034"), 1);

    // victor
    BtlSetSpecialMove(1, victor, 0, CMND_GET_HASH("whs0004a"), 4);
    BtlSetSpecialMove(1, victor, 1, CMND_GET_HASH("whs0071a"), 5);
    BtlSetSpecialMove(1, victor, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, victor, 3, CMND_GET_HASH("whp0029"), 1);

    // berger
    BtlSetSpecialMove(1, berger, 0, CMND_GET_HASH("whs0004a"), 4);
    BtlSetSpecialMove(1, berger, 1, CMND_GET_HASH("who0014a"), 4);
    BtlSetSpecialMove(1, berger, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, berger, 3, CMND_GET_HASH("whp0029"), 1);

    // chetty
    BtlSetSpecialMove(1, chetty, 0, CMND_GET_HASH("whk0005a"), 5);
    BtlSetSpecialMove(1, chetty, 1, CMND_GET_HASH("whk0032a"), 5);
    BtlSetSpecialMove(1, chetty, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, chetty, 3, CMND_GET_HASH("whp0029"), 1);

    // shields
    BtlSetSpecialMove(1, shields, 0, CMND_GET_HASH("whs0004a"), 4);
    BtlSetSpecialMove(1, shields, 1, CMND_GET_HASH("who0014a"), 4);
    BtlSetSpecialMove(1, shields, 2, CMND_GET_HASH("whd0067a"), 5);
    BtlSetSpecialMove(1, shields, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, shields, 3, CMND_GET_HASH("whp0034"), 1);

    // byrd
    BtlSetSpecialMove(1, byrd, 0, CMND_GET_HASH("who0056a"), 5);
    BtlSetSpecialMove(1, byrd, 1, CMND_GET_HASH("who0010a"), 5);
    BtlSetSpecialMove(1, byrd, 2, CMND_GET_HASH("whd0058a"), 5);
    BtlSetSpecialMove(1, byrd, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, byrd, 4, CMND_GET_HASH("whp0029"), 1);

    // stern
    BtlSetSpecialMove(1, stern, 0, CMND_GET_HASH("whd0016a"), 4);
    BtlSetSpecialMove(1, stern, 1, CMND_GET_HASH("whd0001a"), 4);
    BtlSetSpecialMove(1, stern, 2, CMND_GET_HASH("who0010a"), 5);
    BtlSetSpecialMove(1, stern, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, stern, 4, CMND_GET_HASH("whp0029"), 1);

    // ballista
    BtlSetSpecialMove(1, ballista, 0, CMND_GET_HASH("who0010a"), 5);
    BtlSetSpecialMove(1, ballista, 1, CMND_GET_HASH("who0056a"), 5);
    BtlSetSpecialMove(1, ballista, 2, CMND_GET_HASH("whd0058a"), 5);
    BtlSetSpecialMove(1, ballista, 3, CMND_GET_HASH("whs0012a"), 5);
    BtlSetSpecialMove(1, ballista, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, ballista, 5, CMND_GET_HASH("whp0029"), 1);

};

BtlSetting <- function () {

    GiveChronoStonesGalaxyUniform(0);
    if (CMND_GET_GLOBAL_BIT_FLAG(1750)) {
		SwapUniform(0);
	}
	GiveSpecialUniformToPlayer(0);
	GiveSpecialUniformToPlayer(1);

    BtlSetAvatarLevel(1, victor, 6);
    BtlSetAvatar(1, speares, CMND_GET_HASH("ck0096"), 6);
    BtlSetAvatar(1, berger, CMND_GET_HASH("ck0040"), 6);

    CMND_TRAIN_RIVAL_PLAYER(speares, [90, 40, 40, 50, 36, 46, 110, 64], ["Catch", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(anlace, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(chuck, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(moor, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(stiletto, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(baton, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(knife, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(gunne, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(victor, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(itzer, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(berger, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);

    CMND_TRAIN_RIVAL_PLAYER(chetty, [90, 40, 40, 50, 36, 46, 110, 64], ["Catch", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(stern, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(ballista, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(byrd, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(shields, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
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
