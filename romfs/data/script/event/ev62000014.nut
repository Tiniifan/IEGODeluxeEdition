SPrint("Event \x0081\x00a1\x0082P\x008f\x00cd\x008aJ\x008en\x0083C\x0083x\x0083\x0093\x0083g -- ev42010100");
Event <- function ()
{
    local hMapSnd = CMND_SND_GET_BGM_SNDID();

	CMND_RESET_TALK_CHARA();
	local hCam = CMND_GET_ACT_CAMERA();
	CamCtrlInit(hCam);
	CamCtrlSetPosRef(hCam, [
		136,
		40,
		64,
		115,
		0,
		11
	]);

	local victorRpg = CreateEvLowMdlForNumber("victorRpg", 10, 902);
	local vladimirRpg = CreateEvLowMdlForNumber("vladimirRpg", 2036, 1022);
	local firstPlayer = CMND_GET_CHARA_HANDLE(GET_HANDLE_TYPE_CTRL_PC);
	WaitLoading(victorRpg);
	WaitLoading(vladimirRpg);
	WaitLoading(firstPlayer);

	CMND_SET_ENABLE(firstPlayer, false);

	// Positionner les personnages
	SetCharaPosAndMotName(victorRpg, [
		92, // X
		0, // Z
		-7, // Y
		90
	], "\x0097\x00a7\x0082\x00bf01");
	CMND_SET_ENABLE(victorRpg, true);

	SetCharaPosAndMotName(vladimirRpg, [
		115, // X
		0, // Z
		52, // Y
		180
	], "\x0097\x00a7\x0082\x00bf01");
	CMND_SET_ENABLE(vladimirRpg, true);

	SetDrawAndPause(false);
	StartBrightFade(SCREEN_AB, 0.0, EV_FADE_SLOW);

	CMND_CHR_POS_VAL_TRG(victorRpg, [
		115, // X
		0, // Z
		-7 // Y
	], 999, 0, EV_MINI_CHARA_MOVE_SPEED_WALK);
		
	// Attendre que le personnage se déplace
	while (CMND_CHR_POS_VAL_IS_MOVING(victorRpg))
	{
		suspend();
	}

	CMND_SET_MOTION(victorRpg, "\x0097\x00a7\x0082\x00bf01");

	CMND_CHR_TURN_AUTO_TRG(victorRpg, 0, 0, 1);
	WaitFrame(45);

	CMND_SET_ICON_TO_CHARA(victorRpg, "\x0083r\x0083b\x0083N\x0083\x008a01");
	CMND_SET_MOTION(victorRpg, "\x008b\x00c1\x0082\x00ad02");
	CMND_SND_CLOSE(hMapSnd);

	CreateMessage("victor1", false, false, true); // Silvia Talk

	CamCtrlMoveTo(hCam, 30, [
		136,
		40,
		84,
		115,
		0,
		31
	]);

	CMND_CHR_POS_VAL_TRG(victorRpg, [
		115, // X
		0, // Z
		40 // Y
	], 999, 0, EV_MINI_CHARA_MOVE_SPEED_RUN);
		
	// Attendre que le personnage se déplace
	while (CMND_CHR_POS_VAL_IS_MOVING(victorRpg))
	{
		suspend();
	}

	// Casser le déplacement du personnage
	CMND_SET_MOTION(victorRpg, "\x0093{\x0082\x00e803");

	WaitFrame(10);

	
	CMND_SND_CLOSE(hMapSnd);
	local bgm = CMND_SND_OPEN_BGM("M_84");
	CMND_SND_PLAY(bgm);	

	local victorStandEvent = CreateEvHiMdlForNumber("victorStandEvent", 10, 902);
	local vladimirStandEvent = CreateEvHiMdlForNumber("vladimirStandEvent", 2036, 1022);
	WaitLoading(victorStandEvent);
	WaitLoading(vladimirStandEvent);
	WaitFrame(10);

	StartBrightFade(SCREEN_AB, 0.0, 60);
	CMND_RESET_TALK_CHARA();
	StartStandEvent();
	SetHiMdlPosAndMotID(victorStandEvent, EV_CHARA_POS_LEFT, [
		74,
		5,
		5
	], "cp0010");
	SetHiMdlPosAndMotID(vladimirStandEvent, EV_CHARA_POS_RIGHT, [
		11,
		1,
		1
	], "cp2036");
	StandEventCharaFadeWait([victorStandEvent, vladimirStandEvent], 1.0);
	CMND_MESWIN_LOCK();

	CreateSpeech("victor2"); // Silvia Talk

	CreateSpeech("vladimir1", 0, true);

	CreateSpeech("victor3");

	CreateSpeech("vladimir2", 0, true);

	CreateSpeech("victor4");

	CreateSpeech("vladimir3", 0, true);

	CreateSpeech("victor5");

	CreateSpeech("vladimir4", 0, true);

	CreateSpeech("victor6");

	CreateSpeech("vladimir5", 0, true);

	StandEventCharaFadeWait([victorStandEvent, vladimirStandEvent], 0.0);
	CMND_MESWIN_UNLOCK();
	EndStandEvent();
	CMND_DELETE_CHARA(victorStandEvent);
	CMND_DELETE_CHARA(vladimirStandEvent);
	WaitFrame(10);

	local victorRun = function () : ( victorRpg )
	{
		WaitFrame(1);

		// Activer le personnage
		CMND_SET_ENABLE(victorRpg, true);

		// Déplacer le personnage
		CMND_CHR_POS_VAL_TRG(victorRpg, [
			115, // X
			0, // Z
			-7 // Y
		], 999, 0, EV_MINI_CHARA_MOVE_SPEED_RUN);
		
		// Attendre que le personnage se déplace
		while (CMND_CHR_POS_VAL_IS_MOVING(victorRpg))
		{
			suspend();
		}

		// Casser le déplacement du personnage
		CMND_SET_MOTION(victorRpg, "\x0097\x00a7\x0082\x00bf01");
	};

	local vladimirWalk = function () : ( vladimirRpg )
	{
		WaitFrame(1);

		// Activer le personnage
		CMND_SET_ENABLE(vladimirRpg, true);

		// Déplacer le personnage
		CMND_CHR_POS_VAL_TRG(vladimirRpg, [
			115, // X
			0, // Z
			-17
		], 999, 0, EV_MINI_CHARA_MOVE_SPEED_WALK);
		
		// Attendre que le personnage se déplace
		while (CMND_CHR_POS_VAL_IS_MOVING(vladimirRpg))
		{
			suspend();
		}

		// Casser le déplacement du personnage
		CMND_SET_MOTION(vladimirRpg, "\x0097\x00a7\x0082\x00bf01");
	};

	local fondu = function () : () {
		StartBlackFadeOut(SCREEN_AB, 20);
	}

	InitChildThread(3);

	AddChildThread(victorRun);
	AddChildThread(vladimirWalk);
	AddChildThread(fondu);

	RunChildThread();

	CMND_DELETE_CHARA(vladimirRpg);
	SetDrawAndPause(true);
	CMND_CHR_WARP_SET(victorRpg, true);
	PlayerToTenmaEnd(victorRpg);
	CMND_SET_TEMP_BIT_FLAG(15, true)
	SetExitRpgCamera();
	CamCtrlExit();

	ReserveMapJump("mr01i23", [
		0, // X
		0, // Z
		20, // Y
		180 // Player direction
	]);

	
};