autumn <- "para_cp0645";
summer <- "para_cp0644";
spring <- "para_cp0643";
nakata <- "para_cp2035";
winter <- "para_cp0641";

win_1 <- 12;
win_2 <- 14;
win_3 <- 15;
lost <- 30;

// Each round has its own victory condition and timer
rounds <- [
	[1, 15], // Get the ball!
	[2, 15], // Score a goal!
	[6, 25] // Grab a three goal lead!
];

GetRound <- function ()
{
	if (CMND_GET_TEMP_BIT_FLAG(win_2))
	{
		return 2;
	}

	if (CMND_GET_TEMP_BIT_FLAG(win_1))
	{
		return 1;
	}

	return 0;
};

OPEN_CPU_BTL_FLAG <- function ( _flag )
{
	CMND_SET_GLOBAL_BIT_FLAG(_flag, 1);

	for( local i = 1650; i <= 1678; i++ )
	{

		if (!CMND_GET_GLOBAL_BIT_FLAG(i))
		{
			return;
		}
	}

	CMND_SET_GLOBAL_BIT_FLAG(1679, 1);
};
InitBtl <- function ()
{
	// Set right victory condition and timer
	local round = rounds[GetRound()];
	CMND_BTL_SET_VICTORY_CONDITION(round[0]);
	CMND_BTL_SET_MAX_TIME(round[1]);

	// autumn
    BtlSetSpecialMove(1, autumn, 0, CMND_GET_HASH("whk0028a"), 5);
    BtlSetSpecialMove(1, autumn, 1, CMND_GET_HASH("whk0055a"), 4);
    BtlSetSpecialMove(1, autumn, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, autumn, 3, CMND_GET_HASH("whp0033"), 1);

	BtlSetSpecialMove(1, summer, 0, CMND_GET_HASH("whd0020a"), 5);
    BtlSetSpecialMove(1, summer, 1, CMND_GET_HASH("who0038a"), 4);
    BtlSetSpecialMove(1, summer, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, summer, 3, CMND_GET_HASH("whp0035"), 1);

	BtlSetSpecialMove(1, spring, 0, CMND_GET_HASH("who0004a"), 5);
    BtlSetSpecialMove(1, spring, 1, CMND_GET_HASH("whd0045a"), 4);
	BtlSetSpecialMove(1, spring, 2, CMND_GET_HASH("whs0127a"), 5);
    BtlSetSpecialMove(1, spring, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, spring, 4, CMND_GET_HASH("whp0034"), 1);

	BtlSetSpecialMove(1, nakata, 0, CMND_GET_HASH("whs0142"), 4);
    BtlSetSpecialMove(1, nakata, 1, CMND_GET_HASH("whs0141"), 5);
	BtlSetSpecialMove(1, nakata, 2, CMND_GET_HASH("who0019a"), 5);
	BtlSetSpecialMove(1, nakata, 3, CMND_GET_HASH("whd0040a"), 4);
    BtlSetSpecialMove(1, nakata, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, nakata, 5, CMND_GET_HASH("whp0035"), 1);

	BtlSetSpecialMove(1, winter, 0, CMND_GET_HASH("whs0138a"), 4);
    BtlSetSpecialMove(1, winter, 1, CMND_GET_HASH("who0071a"), 5);
    BtlSetSpecialMove(1, winter, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, winter, 3, CMND_GET_HASH("whp0033"), 1);
};
BtlSetting <- function ()
{

	// Remove fighting spirit for user team
    CMND_SET_GLOBAL_BIT_FLAG(1402, 1);

	GiveChronoStonesGalaxyUniform(0);
    if (CMND_GET_GLOBAL_BIT_FLAG(1750)) {
		SwapUniform(0);
	}
	GiveSpecialUniformToPlayer(0);

	/*for( local i = 0; i < 5; i++ )
	{
		CMND_BTL_SET_FORCE_TOUGH_ONLY_TP(true, i, 1, true);
	}*/

	// TP infiny for autumn
	CMND_BTL_SET_FORCE_TOUGH_ONLY_TP(true, 0, 1, true);

	CMND_TRAIN_RIVAL_PLAYER(autumn, [80, 0, 0, 0, 0, 0, 100, 0], ["Catch", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(summer, [80, 0, 0, 0, 0, 0, 100, 0], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(spring, [80, 0, 0, 0, 0, 0, 100, 0], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(nakata, [80, 0, 0, 0, 0, 0, 100, 0], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(winter, [80, 0, 0, 0, 0, 0, 100, 0], ["Kick", "Dribble", "Speed", "Luck"]);

};
ScBtlResult <- function ()
{
	local isWin = 0;
	isWin = CMND_BTL_GET_RESULT();

	if (isWin)
	{
		if (CMND_GET_TEMP_BIT_FLAG(win_2) && !CMND_GET_TEMP_BIT_FLAG(win_3)) {
			CMND_SET_TEMP_BIT_FLAG(win_3, true);
		} else if (CMND_GET_TEMP_BIT_FLAG(win_1) && !CMND_GET_TEMP_BIT_FLAG(win_2)) {
			CMND_SET_TEMP_BIT_FLAG(win_2, true);
		} else {
			CMND_SET_TEMP_BIT_FLAG(win_1, true);
		}
	}
	else
	{
		CMND_SET_TEMP_BIT_FLAG(lost, true);
	}

};
CallMatchBeginMatch <- function ()
{
};
CallMatchKickoffFirst <- function ()
{
};
CallMatchEndResultFirst <- function ()
{
};
CallMatchEndHalf <- function ( teamWin, id0, id1 )
{
};
CallMatchKickoffSecond <- function ()
{
};
CallMatchEndMatch <- function ( teamWin, id0, id1 )
{
	CMND_SET_GLOBAL_BIT_FLAG(1402, 0);
};

