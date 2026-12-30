shawn <- "para_cp2032";
xavier <- "para_cp2033";

win_flag <- 56;
recruit_flag <- 57;
recruit_xavier_flag <- 58;

InitBtl <- function ()
{
};
BtlSetting <- function ()
{
	GiveChronoStonesGalaxyUniform(0);
	if (CMND_GET_GLOBAL_BIT_FLAG(1750)) {
		SwapUniform(0);
	}
	GiveSpecialUniformToPlayer(0);

	CMND_TRAIN_RIVAL_PLAYER("para_cp1139", [32, 0, 0, 0, 0, 0, 30, 0], ["Catch", "Dribble", "Speed", "Luck"]);
	CMND_TRAIN_RIVAL_PLAYER("para_cp0618", [32, 0, 0, 0, 0, 0, 30, 0], ["Block", "Catch", "Dribble", "Speed"]);
	CMND_TRAIN_RIVAL_PLAYER("para_cp0577", [32, 0, 0, 0, 0, 0, 30, 0], ["Kick", "Dribble", "Speed", "Luck"]);
	CMND_TRAIN_RIVAL_PLAYER(xavier, [32, 0, 0, 0, 0, 0, 30, 0], ["Kick", "Dribble", "Speed", "Luck"]);
	CMND_TRAIN_RIVAL_PLAYER(shawn, [32, 0, 0, 0, 0, 0, 30, 0], ["Kick", "Dribble", "Speed", "Luck"]);
};
ScBtlResult <- function ()
{
	local isWin = 0;
	isWin = CMND_BTL_GET_RESULT();

	if (isWin)
	{
		CMND_SET_TEMP_BIT_FLAG(win_flag, true);

		local hasShawn = CMND_GET_PARTY_HANDLE(shawn);
		local hasXavier = CMND_GET_PARTY_HANDLE(xavier);

		// 80% chance that a pirate the team doesn't have yet joins
		if ((!hasShawn || !hasXavier) && CMND_BTL_GET_RAND(0, 100) < 80)
		{
			local xavierJoins = !hasXavier;

			if (!hasShawn && !hasXavier)
			{
				xavierJoins = CMND_BTL_GET_RAND(0, 2) == 1;
			}

			CMND_SET_TEMP_BIT_FLAG(recruit_flag, true);
			CMND_SET_TEMP_BIT_FLAG(recruit_xavier_flag, xavierJoins);
		}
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
