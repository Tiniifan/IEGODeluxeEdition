firstPlayer <- 0;
arion <- 0;
kid2 <- 0;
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
	kid2 = CMND_GET_CHARA_HANDLE(GET_HANDLE_TYPE_NPC, "nakataEventKid2");

	// Init position
	//SetCharaPosAndMotName(arion, firstPlayerLocation, "\x0097\x00a7\x0082\x00bf01");

	// Wait
	WaitLoading(arion);
	WaitLoading(kid2);
	WaitLoading(riccardo);

	SetCharaPosAndMotName(arion, [
		-137, // X
		-19.605, // Z
		-39, // Y
		225
	], "\x0097\x00a7\x0082\x00bf01");

	SetCharaPosAndMotName(riccardo, [
		-146, // X
		-19.605, // Z
		-38, // Y
		150
	], "\x0097\x00a7\x0082\x00bf01");

	// Enable tenma, factory npc and remove first player
	CMND_SET_ENABLE(arion, true);
	CMND_SET_ENABLE(kid2, true);
	CMND_SET_ENABLE(riccardo, true);
	CMND_SET_ENABLE(firstPlayer, false);

	SetDrawAndPause(false);

	if (hideQuickTurn)
	{
		QuickTurn(arion, kid2, true, true);
		CMND_SET_MOTION(kid2, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b01");

		if (enableScreenAtEnd)
		{
			StartBrightFade(SCREEN_AB, 0.0, EV_FADE_SLOW);
		}

	} else {
		StartBrightFade(SCREEN_AB, 0.0, EV_FADE_SLOW);
		QuickTurn(arion, kid2, true, true);
		CMND_SET_MOTION(kid2, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b01");
	}

}

Event <- function ()
{
	SetEvent(false, false);
	CreateSpeech("kid1");
	CreateSpeech("riccardo1");
	CreateSpeech("kid2");
	CreateSpeech("arion1");
	CreateSpeech("kid3");

	CMND_SET_GLOBAL_BIT_FLAG(1758, true);

	//end event
	StartBrightFade(SCREEN_AB, -1.0, EV_FADE_SLOW);
	CMND_SET_ENABLE(firstPlayer, true);
	CMND_CHR_WARP_SET(arion, true);
	SetDrawAndPause(true);
	PlayerToTenmaEnd(arion);
	SetExitRpgCamera();
	CamCtrlExit();

}