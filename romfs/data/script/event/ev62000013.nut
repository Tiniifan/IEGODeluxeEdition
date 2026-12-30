SPrint("Event Time stone - Strange vibrations -- ev62000013");

stone_vibration_flag <- 35;
stone_stable_flag <- 38;
stone_corrupted_flag <- 39;
STONE_STABLE_GLOBAL_FLAG <- 1763;

Event <- function ()
{
	CMND_SET_TEMP_BIT_FLAG(stone_vibration_flag, false);
	StartWhiteFadeIn(SCREEN_A, 1);
	StartBrightFade(SCREEN_AB, 0.0, EV_FADE_SLOW);
	WaitFrame(30);

	// The Dark Emperors won against Raimon: it counts as a victory too
	if (CMND_GET_TEMP_BIT_FLAG(stone_corrupted_flag))
	{
		CMND_SET_TEMP_BIT_FLAG(stone_corrupted_flag, false);

		if (!CMND_GET_GLOBAL_BIT_FLAG(STONE_STABLE_GLOBAL_FLAG))
			CMND_SET_GLOBAL_BIT_FLAG(STONE_STABLE_GLOBAL_FLAG, 1);

		CreateSpeech("ev300"); // Narrator Talk
	}
	// Raimon drew against the freed Dark Emperors
	else if (CMND_GET_TEMP_BIT_FLAG(stone_stable_flag))
	{
		CMND_SET_TEMP_BIT_FLAG(stone_stable_flag, false);

		if (!CMND_GET_GLOBAL_BIT_FLAG(STONE_STABLE_GLOBAL_FLAG))
			CMND_SET_GLOBAL_BIT_FLAG(STONE_STABLE_GLOBAL_FLAG, 1);

		CreateSpeech("ev200"); // Narrator Talk
	}
	else
	{
		CreateSpeech("ev100"); // Narrator Talk
	}
};
