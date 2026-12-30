cadabra <- "para_cp0241";
randie <- "para_cp0242";
blayne <- "para_cp0243";
kazam <- "para_cp0244";
roi <- "para_cp0245";
coppfielder <- "para_cp0246";
berton <- "para_cp0247";
demain <- "para_cp0248";
houdini <- "para_cp0249";
hocus <- "para_cp0250";
pocus <- "para_cp0251";
teller <- "para_cp0252";
sorcar <- "para_cp0253";
loyal <- "para_cp0254";
blakh <- "para_cp0255";
lingsoo <- "para_cp0256";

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

	// cadabra
    BtlSetSpecialMove(1, cadabra, 0, CMND_GET_HASH("whk0007a"), 4);
    BtlSetSpecialMove(1, cadabra, 1, CMND_GET_HASH("whk0015a"), 5);
    BtlSetSpecialMove(1, cadabra, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, cadabra, 3, CMND_GET_HASH("whp0033"), 1);

    // randie
    BtlSetSpecialMove(1, randie, 0, CMND_GET_HASH("whd0015a"), 5);
    BtlSetSpecialMove(1, randie, 1, CMND_GET_HASH("whd0021a"), 5);
    BtlSetSpecialMove(1, randie, 2, CMND_GET_HASH("who0006a"), 5);
    BtlSetSpecialMove(1, randie, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, randie, 4, CMND_GET_HASH("whp0029"), 1);

    // blayne
    BtlSetSpecialMove(1, blayne, 0, CMND_GET_HASH("whd0015a"), 5);
    BtlSetSpecialMove(1, blayne, 1, CMND_GET_HASH("whd0034a"), 5);
    BtlSetSpecialMove(1, blayne, 2, CMND_GET_HASH("who0006a"), 5);
    BtlSetSpecialMove(1, blayne, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, blayne, 4, CMND_GET_HASH("whp0029"), 1);

    // kazam
    BtlSetSpecialMove(1, kazam, 0, CMND_GET_HASH("whd0015a"), 5);
    BtlSetSpecialMove(1, kazam, 1, CMND_GET_HASH("whd0001a"), 4);
    BtlSetSpecialMove(1, kazam, 2, CMND_GET_HASH("who0006a"), 5);
    BtlSetSpecialMove(1, kazam, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, kazam, 4, CMND_GET_HASH("whp0029"), 1);

    // roi
    BtlSetSpecialMove(1, roi, 0, CMND_GET_HASH("whd0015a"), 5);
    BtlSetSpecialMove(1, roi, 1, CMND_GET_HASH("whd0001a"), 4);
    BtlSetSpecialMove(1, roi, 2, CMND_GET_HASH("who0006a"), 5);
    BtlSetSpecialMove(1, roi, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, roi, 4, CMND_GET_HASH("whp0029"), 1);

    // coppfielder
    BtlSetSpecialMove(1, coppfielder, 0, CMND_GET_HASH("who0006a"), 5);
    BtlSetSpecialMove(1, coppfielder, 1, CMND_GET_HASH("who0012a"), 5);
    BtlSetSpecialMove(1, coppfielder, 2, CMND_GET_HASH("whd0025a"), 5);
    BtlSetSpecialMove(1, coppfielder, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, coppfielder, 4, CMND_GET_HASH("whp0029"), 1);

    // berton
    BtlSetSpecialMove(1, berton, 0, CMND_GET_HASH("who0006a"), 5);
    BtlSetSpecialMove(1, berton, 1, CMND_GET_HASH("who0012a"), 5);
    BtlSetSpecialMove(1, berton, 2, CMND_GET_HASH("whd0025a"), 5);
    BtlSetSpecialMove(1, berton, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, berton, 4, CMND_GET_HASH("whp0029"), 1);

    // demain
    BtlSetSpecialMove(1, demain, 0, CMND_GET_HASH("who0006a"), 5);
    BtlSetSpecialMove(1, demain, 1, CMND_GET_HASH("whd0015a"), 5);
    BtlSetSpecialMove(1, demain, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, demain, 3, CMND_GET_HASH("whp0029"), 1);

    // houdini
    BtlSetSpecialMove(1, houdini, 0, CMND_GET_HASH("whs0017a"), 5);
    BtlSetSpecialMove(1, houdini, 1, CMND_GET_HASH("who0006a"), 5);
    BtlSetSpecialMove(1, houdini, 2, CMND_GET_HASH("whd0015a"), 5);
    BtlSetSpecialMove(1, houdini, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, houdini, 4, CMND_GET_HASH("whp0029"), 1);

    // hocus
    BtlSetSpecialMove(1, hocus, 0, CMND_GET_HASH("whs0032a"), 5);
    BtlSetSpecialMove(1, hocus, 1, CMND_GET_HASH("who0006a"), 5);
    BtlSetSpecialMove(1, hocus, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, hocus, 3, CMND_GET_HASH("whp0029"), 1);

    // pocus
    BtlSetSpecialMove(1, pocus, 0, CMND_GET_HASH("whs0017a"), 5);
    BtlSetSpecialMove(1, pocus, 1, CMND_GET_HASH("who0006a"), 5);
    BtlSetSpecialMove(1, pocus, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, pocus, 3, CMND_GET_HASH("whp0029"), 1);

    // teller
    BtlSetSpecialMove(1, teller, 0, CMND_GET_HASH("whk0007a"), 4);
    BtlSetSpecialMove(1, teller, 1, CMND_GET_HASH("whk0015a"), 5);
    BtlSetSpecialMove(1, teller, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, teller, 3, CMND_GET_HASH("whp0033"), 1);

    // sorcar
    BtlSetSpecialMove(1, sorcar, 0, CMND_GET_HASH("whd0015a"), 5);
    BtlSetSpecialMove(1, sorcar, 1, CMND_GET_HASH("whd0001a"), 4);
    BtlSetSpecialMove(1, sorcar, 2, CMND_GET_HASH("who0006a"), 5);
    BtlSetSpecialMove(1, sorcar, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, sorcar, 4, CMND_GET_HASH("whp0029"), 1);

    // loyal
    BtlSetSpecialMove(1, loyal, 0, CMND_GET_HASH("who0006a"), 5);
    BtlSetSpecialMove(1, loyal, 1, CMND_GET_HASH("whd0015a"), 5);
    BtlSetSpecialMove(1, loyal, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, loyal, 3, CMND_GET_HASH("whp0033"), 1);

    // blakh
    BtlSetSpecialMove(1, blakh, 0, CMND_GET_HASH("whs0029a"), 5);
    BtlSetSpecialMove(1, blakh, 1, CMND_GET_HASH("who0006a"), 5);
    BtlSetSpecialMove(1, blakh, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, blakh, 3, CMND_GET_HASH("whp0029"), 1);

    // lingsoo
    BtlSetSpecialMove(1, lingsoo, 0, CMND_GET_HASH("whs0032a"), 5);
    BtlSetSpecialMove(1, lingsoo, 1, CMND_GET_HASH("who0006a"), 5);
    BtlSetSpecialMove(1, lingsoo, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, lingsoo, 3, CMND_GET_HASH("whp0029"), 1);

};

