SPrint("Event Dark Emperors vs Raimon - Defeat or draw -- ev62000011");

meet_dark_flag <- 12;
dark_path_flag <- 13;
raimon_path_flag <- 14;
win_flag <- 15;
halftime_flag <- 30;
second_half_flag <- 31;
mark_keeper_flag <- 34;
stone_vibration_flag <- 35;
freed_flag <- 36;
freed_draw_flag <- 37;
resume_minute_flag <- 40; // 14 bits: 40 to 53 (minute, Raimon score, Dark score)

// Global flags: 1402 = no fighting spirit, 1413 = no special tactics
SPIRIT_LOCK_FLAG <- 1402;
TACTICS_LOCK_FLAG <- 1413;

RAIMON_UNIFORM <- 219;

PlayBGM <- function ( _bgm )
{
	local hOldSnd = CMND_SND_GET_BGM_SNDID();
	CMND_SND_CLOSE(hOldSnd, 30);

	while (CMND_SND_IS_PLAYING(hOldSnd))
	{
		suspend();
	}

	local hNewSnd = CMND_SND_OPEN_BGM(_bgm);

	while (CMND_SND_IS_LOADING(hNewSnd))
	{
		suspend();
	}

	CMND_SND_PLAY(hNewSnd);
};

Event <- function ()
{
	StartBrightFade(SCREEN_AB, -1.0, 0);
	CMND_RESET_TALK_CHARA();

	local firstPlayer = CMND_GET_CHARA_HANDLE(GET_HANDLE_TYPE_CTRL_PC);
	CMND_SET_ENABLE(firstPlayer, false);

	local off_bit = CMND_GET_DRAW_OFF_BIT();
	CMND_SET_DRAW_OFF_BIT(off_bit | OFF_RPG);
	local blackBg = CMND_LOAD_IMAGE("blackBg", "data/img/bbg01.xi");
	WaitLoading(blackBg);
	CMND_SET_ENABLE(blackBg, true);

	// Godric Wyles speaks without portrait
	PlayBGM("M_100");
	StartBrightFade(SCREEN_AB, 0.0, EV_FADE_SLOW);
	CreateSpeech("ev100"); // Godric Wyles Talk
	StartBrightFade(SCREEN_AB, -1.0, EV_FADE_SLOW);

	CMND_SET_ENABLE(blackBg, false);
	CMND_DELETE_IMAGE(blackBg);
	CMND_SET_DRAW_OFF_BIT(off_bit);

	foreach (flag in [meet_dark_flag, dark_path_flag, raimon_path_flag, win_flag, halftime_flag, second_half_flag, mark_keeper_flag, freed_flag, freed_draw_flag])
		CMND_SET_TEMP_BIT_FLAG(flag, false);

	for (local i = 0; i < 14; i++)
		CMND_SET_TEMP_BIT_FLAG(resume_minute_flag + i, false);

	CMND_SET_GLOBAL_BIT_FLAG(SPIRIT_LOCK_FLAG, 0);
	CMND_SET_GLOBAL_BIT_FLAG(TACTICS_LOCK_FLAG, 0);
	CMND_SET_TEMP_BIT_FLAG(stone_vibration_flag, true);

	// Back in front of the time stone
	ReserveMapJump("mr01b01", [
		0,
		0,
		40,
		180
	]);
};
