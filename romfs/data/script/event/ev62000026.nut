firstPlayer <- 0;
arion <- 0;
nakata <- 0;
riccardo <- 0;

SetEvent <- function (hideQuickTurn, enableScreenAtEnd)
{
	// Turn top screen to black
	StartBrightFade(SCREEN_A, -1.0, 30);

	// Save the first player's location
	firstPlayer = CMND_GET_CHARA_HANDLE(GET_HANDLE_TYPE_CTRL_PC);
	local firstPlayerLocation = [
		0,
		0,
		0,
		0
	];
	CMND_GET_POSRY(firstPlayer, firstPlayerLocation);

	// Init camera
	local hCam = CMND_GET_ACT_CAMERA();
	CamCtrlInit(hCam);

	// Create npc tenma and npc factory guy
	arion = PlayerToTenmaBgn(902);
	nakata = CMND_GET_CHARA_HANDLE(GET_HANDLE_TYPE_NPC, "eventNakata2");

	// Init position
	//SetCharaPosAndMotName(arion, firstPlayerLocation, "\x0097\x00a7\x0082\x00bf01");

	// Wait
	WaitLoading(arion);
	WaitLoading(nakata);

	SetCharaPosAndMotName(arion, [
		-6, // X
		-10, // Z
		85, // Y
		180
	], "\x0097\x00a7\x0082\x00bf01");

	// Enable tenma, factory npc and remove first player
	CMND_SET_ENABLE(arion, true);
	CMND_SET_ENABLE(nakata, true);
	CMND_SET_ENABLE(firstPlayer, false);

	SetDrawAndPause(false);

	if (hideQuickTurn)
	{
		QuickTurn(arion, nakata, true, true);
		//CMND_SET_MOTION(nakata, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b01");

		if (enableScreenAtEnd)
		{
			StartBrightFade(SCREEN_AB, 0.0, EV_FADE_SLOW);
		}

	} else {
		StartBrightFade(SCREEN_AB, 0.0, EV_FADE_SLOW);
		QuickTurn(arion, nakata, true, true);
		//CMND_SET_MOTION(nakata, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b01");
	}

}

Event <- function ()
{
	SetEvent(true, true);

	local arionStandEvent = CreateEvHiMdlForNumber("arionStandEvent", 8, 902);
	local nakataStandEvent = CreateEvHiMdlForNumber("nakataStandEvent", 2035, 117);
	local riccardoStandEvent = CreateEvHiMdlForNumber("riccardoStandEvent", 9, 902);
	WaitLoading(arionStandEvent);
	WaitLoading(nakataStandEvent);
	WaitLoading(riccardoStandEvent);

	StartBrightFade(SCREEN_AB, 0.0, 60);
	CMND_RESET_TALK_CHARA();
	StartStandEvent();
	SetHiMdlPosAndMotID(arionStandEvent, EV_CHARA_POS_DUO_LEFT, [
		11,
		2,
		2
	], "cp0008");
	SetHiMdlPosAndMotID(riccardoStandEvent, EV_CHARA_POS_DUO_LEFT2, [
		11,
		2,
		2
	], "cp0009");
	SetHiMdlPosAndMotID(nakataStandEvent, EV_CHARA_POS_RIGHT, [
		11,
		2,
		2
	], "cp2035");
	StandEventCharaFadeWait([arionStandEvent, riccardoStandEvent, nakataStandEvent], 1.0);
	CMND_MESWIN_LOCK();
	CreateSpeech("arion1");
	CreateSpeech("nakata1", true);
	CreateSpeech("riccardo1");
	CreateSpeech("nakata2", true);
	SetHiMdlPosAndMotID(riccardoStandEvent, EV_CHARA_POS_DUO_LEFT2, [
		11,
		5,
		5
	], "cp0009");
	CreateSpeech("arion2");
	SetHiMdlPosAndMotID(arionStandEvent, EV_CHARA_POS_DUO_LEFT, [
		11,
		1,
		1
	], "cp0008");
	SetHiMdlPosAndMotID(riccardoStandEvent, EV_CHARA_POS_DUO_LEFT2, [
		11,
		1,
		1
	], "cp0009");
	CreateSpeech_MatchStart("nakata3", true);

	local ret = CMND_MESWIN_GET_SEL();

	if (ret == 0)
	{
		CreateSpeech("nakata3a");
		StandEventCharaFadeWait([arionStandEvent, riccardoStandEvent, nakataStandEvent], 0.0);
		CMND_MESWIN_UNLOCK();
		EndStandEvent();
		CMND_DELETE_CHARA(arionStandEvent);
		CMND_DELETE_CHARA(riccardoStandEvent);
		CMND_DELETE_CHARA(nakataStandEvent);
		CMND_TEAM_GP_RECV_ALL();
		CMND_TEAM_TP_RECV_ALL();
		EncountEffect();
		CMND_SOCCER_BATTLE("mf02b11", "btl0321", true);

	} else {

		CreateSpeech("nakata3b");
		StandEventCharaFadeWait([arionStandEvent, riccardoStandEvent, nakataStandEvent], 0.0);
		CMND_MESWIN_UNLOCK();
		EndStandEvent();
		CMND_DELETE_CHARA(arionStandEvent);
		CMND_DELETE_CHARA(riccardoStandEvent);
		CMND_DELETE_CHARA(nakataStandEvent);

	}

	CMND_SET_GLOBAL_BIT_FLAG(1760, true);

	//end event
	StartBrightFade(SCREEN_AB, -1.0, EV_FADE_SLOW);
	CMND_SET_ENABLE(firstPlayer, true);
	CMND_CHR_WARP_SET(arion, true);
	SetDrawAndPause(true);
	PlayerToTenmaEnd(arion);
	SetExitRpgCamera();
	CamCtrlExit();

}