BtlSetting <- function () {

    GiveChronoStonesGalaxyUniform(0);
    if (CMND_GET_GLOBAL_BIT_FLAG(1750)) {
		SwapUniform(0);
	}
	GiveSpecialUniformToPlayer(0);

    BtlSetAvatarLevel(1, cadabra, 6);
    BtlSetAvatarLevel(1, houdini, 6);
    BtlSetAvatarLevel(1, pocus, 6);

    CMND_TRAIN_RIVAL_PLAYER(cadabra, [90, 40, 40, 50, 36, 46, 110, 64], ["Catch", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(randie, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(blayne, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(kazam, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(roi, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(coppfielder, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(berton, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(demain, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(houdini, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Kick"]);
    CMND_TRAIN_RIVAL_PLAYER(hocus, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(pocus, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);

    CMND_TRAIN_RIVAL_PLAYER(teller, [90, 40, 40, 50, 36, 46, 110, 64], ["Catch", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(sorcar, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(loyal, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(blakh, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(lingsoo, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
};

ScBtlResult <- function () {
    local isWin = 0;
    isWin = CMND_BTL_GET_RESULT();
    if (isWin) { } else { }
};

CallMatchBeginMatch <- function () { };

CallMatchKickoffFirst <- function () {
    CMND_BTL_SET_TIMER("timer", 450);
};

CallMatchEndResultFirst <- function () { };

CallMatchEndHalf <- function ( teamWin, id0, id1 ) { };

CallMatchKickoffSecond <- function () { };

CallMatchEndMatch <- function ( teamWin, id0, id1 ) { };

CallMatchTimer <- function ( _timer )
{
	if (_timer == CMND_GET_HASH("timer"))
	{
		CMND_BTL_SET_EVPARAM(60000003);
		suspend();

		local teamID = 0;

		local team_weights = {
			opponentTeam = 60,
			myTeam = 40,
		};

		local teamOdd = getRandomKeyWithWeights(team_weights);
		if (teamOdd == "opponentTeam")
		{
			teamID = 1;
		} else {
			teamID = 0;
		}

		local player = CMND_BTL_GET_RAND(2, 12);
		CMND_BTL_SET_BALL_HAVE(teamID, player);

		CMND_BTL_SET_TIMER("timer", 450);

		return;
	}
};
