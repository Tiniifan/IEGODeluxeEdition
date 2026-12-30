firstPlayer <- 0;
leader <- 0;
byron <- 0;
byronNpc <- 0;

win1_flag <- 59;
lost1_flag <- 60;
win2_flag <- 61;
lost2_flag <- 62;
win3_flag <- 63;
recruit_flag <- 64;
lost3_flag <- 65;
round2_flag <- 66;
round3_flag <- 67;

SetEvent <- function ()
{
	// Turn top screen to black
	StartBrightFade(SCREEN_A, -1.0, 30);

	// Save the first player
	firstPlayer = CMND_GET_CHARA_HANDLE(GET_HANDLE_TYPE_CTRL_PC, true);

	// Init camera
	local hCam = CMND_GET_ACT_CAMERA();
	CamCtrlInit(hCam);

	// The map characters can't move during an event, so event models replace the first player and Aphrodite
	byronNpc = CMND_GET_CHARA_HANDLE(GET_HANDLE_TYPE_NPC, "npc_aphrodite", true);
	leader = CMND_CREATE_CHARA(0, "leaderRpg", "dmy", false, false);
	byron = CMND_CREATE_CHARA(4, "byronRpg", "dmmy", 2034, 317, false, false, false, 2, 0, false, false, DEV_MEM_NAME_EVENT);

	// Wait
	WaitLoading(leader);
	WaitLoading(byron);

	SetCharaPosAndMotName(leader, [
		-105, // X
		0.4, // Z
		-231, // Y
		180
	], "\x0097\x00a7\x0082\x00bf01");
	SetCharaPosAndMotName(byron, [
		-105, // X
		0.4, // Z
		-247, // Y
		0
	], "\x0097\x00a7\x0082\x00bf01");

	// Enable the event models and hide the map ones
	CMND_SET_ENABLE(leader, true);
	CMND_SET_ENABLE(byron, true);
	CMND_SET_ENABLE(firstPlayer, false);
	CMND_SET_ENABLE(byronNpc, false);

	SetDrawAndPause(false);

	StartBrightFade(SCREEN_AB, 0.0, EV_FADE_SLOW);
}

EndEvent <- function ()
{
	StartBrightFade(SCREEN_AB, -1.0, EV_FADE_SLOW);

	// Back to the map characters
	CMND_SET_ENABLE(byronNpc, true);
	CMND_DELETE_CHARA(byron);
	CMND_SET_ENABLE(firstPlayer, true);
	CMND_CHR_WARP_SET(leader, true);
	SetDrawAndPause(true);
	PlayerToTenmaEnd(leader);
	CMND_DELETE_CHARA(leader);
	SetExitRpgCamera();
	CamCtrlExit();
}

Recruit <- function ()
{
	// Recruitment window
	StartBrightFade(SCREEN_AB, -1.0, 30.0);

	local now_draw_off_bit = CMND_GET_DRAW_OFF_BIT();
	local now_pause_bit = CMND_GET_PAUSE_BIT();
	CMND_SET_DRAW_OFF_BIT(now_draw_off_bit | OFF_RPG_MINIMAP);
	CMND_SET_PAUSE_BIT(now_pause_bit | OFF_RPG_MINIMAP);
	CMND_MAKE_CHILD_MENU_SCENE("AddMember", CMND_GET_HASH("para_cp2034"));
	suspend();

	while (CMND_IS_RUN_CHILD_SCENE()) {
		suspend();
	}

	CMND_SET_DRAW_OFF_BIT(now_draw_off_bit);
	CMND_SET_PAUSE_BIT(now_pause_bit);

	// If this flag is true, it means that the user has enabled level sharing between party
	if (CMND_GET_GLOBAL_BIT_FLAG(1749)) {
		local newPlayer = CMND_GET_PARTY_HANDLE("para_cp2034");

		if (newPlayer) {
			SetPlayerLevelSameAsParty(newPlayer);
		}
	}

	StartBrightFade(SCREEN_AB, 0.0, EV_FADE_SLOW);
}

Event <- function ()
{
	local win1 = CMND_GET_TEMP_BIT_FLAG(win1_flag);
	local lost1 = CMND_GET_TEMP_BIT_FLAG(lost1_flag);
	local win2 = CMND_GET_TEMP_BIT_FLAG(win2_flag);
	local lost2 = CMND_GET_TEMP_BIT_FLAG(lost2_flag);
	local win3 = CMND_GET_TEMP_BIT_FLAG(win3_flag);
	local recruit = CMND_GET_TEMP_BIT_FLAG(recruit_flag);
	local lost3 = CMND_GET_TEMP_BIT_FLAG(lost3_flag);
	local nextRound = 0;
	local recruited = false;

	for (local i = win1_flag; i <= round3_flag; i++)
	{
		CMND_SET_TEMP_BIT_FLAG(i, false);
	}

	SetEvent();

	local byronStandEvent = CMND_CREATE_CHARA(4, "byronStandEvent", "Talk", 2034, 317, true, false, false, 2, 0, false, false, DEV_MEM_NAME_EVENT, 0);
	WaitLoading(byronStandEvent);

	StartBrightFade(SCREEN_AB, 0.0, 60);
	CMND_RESET_TALK_CHARA();
	StartStandEvent();
	SetHiMdlPosAndMotID(byronStandEvent, EV_CHARA_POS_CENTER, [
		61,
		2,
		2
	], "cp2034");
	StandEventCharaFadeWait([byronStandEvent], 1.0);
	CMND_MESWIN_LOCK();

	if (win1)
	{
		// He doesn't hold back anymore
		CreateSpeech("win1");
		nextRound = round2_flag;

	} else if (lost1) {

		CreateSpeech("lost1");

	} else if (win2) {

		CreateSpeech("win2");
		nextRound = round3_flag;

	} else if (lost2) {

		CreateSpeech("lost2");

	} else if (win3) {

		if (recruit)
		{
			CreateSpeech("recruit_ok");
			recruited = true;
		} else {
			// Aphrodite was already in the team
			CreateSpeech("owned");
		}

	} else if (lost3) {

		CreateSpeech("lost3");
	}

	StandEventCharaFadeWait([byronStandEvent], 0.0);
	CMND_MESWIN_UNLOCK();
	EndStandEvent();
	CMND_DELETE_CHARA(byronStandEvent);

	// The next round of btl0323 is read by its InitBtl
	if (nextRound)
	{
		CMND_SET_TEMP_BIT_FLAG(nextRound, true);
		EncountEffect();
		CMND_SOCCER_BATTLE("mf51b11", "btl0323", true);
	}

	if (recruited)
	{
		Recruit();
	}

	//end event
	EndEvent();
}
