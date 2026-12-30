firstPlayer <- 0;
arion <- 0;
girl <- 0;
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
	girl = CMND_GET_CHARA_HANDLE(GET_HANDLE_TYPE_NPC, "nakataEventGirl1");

	// Init position
	//SetCharaPosAndMotName(arion, firstPlayerLocation, "\x0097\x00a7\x0082\x00bf01");

	// Wait
	WaitLoading(arion);
	WaitLoading(girl);
	WaitLoading(riccardo);

	SetCharaPosAndMotName(arion, [
		-103, // X
		25, // Z
		-2, // Y
		180
	], "\x0097\x00a7\x0082\x00bf01");

	SetCharaPosAndMotName(riccardo, [
		-113, // X
		25, // Z
		-7, // Y
		135
	], "\x0097\x00a7\x0082\x00bf01");

	QuickTurn(riccardo, girl, true, true);

	// Enable tenma, factory npc and remove first player
	CMND_SET_ENABLE(arion, true);
	CMND_SET_ENABLE(girl, true);
	CMND_SET_ENABLE(riccardo, true);
	CMND_SET_ENABLE(firstPlayer, false);

	SetDrawAndPause(false);

	if (hideQuickTurn)
	{
		QuickTurn(arion, girl, true, true);
		CMND_SET_MOTION(girl, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b01");

		if (enableScreenAtEnd)
		{
			StartBrightFade(SCREEN_AB, 0.0, EV_FADE_SLOW);
		}

	} else {
		StartBrightFade(SCREEN_AB, 0.0, EV_FADE_SLOW);
		QuickTurn(arion, girl, true, true);
		CMND_SET_MOTION(girl, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b01");
	}

}

Event <- function ()
{
	SetEvent(true, true);

	CreateSpeech("girl1");
	CreateSpeech("arion1");
	CreateSpeech("girl2");
	CreateSpeech("riccardo1");

	CMND_SET_GLOBAL_BIT_FLAG(1759, true);

	//end event
	StartBrightFade(SCREEN_AB, -1.0, EV_FADE_SLOW);
	CMND_SET_ENABLE(firstPlayer, true);
	CMND_CHR_WARP_SET(arion, true);
	SetDrawAndPause(true);
	PlayerToTenmaEnd(arion);
	SetExitRpgCamera();
	CamCtrlExit();
}