shuse <- "para_cp1917";
mony <- "para_cp1918";
elu <- "para_cp1889";
dotmar <- "para_cp1916";
aphrodite <- "para_cp2034";

// Temp flags shared with mr51b11 and the events 62000042/43
win1_flag <- 59;
lost1_flag <- 60;
win2_flag <- 61;
lost2_flag <- 62;
win3_flag <- 63;
recruit_flag <- 64;
lost3_flag <- 65;
round2_flag <- 66;
round3_flag <- 67;

// Rounds: [victory condition, minutes, opponent formation]
rounds <- [
	[2, 15, "ifb0111"],
	[5, 20, "ifb0106"],
	[6, 25, "ifb0102"]
];

GetRound <- function ()
{
	if (CMND_GET_TEMP_BIT_FLAG(round3_flag))
	{
		return 2;
	}

	if (CMND_GET_TEMP_BIT_FLAG(round2_flag))
	{
		return 1;
	}

	return 0;
};
InitBtl <- function ()
{
	local round = rounds[GetRound()];

	CMND_BTL_SET_VICTORY_CONDITION(round[0]);
	CMND_BTL_SET_MAX_TIME(round[1]);
	CMND_BTL_SET_FORMATIONID(1, round[2]);
};
BtlSetting <- function ()
{
	GiveChronoStonesGalaxyUniform(0);
	if (CMND_GET_GLOBAL_BIT_FLAG(1750)) {
		SwapUniform(0);
	}
	GiveSpecialUniformToPlayer(0);

	CMND_TRAIN_RIVAL_PLAYER(shuse, [4, 0, 0, 0, 0, 0, 4, 0], ["Catch", "Dribble", "Speed", "Luck"]);
	CMND_TRAIN_RIVAL_PLAYER(mony, [4, 0, 0, 0, 0, 0, 4, 0], ["Block", "Catch", "Dribble", "Speed"]);
	CMND_TRAIN_RIVAL_PLAYER(elu, [4, 0, 0, 0, 0, 0, 4, 0], ["Dribble", "Block", "Speed", "Catch"]);
	CMND_TRAIN_RIVAL_PLAYER(dotmar, [4, 0, 0, 0, 0, 0, 4, 0], ["Kick", "Dribble", "Speed", "Luck"]);
	CMND_TRAIN_RIVAL_PLAYER(aphrodite, [4, 0, 0, 0, 0, 0, 4, 0], ["Kick", "Dribble", "Speed", "Luck"]);
};
ScBtlResult <- function ()
{
	local isWin = 0;
	isWin = CMND_BTL_GET_RESULT();

	local round = GetRound();

	if (round == 0)
	{
		CMND_SET_TEMP_BIT_FLAG(isWin ? win1_flag : lost1_flag, true);
	} else if (round == 1) {
		CMND_SET_TEMP_BIT_FLAG(isWin ? win2_flag : lost2_flag, true);
	} else if (isWin) {
		CMND_SET_TEMP_BIT_FLAG(win3_flag, true);

		// Aphrodite always joins the team after the third win
		if (!CMND_GET_PARTY_HANDLE(aphrodite))
		{
			CMND_SET_TEMP_BIT_FLAG(recruit_flag, true);
		}
	} else {
		CMND_SET_TEMP_BIT_FLAG(lost3_flag, true);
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
};
