scal <- "para_cp0061";
la <- "para_cp0062";
tottle <- "para_cp0063";
medes <- "para_cp0064";
eiss <- "para_cp0065";
stein <- "para_cp0066";
ison <- "para_cp0067";
angelio <- "para_cp0068";
sart <- "para_cp0069";
inchy <- "para_cp0070";
lyn <- "para_cp0071";
nikos <- "para_cp0072";
leo <- "para_cp0073";
cartes <- "para_cp0074";
fuschius <- "para_cp0075";
wynne <- "para_cp0076";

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

	// scal
    BtlSetSpecialMove(1, scal, 0, CMND_GET_HASH("whk0008a"), 5);
    BtlSetSpecialMove(1, scal, 1, CMND_GET_HASH("whk0026a"), 5);
    BtlSetSpecialMove(1, scal, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, scal, 3, CMND_GET_HASH("whp0032"), 1);

    // la
    BtlSetSpecialMove(1, la, 0, CMND_GET_HASH("whd0007a"), 4);
    BtlSetSpecialMove(1, la, 1, CMND_GET_HASH("whd0003a"), 5);
    BtlSetSpecialMove(1, la, 2, CMND_GET_HASH("who0008a"), 4);
    BtlSetSpecialMove(1, la, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, la, 4, CMND_GET_HASH("whp0029"), 1);

    // tottle
    BtlSetSpecialMove(1, tottle, 0, CMND_GET_HASH("whd0001a"), 4);
    BtlSetSpecialMove(1, tottle, 1, CMND_GET_HASH("whd0007a"), 4);
    BtlSetSpecialMove(1, tottle, 2, CMND_GET_HASH("who0008a"), 4);
    BtlSetSpecialMove(1, tottle, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, tottle, 4, CMND_GET_HASH("whp0029"), 1);

    // medes
    BtlSetSpecialMove(1, medes, 0, CMND_GET_HASH("whd0007a"), 4);
    BtlSetSpecialMove(1, medes, 1, CMND_GET_HASH("whd0003a"), 5);
    BtlSetSpecialMove(1, medes, 2, CMND_GET_HASH("who0008a"), 4);
    BtlSetSpecialMove(1, medes, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, medes, 4, CMND_GET_HASH("whp0029"), 1);

    // eiss
    BtlSetSpecialMove(1, eiss, 0, CMND_GET_HASH("whd0051a"), 5);
    BtlSetSpecialMove(1, eiss, 1, CMND_GET_HASH("whd0003a"), 5);
    BtlSetSpecialMove(1, eiss, 2, CMND_GET_HASH("who0008a"), 4);
    BtlSetSpecialMove(1, eiss, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, eiss, 4, CMND_GET_HASH("whp0029"), 1);

    // stein
    BtlSetSpecialMove(1, stein, 0, CMND_GET_HASH("who0008a"), 4);
    BtlSetSpecialMove(1, stein, 1, CMND_GET_HASH("whd0007a"), 4);
    BtlSetSpecialMove(1, stein, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, stein, 3, CMND_GET_HASH("whp0023"), 1);

    // ison
    BtlSetSpecialMove(1, ison, 0, CMND_GET_HASH("who0029a"), 5);
    BtlSetSpecialMove(1, ison, 1, CMND_GET_HASH("whd0043a"), 5);
    BtlSetSpecialMove(1, ison, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, ison, 3, CMND_GET_HASH("whp0032"), 1);

    // angelio
    BtlSetSpecialMove(1, angelio, 0, CMND_GET_HASH("who0022a"), 5);
    BtlSetSpecialMove(1, angelio, 1, CMND_GET_HASH("whd0007a"), 4);
    BtlSetSpecialMove(1, angelio, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, angelio, 3, CMND_GET_HASH("whp0033"), 1);

    // sart
    BtlSetSpecialMove(1, sart, 0, CMND_GET_HASH("whs0014a"), 5);
    BtlSetSpecialMove(1, sart, 1, CMND_GET_HASH("who0068a"), 5);
    BtlSetSpecialMove(1, sart, 2, CMND_GET_HASH("whd0007a"), 4);
    BtlSetSpecialMove(1, sart, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, sart, 4, CMND_GET_HASH("whp0029"), 1);

    // inchy
    BtlSetSpecialMove(1, inchy, 0, CMND_GET_HASH("whs0014a"), 5);
    BtlSetSpecialMove(1, inchy, 1, CMND_GET_HASH("whs0061a"), 5);
    BtlSetSpecialMove(1, inchy, 2, CMND_GET_HASH("who0008a"), 4);
    BtlSetSpecialMove(1, inchy, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, inchy, 4, CMND_GET_HASH("whp0029"), 1);

    // lyn
    BtlSetSpecialMove(1, lyn, 0, CMND_GET_HASH("whs0014a"), 5);
    BtlSetSpecialMove(1, lyn, 1, CMND_GET_HASH("whs0112a"), 5);
    BtlSetSpecialMove(1, lyn, 2, CMND_GET_HASH("who0008a"), 4);
    BtlSetSpecialMove(1, lyn, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, lyn, 4, CMND_GET_HASH("whp0029"), 1);

	// nikos
    BtlSetSpecialMove(1, nikos, 0, CMND_GET_HASH("whk0008a"), 5);
    BtlSetSpecialMove(1, nikos, 1, CMND_GET_HASH("whk0026a"), 5);
    BtlSetSpecialMove(1, nikos, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, nikos, 3, CMND_GET_HASH("whp0032"), 1);

    // leo
    BtlSetSpecialMove(1, leo, 0, CMND_GET_HASH("whd0007a"), 4);
    BtlSetSpecialMove(1, leo, 1, CMND_GET_HASH("whd0003a"), 5);
    BtlSetSpecialMove(1, leo, 2, CMND_GET_HASH("who0008a"), 4);
    BtlSetSpecialMove(1, leo, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, leo, 4, CMND_GET_HASH("whp0029"), 1);

    // cartes
    BtlSetSpecialMove(1, cartes, 0, CMND_GET_HASH("who0008a"), 4);
    BtlSetSpecialMove(1, cartes, 1, CMND_GET_HASH("whd0007a"), 4);
    BtlSetSpecialMove(1, cartes, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, cartes, 3, CMND_GET_HASH("whp0033"), 1);

    // fuschius
    BtlSetSpecialMove(1, fuschius, 0, CMND_GET_HASH("who0008a"), 4);
    BtlSetSpecialMove(1, fuschius, 1, CMND_GET_HASH("whd0007a"), 4);
    BtlSetSpecialMove(1, fuschius, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, fuschius, 3, CMND_GET_HASH("whp0033"), 1);

    // wynne
    BtlSetSpecialMove(1, wynne, 0, CMND_GET_HASH("whs0014a"), 5);
    BtlSetSpecialMove(1, wynne, 1, CMND_GET_HASH("whs0061a"), 5);
    BtlSetSpecialMove(1, wynne, 2, CMND_GET_HASH("who0008a"), 4);
    BtlSetSpecialMove(1, wynne, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, wynne, 4, CMND_GET_HASH("whp0029"), 1);

};

BtlSetting <- function () {

    GiveChronoStonesGalaxyUniform(0);
    if (CMND_GET_GLOBAL_BIT_FLAG(1750)) {
		SwapUniform(0);
	}
	GiveSpecialUniformToPlayer(0);

    BtlSetAvatar(1, scal, CMND_GET_HASH("ck0085"), 6);
    BtlSetAvatar(1, inchy, CMND_GET_HASH("ck0053"), 6);
    BtlSetAvatar(1, eiss, CMND_GET_HASH("ck0042"), 6);

    CMND_TRAIN_RIVAL_PLAYER(scal, [90, 40, 40, 50, 36, 46, 110, 64], ["Catch", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(la, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(medes, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(tottle, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(eiss, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(stein, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(ison, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(angelio, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(sart, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Kick", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(inchy, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(lyn, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);

    CMND_TRAIN_RIVAL_PLAYER(nikos, [90, 40, 40, 50, 36, 46, 110, 64], ["Catch", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(leo, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(fuschius, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(cartes, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(wynne, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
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
