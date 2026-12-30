SPrint("Event \x0081\x00a1\x0082P\x008f\x00cd\x008aJ\x008en\x0083C\x0083x\x0083\x0093\x0083g -- ev42010100");
Event <- function ()
{
	CMND_SET_TEMP_BIT_FLAG(15, false)
	CMND_RESET_TALK_CHARA();

	local hCam = CMND_GET_ACT_CAMERA();
	CamCtrlInit(hCam);
	CamCtrlSetPosRef(hCam, [
		-25,
		80,
		100,
		15,
		0,
		30
	]);

	local victorRpg = CreateEvLowMdlForNumber("victorRpg", 10, 902);
	local arionRpg = CreateEvLowMdlForNumber("arionRpg", 8, 902);
	local firstPlayer = CMND_GET_CHARA_HANDLE(GET_HANDLE_TYPE_CTRL_PC);
	WaitLoading(victorRpg);
	WaitLoading(arionRpg);
	WaitLoading(firstPlayer);

	CMND_SET_ENABLE(firstPlayer, false);

	// Positionner les personnages
	SetCharaPosAndMotName(victorRpg, [
		15, // X
		18, // Z
		40, // Y
		102
	], "\x008d\x00c0\x0082\x00e902");
	CMND_SET_ENABLE(victorRpg, true);

	SetCharaPosAndMotName(arionRpg, [
		5, // X
		0, // Z
		51, // Y
		135
	], "\x0097\x00a7\x0082\x00bf01");
	CMND_SET_ENABLE(arionRpg, true);

	SetDrawAndPause(false);
	StartBrightFade(SCREEN_AB, 0.0, EV_FADE_SLOW);

	CreateSpeech("arion1"); // Silvia Talk

	StartBlackFadeIn(SCREEN_AB, 20);
	
	CreateSpeech("victor1");

	CMND_CHR_POS_VAL_TRG(arionRpg, [
		9, // X
		0, // Z
		47 // Y
	], 999, 0, EV_MINI_CHARA_MOVE_SPEED_WALK);

	while (CMND_CHR_POS_VAL_IS_MOVING(victorRpg))
	{
		suspend();
	}

	CMND_SET_MOTION(arionRpg, "\x0097\x00a7\x0082\x00bf01");

	CreateSpeech("arion2");

	EvLowMdlSetLookAtChara_Head(victorRpg, arionRpg);

	CMND_SET_ICON_TO_CHARA(arionRpg, "\x0083r\x0083b\x0083N\x0083\x008a01");
	CMND_SET_MOTION(arionRpg, "\x008b\x00c1\x0082\x00ad02");

	CreateSpeech("victor2");

	CMND_SET_MOTION(arionRpg, "\x0097\x00a7\x0082\x00bf01");

	CreateSpeech("arion3");

	CreateSpeech("victor3");

	CreateSpeech("arion4");

	CMND_CHR_TURN_AUTO_TRG(arionRpg, 0, 0, 1);
	WaitFrame(45);

	CMND_CHR_POS_VAL_TRG(arionRpg, [
		9, // X
		0, // Z
		120 // Y
	], 999, 0, EV_MINI_CHARA_MOVE_SPEED_RUN);
	

	while (CMND_CHR_POS_VAL_IS_MOVING(arionRpg))
	{
		suspend();
	}

	CMND_SET_MOTION(arionRpg, "\x0097\x00a7\x0082\x00bf01");

	CreateSpeech("victor4");

	RunGetItem("ika2036", 1);
	CMND_SET_GLOBAL_BIT_FLAG(1753, 1);

	SetDrawAndPause(true);
	CMND_CHR_WARP_SET(victorRpg, true);
	PlayerToTenmaEnd(victorRpg);

	CMND_DELETE_CHARA(arionRpg);
	CMND_DELETE_CHARA(victorRpg);

	SetExitRpgCamera();
	CamCtrlExit();

	
	ReserveMapJump("mr01i23", [
		0, // X
		0, // Z
		20, // Y
		180 // Player direction
	]);



	
};