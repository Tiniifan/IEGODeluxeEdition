meet_dark_flag <- 12;
dark_path_flag <- 13;
raimon_path_flag <- 14;
win_flag <- 15;

Event <- function ()
{
	local participateQuestion;

	CreateSpeech("ev10"); // Timestone Talk	
	participateQuestion = CMND_MESWIN_GET_SEL();

	if (participateQuestion != 0)
	{
		return;	
	} else {
		// Reset Dark Emperor Flag
		CMND_SET_TEMP_BIT_FLAG(meet_dark_flag, true);
		CMND_SET_TEMP_BIT_FLAG(dark_path_flag, false);
		CMND_SET_TEMP_BIT_FLAG(raimon_path_flag, false);
		CMND_SET_TEMP_BIT_FLAG(win_flag, false);

		StartBrightFade(SCREEN_AB, -1.0, EV_FADE_SLOW);
		local off_bit = CMND_GET_DRAW_OFF_BIT();
		CMND_SET_DRAW_OFF_BIT(off_bit | OFF_RPG);
		local hImg1 = CMND_LOAD_IMAGE("\x0089\x00f1\x0091z\x0097p1", "data/img/bbg01.xi");
		WaitLoading(hImg1);
		CMND_SET_ENABLE(hImg1, true);
		StartBrightFade(SCREEN_A, 0.0, EV_FADE_SLOW);
		CreateMonologue("ev20", SCREEN_A);
		StartBrightFade(SCREEN_A, -1.0, EV_FADE_SLOW);
		CMND_DELETE_IMAGE(hImg1);
		CMND_SET_DRAW_OFF_BIT(off_bit);
		ReserveMapJump("mr24b01", [
			0,
			0,
			-30,
			0
		], true);	
	}	
}