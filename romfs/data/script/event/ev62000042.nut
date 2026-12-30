firstPlayer <- 0;
leader <- 0;
byron <- 0;
byronNpc <- 0;

first_flag <- 59;
last_flag <- 67;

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

Event <- function ()
{
	local startChallenge = false;

	// A new run starts: forget the results of the previous one
	for (local i = first_flag; i <= last_flag; i++)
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

	CreateSpeech_MatchStart("intro");

	startChallenge = CMND_MESWIN_GET_SEL() == 0;

	if (startChallenge)
	{
		CreateSpeech("yes");
	} else {
		CreateSpeech("no");
	}

	StandEventCharaFadeWait([byronStandEvent], 0.0);
	CMND_MESWIN_UNLOCK();
	EndStandEvent();
	CMND_DELETE_CHARA(byronStandEvent);

	if (startChallenge)
	{
		EncountEffect();
		CMND_SOCCER_BATTLE("mf51b11", "btl0323", true);
	}

	//end event
	EndEvent();
}
