SPrint("Event \x0081\x00a1\x0082P\x008f\x00cd\x008aJ\x008en\x0083C\x0083x\x0083\x0093\x0083g -- ev42010100");
Event <- function ()
{
    local hMapSnd = CMND_SND_GET_BGM_SNDID();
    CMND_SND_CLOSE(hMapSnd);

    while (CMND_SND_IS_PLAYING(hMapSnd))
    {
        suspend();
    }

	CMND_RESET_TALK_CHARA();
	local bgm = CMND_SND_OPEN_BGM("M_31");
	CMND_SND_PLAY(bgm);	
	local hCam = CMND_GET_ACT_CAMERA();
	CamCtrlInit(hCam);
	CamCtrlSetPosRef(hCam, [
		120,
		100,
		200,
		0,
		0,
		166
	]);

	local arionRpg = PlayerToTenmaBgn(902);
	local aitorRpg = CreateEvLowMdlForNumber("aitorRpg", 15, 902);
	local adeRpg = CreateEvLowMdlForNumber("adeRpg", 6, 902);
	local eugeneRpg = CreateEvLowMdlForNumber("eugeneRpg", 7, 902);
	local damienRpg = CreateEvLowMdlForNumber("damienRpg", 1520, 111, false, false);
	local whispRpg = CreateEvLowMdlForNumber("whispRpg", 1526, 111, false, false);
	local forgeRpg = CreateEvLowMdlForNumber("forgeRpg", 1542, 111, false, false);
	local firstPlayer = CMND_GET_CHARA_HANDLE(GET_HANDLE_TYPE_CTRL_PC);
	WaitLoading(arionRpg);
	WaitLoading(aitorRpg);
	WaitLoading(adeRpg);
	WaitLoading(eugeneRpg);
	WaitLoading(damienRpg);
	WaitLoading(whispRpg);
	WaitLoading(forgeRpg);
	CMND_SET_ENABLE(firstPlayer, false);

	// Positionner les personnages
	SetCharaPosAndMotName(arionRpg, [
		0, // X
		0, // Z
		226, // Y
		180
	], "\x0097\x00a7\x0082\x00bf01");
	CMND_SET_ENABLE(arionRpg, true);
	
	SetCharaPosAndMotName(aitorRpg, [
		5, // X
		0, // Z
		246, // Y
		180
	], "\x0097\x00a7\x0082\x00bf01");
	CMND_SET_ENABLE(aitorRpg, true);

	SetCharaPosAndMotName(adeRpg, [
		10, // X
		0, // Z
		236, // Y
		180
	], "\x0097\x00a7\x0082\x00bf01");
	CMND_SET_ENABLE(adeRpg, true);	

	SetCharaPosAndMotName(eugeneRpg, [
		-10, // X
		0, // Z
		256, // Y
		180
	], "\x0097\x00a7\x0082\x00bf01");
	CMND_SET_ENABLE(eugeneRpg, true);

	SetCharaPosAndMotName(damienRpg, [
		0, // X
		0, // Z
		-30, // Y
		0
	], "\x0097\x00a7\x0082\x00bf01");
	CMND_SET_ENABLE(damienRpg, true);

	SetCharaPosAndMotName(whispRpg, [
		-50, // X
		0, // Z
		0, // Y
		90
	], "\x0097\x00a7\x0082\x00bf01");

	SetCharaPosAndMotName(forgeRpg, [
		50, // X
		0, // Z
		0, // Y
		-90
	], "\x0097\x00a7\x0082\x00bf01");

	SetDrawAndPause(false);
	StartBrightFade(SCREEN_AB, 0.0, EV_FADE_SLOW);

	local arionWalk = function () : ( arionRpg )
	{
		WaitFrame(1);

		// Déplacer le personnage
		CMND_CHR_POS_VAL_TRG(arionRpg, [
			0, // X
			0, // Z
			166 // Y
		], 999, 0, EV_MINI_CHARA_MOVE_SPEED_RUN);
		
		// Attendre que le personnage se déplace
		while (CMND_CHR_POS_VAL_IS_MOVING(arionRpg))
		{
			suspend();
		}

		// Casser le déplacement du personnage
		CMND_LOAD_MOTION(arionRpg, "data/chr/motion/rpg/mot_uz_event01.xc");
		CMND_SET_MOTION(arionRpg, "\x008c\x00a9\x0093n\x0082\x00b701\x0093\x00fc");
	};

	local adeWalk = function () : ( adeRpg )
	{
		WaitFrame(1);

		// Activer le personnage
		CMND_SET_ENABLE(adeRpg, true);

		// Déplacer le personnage
		CMND_CHR_POS_VAL_TRG(adeRpg, [
			10, // X
			0, // Z
			176 // Y
		], 999, 0, EV_MINI_CHARA_MOVE_SPEED_WALK);
		
		// Attendre que le personnage se déplace
		while (CMND_CHR_POS_VAL_IS_MOVING(adeRpg))
		{
			suspend();
		}

		// Casser le déplacement du personnage
		CMND_SET_MOTION(adeRpg, "\x0097\x00a7\x0082\x00bf01");
	};

	local aitorWalk = function () : ( aitorRpg )
	{
		WaitFrame(1);

		// Activer le personnage
		CMND_SET_ENABLE(aitorRpg, true);

		// Déplacer le personnage
		CMND_CHR_POS_VAL_TRG(aitorRpg, [
			5, // X
			0, // Z
			186 // Y
		], 999, 0, EV_MINI_CHARA_MOVE_SPEED_WALK);
		
		// Attendre que le personnage se déplace
		while (CMND_CHR_POS_VAL_IS_MOVING(aitorRpg))
		{
			suspend();
		}

		// Casser le déplacement du personnage
		CMND_SET_MOTION(aitorRpg, "\x0097\x00a7\x0082\x00bf01");
	};

	local eugeneWalk = function () : ( eugeneRpg )
	{
		WaitFrame(1);

		// Activer le personnage
		CMND_SET_ENABLE(eugeneRpg, true);

		// Déplacer le personnage
		CMND_CHR_POS_VAL_TRG(eugeneRpg, [
			-10, // X
			0, // Z
			180 // Y
		], 999, 0, EV_MINI_CHARA_MOVE_SPEED_WALK);
		
		// Attendre que le personnage se déplace
		while (CMND_CHR_POS_VAL_IS_MOVING(eugeneRpg))
		{
			suspend();
		}

		// Casser le déplacement du personnage
		CMND_SET_MOTION(eugeneRpg, "\x0097\x00a7\x0082\x00bf01");
	};

	InitChildThread(4);

	AddChildThread(arionWalk);
	AddChildThread(adeWalk);
	AddChildThread(aitorWalk);
	AddChildThread(eugeneWalk);

	RunChildThread();

	CMND_CHR_TURN_AUTO_TRG(arionRpg, 0, 0, 1);
	WaitEvLowMdlMoving(arionRpg);

	local adeTurnArion = function () : ( adeRpg, arionRpg )
	{
		QuickTurn(arionRpg, adeRpg, false, true);
	};

	local aitorTurnArion = function () : ( aitorRpg, arionRpg )
	{
		QuickTurn(arionRpg, aitorRpg, false, true);
	};

	local eugeneTurnArion = function () : ( eugeneRpg, arionRpg )
	{
		QuickTurn(arionRpg, eugeneRpg, false, true);
	};

	InitChildThread(3);

	AddChildThread(adeTurnArion);
	AddChildThread(aitorTurnArion);
	AddChildThread(eugeneTurnArion);

	RunChildThread();

	CMND_SET_MOTION(arionRpg, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b03");

	CreateSpeech("arion1"); // Silvia Talk
	CMND_SET_MOTION(adeRpg, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b01");
	CreateSpeech("ade1"); 
	CMND_SET_MOTION(aitorRpg, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b01");
	CreateSpeech("aitor1");
	CMND_SET_MOTION(arionRpg, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b03");
	CreateSpeech("arion2");
	CMND_SND_CLOSE(bgm, 30); 	
	CreateSpeech("damien1");

	CMND_SET_ICON_TO_CHARA(adeRpg, "\x0083r\x0083b\x0083N\x0083\x008a01");
	CMND_SET_ICON_TO_CHARA(aitorRpg, "\x0083r\x0083b\x0083N\x0083\x008a01");
	CMND_SET_ICON_TO_CHARA(eugeneRpg, "\x0083r\x0083b\x0083N\x0083\x008a01");
	CMND_SET_ICON_TO_CHARA(arionRpg, "\x0083r\x0083b\x0083N\x0083\x008a01");
	CMND_SET_MOTION(adeRpg, "\x008b\x00c1\x0082\x00ad02")
	WaitFrame(5);
	CMND_SET_MOTION(aitorRpg, "\x008b\x00c1\x0082\x00ad02")
	WaitFrame(10);
	CMND_SET_MOTION(eugeneRpg, "\x008b\x00c1\x0082\x00ad02")
	WaitFrame(60);

	CMND_CHR_TURN_AUTO_TRG(arionRpg, 0, 180, 1);
	WaitEvLowMdlMoving(arionRpg);
	CMND_SET_MOTION(arionRpg, "\x008b\x00c1\x0082\x00ad02");
	WaitEvLowMdlMoving(arionRpg);
	WaitFrame(20);
	local bgm2 = CMND_SND_OPEN_BGM("M_28");
	CMND_SND_PLAY(bgm2);

	CamCtrlSetPosRef(hCam, [
		0,
		20,
		46,
		0,
		0,
		-27
	]);
	CMND_CHR_POS_VAL_TRG(damienRpg, [
		0, // X
		0, // Z
		0 // Y
	], 999, 0, EV_MINI_CHARA_MOVE_SPEED_WALK);
	WaitEvLowMdlMoving(damienRpg);
	WaitFrame(1);
	CMND_SET_MOTION(damienRpg, "\x0097\x00a7\x0082\x00bf06\x0089\x00ef\x0098b01");
	WaitEvLowMdlMoving(damienRpg);
	WaitFrame(60);
	CamCtrlSetPosRef(hCam, [
		75,
		75,
		75,
		-10,
		0,
		0
	]);
	WaitFrame(20);
	SetCharaPosAndMotName(arionRpg, [
		0, // X
		0, // Z
		100, // Y
		180
	], "\x0097\x00a7\x0082\x00bf01");
	
	SetCharaPosAndMotName(aitorRpg, [
		5, // X
		0, // Z
		126, // Y
		180
	], "\x0097\x00a7\x0082\x00bf01");

	SetCharaPosAndMotName(adeRpg, [
		10, // X
		0, // Z
		116, // Y
		180
	], "\x0097\x00a7\x0082\x00bf01");

	SetCharaPosAndMotName(eugeneRpg, [
		-10, // X
		0, // Z
		146, // Y
		180
	], "\x0097\x00a7\x0082\x00bf01");

	local arionWalk2 = function () : ( arionRpg )
	{
		WaitFrame(1);

		// Déplacer le personnage
		CMND_CHR_POS_VAL_TRG(arionRpg, [
			0, // X
			0, // Z
			20 // Y
		], 999, 0, EV_MINI_CHARA_MOVE_SPEED_RUN);
		
		// Attendre que le personnage se déplace
		while (CMND_CHR_POS_VAL_IS_MOVING(arionRpg))
		{
			suspend();
		}

		// Casser le déplacement du personnage
		CMND_SET_MOTION(arionRpg, "\x0093{\x0082\x00e803");
	};

	local adeWalk2 = function () : ( adeRpg )
	{
		WaitFrame(1);

		// Activer le personnage
		CMND_SET_ENABLE(adeRpg, true);

		// Déplacer le personnage
		CMND_CHR_POS_VAL_TRG(adeRpg, [
			10, // X
			0, // Z
			30 // Y
		], 999, 0, EV_MINI_CHARA_MOVE_SPEED_RUN);
		
		// Attendre que le personnage se déplace
		while (CMND_CHR_POS_VAL_IS_MOVING(adeRpg))
		{
			suspend();
		}

		// Casser le déplacement du personnage
		CMND_SET_MOTION(adeRpg, "\x0093{\x0082\x00e803");
	};

	local aitorWalk2 = function () : ( aitorRpg )
	{
		WaitFrame(1);

		// Activer le personnage
		CMND_SET_ENABLE(aitorRpg, true);

		// Déplacer le personnage
		CMND_CHR_POS_VAL_TRG(aitorRpg, [
			5, // X
			0, // Z
			40 // Y
		], 999, 0, EV_MINI_CHARA_MOVE_SPEED_RUN);
		
		// Attendre que le personnage se déplace
		while (CMND_CHR_POS_VAL_IS_MOVING(aitorRpg))
		{
			suspend();
		}

		// Casser le déplacement du personnage
		CMND_SET_MOTION(aitorRpg, "\x0093{\x0082\x00e803");
	};

	local eugeneWalk2 = function () : ( eugeneRpg )
	{
		WaitFrame(1);

		// Activer le personnage
		CMND_SET_ENABLE(eugeneRpg, true);

		// Déplacer le personnage
		CMND_CHR_POS_VAL_TRG(eugeneRpg, [
			-10, // X
			0, // Z
			32 // Y
		], 999, 0, EV_MINI_CHARA_MOVE_SPEED_RUN);
		
		// Attendre que le personnage se déplace
		while (CMND_CHR_POS_VAL_IS_MOVING(eugeneRpg))
		{
			suspend();
		}

		// Casser le déplacement du personnage
		CMND_SET_MOTION(eugeneRpg, "\x0093{\x0082\x00e803");
	};

	InitChildThread(4);

	AddChildThread(arionWalk2);
	AddChildThread(adeWalk2);
	AddChildThread(aitorWalk2);
	AddChildThread(eugeneWalk2);

	RunChildThread();

	local arionStandEvent = CreateEvHiMdlForNumber("arionStandEvent", 8, 902);
	local damienStandEvent = CreateEvHiMdlForNumber("damienStandEvent", 1520, 111, false, false);
	WaitLoading(arionStandEvent);
	WaitLoading(damienStandEvent);
	WaitFrame(10);

	// Jouer le stand event
	StartBrightFade(SCREEN_AB, 0.0, 60);
	CMND_RESET_TALK_CHARA();
	StartStandEvent();
	SetHiMdlPosAndMotID(arionStandEvent, EV_CHARA_POS_LEFT, [
		71,
		3,
		3
	], "cp0008");
	SetHiMdlPosAndMotID(damienStandEvent, EV_CHARA_POS_RIGHT, [
		62,
		2,
		1
	], "cp1520");
	StandEventCharaFadeWait([arionStandEvent, damienStandEvent], 1.0);
	CMND_MESWIN_LOCK();
	CreateSpeech("damien2", 0, true); // Silvia Talk
	StandEventCharaFadeWait([arionStandEvent], 0.0);
	StandEventCharaFadeWait([arionStandEvent], 1.0);
	SetHiMdlPosAndMotID(arionStandEvent, EV_CHARA_POS_LEFT, [
		74,
		5,
		5
	], "cp0008");
	CreateSpeech("arion3");
	CreateSpeech("damien3", 0, true);
	StandEventCharaFadeWait([arionStandEvent, damienStandEvent], 0.0);
	CMND_MESWIN_UNLOCK();
	EndStandEvent();
	CMND_DELETE_CHARA(arionStandEvent);
	CMND_DELETE_CHARA(damienStandEvent);
	WaitFrame(10);

	CamCtrlSetPosRef(hCam, [
		0,
		20,
		46,
		0,
		0,
		-27
	]);

	local whispWalk = function () : ( whispRpg )
	{
		WaitFrame(1);

		// Activer le personnage
		CMND_SET_ENABLE(whispRpg, true);

		// Déplacer le personnage
		CMND_CHR_POS_VAL_TRG(whispRpg, [
			-10, // X
			0, // Z
			0 // Y
		], 999, 0, EV_MINI_CHARA_MOVE_SPEED_WALK);
		
		// Attendre que le personnage se déplace
		while (CMND_CHR_POS_VAL_IS_MOVING(whispRpg))
		{
			suspend();
		}

		// Casser le déplacement du personnage
		CMND_CHR_TURN_AUTO_TRG(whispRpg, 0, 0, 1);
	};

	local forgeWalk = function () : ( forgeRpg )
	{
		WaitFrame(1);

		// Activer le personnage
		CMND_SET_ENABLE(forgeRpg, true);

		// Déplacer le personnage
		CMND_CHR_POS_VAL_TRG(forgeRpg, [
			10, // X
			0, // Z
			0 // Y
		], 999, 0, EV_MINI_CHARA_MOVE_SPEED_WALK);
		
		// Attendre que le personnage se déplace
		while (CMND_CHR_POS_VAL_IS_MOVING(forgeRpg))
		{
			suspend();
		}

		// Casser le déplacement du personnage
		CMND_CHR_TURN_AUTO_TRG(forgeRpg, 0, 0, 1);
	};

	CMND_SND_CLOSE(bgm2, 30);
	local bgm3 = CMND_SND_OPEN_BGM("M_36");
	CMND_SND_PLAY(bgm3);	
	InitChildThread(2);

	AddChildThread(whispWalk);
	AddChildThread(forgeWalk);

	RunChildThread();

	CMND_SET_ICON_TO_CHARA(arionRpg, "\x0083r\x0083b\x0083N\x0083\x008a01");
	CMND_SET_ICON_TO_CHARA(adeRpg, "\x0083r\x0083b\x0083N\x0083\x008a01");
	CMND_SET_MOTION(arionRpg, "\x008b\x00c1\x0082\x00ad02")
	CMND_SET_MOTION(adeRpg, "\x008b\x00c1\x0082\x00ad02")
	WaitFrame(20);

	local arionStandEvent = CreateEvHiMdlForNumber("arionStandEvent", 8, 902);
	local damienStandEvent = CreateEvHiMdlForNumber("damienStandEvent", 1520, 111, false, false);
	local whispStandEvent = CreateEvHiMdlForNumber("whispStandEvent", 1526, 111, false, false);
	local forgeStandEvent = CreateEvHiMdlForNumber("forgeStandEvent", 1542, 111, false, false);
	WaitLoading(arionStandEvent);
	WaitLoading(damienStandEvent);
	WaitLoading(whispStandEvent);
	WaitLoading(forgeStandEvent);
	WaitFrame(10);

	// Jouer le stand event
	StartBrightFade(SCREEN_AB, 0.0, 60);
	CMND_RESET_TALK_CHARA();
	StartStandEvent();
	SetHiMdlPosAndMotID(whispStandEvent, EV_CHARA_POS_LEFT, [
		24,
		2,
		3
	], "cp1526");
	SetHiMdlPosAndMotID(forgeStandEvent, EV_CHARA_POS_RIGHT, [
		61,
		4,
		3
	], "cp1542");
	StandEventCharaFadeWait([whispStandEvent, forgeStandEvent], 1.0);
	CMND_MESWIN_LOCK();
	CreateSpeech("whisp1");
	CreateSpeech("forge1", 0, true); // Silvia Talk
	StandEventCharaFadeWait([whispStandEvent, forgeStandEvent], 0.0);
	SetHiMdlPosAndMotID(arionStandEvent, EV_CHARA_POS_LEFT, [
		74,
		5,
		5
	], "cp0008");
	SetHiMdlPosAndMotID(whispStandEvent, EV_CHARA_POS_RIGHT, [
		52,
		2,
		2
	], "cp1526");
	StandEventCharaFadeWait([whispStandEvent, arionStandEvent], 1.0);
	CreateSpeech("arion4");
	CreateSpeech("whisp2", 0, true);
	StandEventCharaFadeWait([whispStandEvent], 0.0);
	SetHiMdlPosAndMotID(forgeStandEvent, EV_CHARA_POS_RIGHT, [
		62,
		2,
		2
	], "cp1542");
	StandEventCharaFadeWait([forgeStandEvent], 1.0);
	CreateSpeech("forge2", 0, true);
	StandEventCharaFadeWait([arionStandEvent], 0.0);
	SetHiMdlPosAndMotID(whispStandEvent, EV_CHARA_POS_LEFT, [
		44,
		2,
		3
	], "cp1526");
	StandEventCharaFadeWait([whispStandEvent], 1.0);
	CreateSpeech("whisp3");
	CreateSpeech("forge3", 0, true);
	StandEventCharaFadeWait([whispStandEvent, forgeStandEvent], 0.0);
	SetHiMdlPosAndMotID(arionStandEvent, EV_CHARA_POS_LEFT, [
		34,
		4,
		4
	], "cp0008");
	StandEventCharaFadeWait([arionStandEvent], 1.0);
	CreateSpeech("arion5");
	SetHiMdlPosAndMotID(damienStandEvent, EV_CHARA_POS_RIGHT, [
		43,
		1,
		3
	], "cp1520");
	StandEventCharaFadeWait([damienStandEvent], 1.0);
	CreateSpeech("damien4", 0, true);
	StandEventCharaFadeWait([arionStandEvent], 0.0);
	SetHiMdlPosAndMotID(arionStandEvent, EV_CHARA_POS_LEFT, [
		74,
		5,
		5
	], "cp0008");
	StandEventCharaFadeWait([arionStandEvent], 1.0);
	CreateSpeech("arion6");
	CreateSpeech("damien5", 0, true);
	StandEventCharaFadeWait([arionStandEvent, damienStandEvent], 0.0);
	StartBrightFade(SCREEN_A, -1.0, EV_FADE_SLOW);
	CMND_MESWIN_UNLOCK();
	EndStandEvent();
	CMND_DELETE_CHARA(arionStandEvent);
	CMND_DELETE_CHARA(damienStandEvent);
	CMND_DELETE_CHARA(whispStandEvent);
	CMND_DELETE_CHARA(forgeStandEvent);
	CMND_SET_GLOBAL_BIT_FLAG(1745);
	WaitFrame(10);
	StartBrightFade(SCREEN_A, -1.0, EV_FADE_SLOW);
	CMND_DELETE_CHARA(damienRpg);
	CMND_DELETE_CHARA(aitorRpg);
	CMND_DELETE_CHARA(adeRpg);
	CMND_DELETE_CHARA(eugeneRpg);
	CMND_DELETE_CHARA(whispRpg);
	CMND_DELETE_CHARA(forgeRpg);
	SetDrawAndPause(true);
	CMND_CHR_WARP_SET(arionRpg, true);
	PlayerToTenmaEnd(arionRpg);
	SetExitRpgCamera();
	CamCtrlExit();
	ReserveMapJump("mr10b01", [
		0, // X
		0, // Z
		20, // Y
		180 // Player direction
	]);
};