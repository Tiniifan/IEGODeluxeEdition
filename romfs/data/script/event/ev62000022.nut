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
	riccardo = CreateEvLowMdlForNumber("riccardo", 9, 902);
	nakata = CMND_GET_CHARA_HANDLE(GET_HANDLE_TYPE_NPC, "eventNakata1");

	// Init position
	//SetCharaPosAndMotName(arion, firstPlayerLocation, "\x0097\x00a7\x0082\x00bf01");

	// Wait
	WaitLoading(arion);
	WaitLoading(nakata);
	WaitLoading(riccardo);

	SetCharaPosAndMotName(arion, [
		30, // X
		0, // Z
		2, // Y
		180
	], "\x0097\x00a7\x0082\x00bf01");

	SetCharaPosAndMotName(riccardo, [
		40, // X
		0, // Z
		-2, // Y
		225
	], "\x0097\x00a7\x0082\x00bf01");

	// Enable tenma, factory npc and remove first player
	CMND_SET_ENABLE(arion, true);
	CMND_SET_ENABLE(nakata, true);
	CMND_SET_ENABLE(riccardo, true);
	CMND_SET_ENABLE(firstPlayer, false);

	SetDrawAndPause(false);

	if (hideQuickTurn)
	{
		QuickTurn(arion, nakata, true, true);
		CMND_SET_MOTION(nakata, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b01");

		if (enableScreenAtEnd)
		{
			StartBrightFade(SCREEN_AB, 0.0, EV_FADE_SLOW);
		}

	} else {
		StartBrightFade(SCREEN_AB, 0.0, EV_FADE_SLOW);
		QuickTurn(arion, nakata, true, true);
		CMND_SET_MOTION(nakata, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b01");
	}

}

Event <- function ()
{
	SetEvent(false, false);
	CreateSpeech("nakata1");
	CreateSpeech("arion1");
	CreateSpeech("nakata2");
	CreateSpeech("arion2");
	CreateSpeech("riccardo1");
	CreateSpeech("nakata3");

	CMND_CHR_POS_VAL_TRG(nakata, [
		-6, // X
		0, // Z
		2 // Y
	], 999, 0, EV_MINI_CHARA_MOVE_SPEED_RUN);
		
	// Attendre que le personnage se déplace
	while (CMND_CHR_POS_VAL_IS_MOVING(nakata))
	{
		suspend();
	}

	CMND_SET_MOTION(nakata, "\x0097\x00a7\x0082\x00bf01");

	EvLowMdlSetLookAtChara(arion, nakata, 30);
	EvLowMdlSetLookAtChara(riccardo, nakata, 30);
	WaitFrame(30);
	CMND_SET_MOTION(arion, "\x0093{\x0082\x00e803");
	CMND_SET_MOTION(riccardo, "\x0097\x00a7\x0082\x00bf01");

	CreateSpeech("arion3");

	QuickTurn(nakata, arion, true, true);

	CreateSpeech("nakata4");

	CMND_LOAD_MOTION(nakata, "data/chr/motion/rpg/mot_uz_event01.xc");
	CMND_SET_MOTION(nakata, "\x0083X\x0083p\x0083C\x0083\x0089\x0083\x008b\x0091\x0096\x0082\x00e801");
	EvLowMdlMove(nakata, [
		-70,
		0,
		2
	], 40);
		
	// Attendre que le personnage se déplace
	while (CMND_CHR_POS_VAL_IS_MOVING(nakata))
	{
		suspend();
	}


	CMND_SET_GLOBAL_BIT_FLAG(1756, true);

	//end event
	StartBrightFade(SCREEN_AB, -1.0, EV_FADE_SLOW);
	CMND_SET_ENABLE(firstPlayer, true);
	CMND_CHR_WARP_SET(arion, true);
	SetDrawAndPause(true);
	PlayerToTenmaEnd(arion);
	SetExitRpgCamera();
	CamCtrlExit();
	ReserveMapJump("mr02i20", [
		30, // X
		0, // Z
		2, // Y
		240 // Player direction
	]);
}