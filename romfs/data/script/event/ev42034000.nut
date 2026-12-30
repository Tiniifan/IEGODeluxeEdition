VS_Tengawara_Player_Lock <- function ()
{
	StartBrightFade(SCREEN_AB, -1.0, EV_FADE_SLOW);
	local off_bit = CMND_GET_DRAW_OFF_BIT();
	CMND_SET_DRAW_OFF_BIT(off_bit | OFF_RPG);
	local hImg1 = CMND_LOAD_IMAGE("\x0089\x00f1\x0091z\x0097p1", "data/img/bbg01.xi");
	WaitLoading(hImg1);
	local member_check = false;

	while (member_check == false)
	{
		CMND_SET_ENABLE(hImg1, true);
		StartBrightFade(SCREEN_A, 0.0, EV_FADE_SLOW);
		CreateSpeech("ev9000");
		StartBrightFade(SCREEN_A, -1.0, EV_FADE_SLOW);
		CMND_SET_ENABLE(hImg1, false);
		CMND_MAKE_CHILD_MENU_SCENE("OrganizeMenu");
		suspend();

		while (CMND_IS_RUN_CHILD_SCENE())
		{
			suspend();
		}

		local sangoku_check = CMND_BTL_IS_MATCH_MEMBER(0, "para_cp0001");
		local tenma_check = CMND_BTL_IS_MATCH_MEMBER(0, "para_cp0008");
		local shindo_check = CMND_BTL_IS_MATCH_MEMBER(0, "para_cp0009");

		if (sangoku_check && tenma_check && shindo_check)
		{
			member_check = true;
		}
	}

	CMND_DELETE_IMAGE(hImg1);
	CMND_SET_ENABLE(hImg1, true);
	CMND_BTL_SET_POS_LOCK(true, "para_cp0008", LOCK_TYPE_FIELDER);
	CMND_BTL_SET_POS_LOCK(true, "para_cp0009", LOCK_TYPE_FIELDER);
	CMND_BTL_SET_POS_LOCK(true, "para_cp0001", LOCK_TYPE_KEEPER);
	CMND_MAKE_CHILD_MENU_SCENE("FormationMenu");
	suspend();

	while (CMND_IS_RUN_CHILD_SCENE())
	{
		suspend();
	}

	CMND_SET_DRAW_OFF_BIT(off_bit);
	StartBrightFade(SCREEN_AB, 0.0, EV_FADE_SLOW);
};
SPrint("Event [FB]\x0093V\x0089\x00cd\x008c\x00b4\x0090\x00ed -- ev42034000");
Event <- function ()
{

	if (!CMND_GET_GLOBAL_BIT_FLAG(250))
	{
		ev42034000_10();
	}
	else
	{

		if (CMND_GET_GLOBAL_BIT_FLAG(1353) && CMND_GET_GLOBAL_BIT_FLAG(1354) && !CMND_GET_GLOBAL_BIT_FLAG(1330))
		{
			ev42034000_40();

		}
		else
		{

			if (CMND_GET_GLOBAL_BIT_FLAG(1330))
			{
				ev42034000_50();
				ev42034000_60();
			}
			else
			{
				ev42034000_30();
			}
		}
	}

};
ev42034000_10 <- function ()
{
	StartBrightFade(SCREEN_AB, 0.0, 60);
	local hTenmaL = CMND_GET_CHARA_HANDLE(GET_HANDLE_TYPE_CTRL_PC);
	local hEndouL = CMND_GET_CHARA_HANDLE(GET_HANDLE_TYPE_NPC, "evc0008");
	WaitLoading(hEndouL);
	QuickTurn(hTenmaL, hEndouL, true, true);
	CMND_MESWIN_LOCK();
	CMND_SET_MOTION(hEndouL, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b01");
	CreateSpeech_MatchStart("ev100");
	local ret = CMND_MESWIN_GET_SEL();

	if (ret != 0)
	{
		CMND_SET_MOTION(hEndouL, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b02");
		CreateSpeech("ev300");
		CMND_MESWIN_UNLOCK();
	}
	else
	{
		CMND_MESWIN_UNLOCK();
		VS_Tengawara_Player_Lock();
		CMND_SET_MOTION(hEndouL, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b03");
		CreateSpeech("ev200");
		StartBrightFade(SCREEN_A, -1.0, 10);
		SetDrawAndPause(false);
		CMND_DELETE_CHARA(hEndouL);
		local hEvSe = CMND_SND_OPEN_EVENT("evt_050");

		while (CMND_SND_IS_LOADING(hEvSe))
		{
			suspend();
		}

		local hCam = CMND_GET_ACT_CAMERA();
		CamCtrlInit(hCam);
		CamCtrlSetPosRef(hCam, [
			-174.60001,
			137.10001,
			247.2,
			-80.199997,
			70.699997,
			181.10001
		]);
		local hSky = CMND_CREATE_CHARA(3, "\x0093V\x008b\x0085", "data/map/sky/sky_d_fine1.xc", "dmmy", false);
		WaitLoading(hSky);
		CMND_SET_ENABLE(hSky, true);
		local hTenmaL = ResetEvLowMdlForCharaPlayer(1);
		local hShindouL = CreateEvLowMdlForNumber("\x0082\x00b5\x0082\x00f1\x0082\x00c7\x0082\x00a4L", 9, 1);
		local hSangokuL = CreateEvLowMdlForNumber("\x0082\x00b3\x0082\x00f1\x0082\x00b2\x0082\x00adL", 1, 1, true, true);
		local hSangokuhahaL = CreateEvLowMdlForCharaNo_NPCOnly("\x0082\x00b3\x0082\x00f1\x0082\x00b2\x0082\x00ad\x0082\x00cd\x0082\x00cdL", 49);
		WaitLoading(hShindouL);
		WaitLoading(hSangokuL);
		WaitLoading(hSangokuhahaL);
		local hTenmaImg = CreateBustup(hTenmaL, "\x0082\x00c4\x0082\x00f1\x0082\x00dc\x008a\x00e7");
		WaitLoading(hTenmaImg);
		CMND_SET_ENABLE(hTenmaL, false);
		CMND_SET_ENABLE(hSangokuhahaL, true);
		SetCharaPosAndMotName(hTenmaL, [
			-32.400002,
			0.60000002,
			52.0,
			130
		], "\x0097\x00a7\x0082\x00bf01");
		SetCharaPosAndMotName(hShindouL, [
			-17.1,
			0.60000002,
			34.200001,
			180
		], "\x0094\x00df\x0082\x00b5\x0082\x00de01");
		SetCharaPosAndMotName(hSangokuL, [
			22.5,
			0.60000002,
			93.800003,
			103
		], "\x0097\x00a7\x0082\x00bf01");
		SetCharaPosAndMotName(hSangokuhahaL, [
			242.79601,
			32.200001,
			100.6,
			180
		], "\x0097\x00a7\x0082\x00bf07");
		local hMapSnd = CMND_SND_GET_BGM_SNDID();
		CMND_SND_STOP(hMapSnd, 30);

		while (CMND_SND_IS_PLAYING(hMapSnd))
		{
			suspend();
		}

		local hEvSnd = CMND_SND_OPEN_BGM("M_33");

		while (CMND_SND_IS_LOADING(hEvSnd))
		{
			suspend();
		}

		CMND_SND_PLAY(hEvSnd);
		CMND_SND_PLAY(hEvSe);
		CamCtrlMoveTo(hCam, 350, [
			-232.0,
			137.10001,
			165.2,
			-137.60001,
			70.699997,
			99.099998
		], 2);
		StartBrightFade(SCREEN_A, 0.0, 60);
		WaitFrame(80);
		CMND_MESWIN_LOCK();
		CreateSpeech("ev400");
		CMND_MESWIN_UNLOCK();
		StartBrightFade(SCREEN_A, -1.0, 20);
		WaitCamCtrlMoving(hCam);
		CamCtrlSetPosRef(hCam, [
			135.89999,
			109.3,
			157.5,
			194.10001,
			56.400002,
			94.400002
		]);
		CMND_SET_ENABLE(hTenmaL, true);
		CMND_SET_ENABLE(hShindouL, true);
		CMND_SET_ENABLE(hSangokuL, true);
		CMND_CHR_POS_VAL_TRG(hSangokuhahaL, [
			242.79601,
			32.187,
			54.117001
		], 999, 0, EV_MINI_CHARA_MOVE_SPEED_WALK);
		StartBrightFade(SCREEN_A, 0.0, 40);

		while (CMND_CHR_POS_VAL_IS_MOVING(hSangokuhahaL))
		{
			suspend();
		}

		CMND_CHR_TURN_AUTO_TRG(hSangokuhahaL, 0, -84);

		while (CMND_CHR_POS_VAL_IS_MOVING(hSangokuhahaL))
		{
			suspend();
		}

		CMND_MESWIN_LOCK();
		CMND_SET_MOTION(hSangokuhahaL, "\x008e\x00e8\x0082\x00f0\x0090U\x0082\x00e902");
		CreateSpeech("ev500");
		CMND_SET_MOTION(hSangokuhahaL, "\x008e\x00e8\x0082\x00f0\x0090U\x0082\x00e902");
		CMND_MESWIN_UNLOCK();
		WaitFrame(90);
		CamCtrlSetPosRef(hCam, [
			85.0,
			60.0,
			101.6,
			10.3,
			-6.6999998,
			92.400002
		]);
		CMND_MESWIN_LOCK();
		CMND_SET_MOTION(hSangokuL, "\x008b\x00c1\x0082\x00ad01");
		CreateSpeech("ev600");
		CMND_MESWIN_UNLOCK();
		StartBrightFade(SCREEN_A, -1.0, 30);
		WaitFrame(10);
		CMND_SET_MOTION(hSangokuL, "\x0094\x00df\x0082\x00b5\x0082\x00de01\x0093\x00fc");
		CamCtrlSetPosRef(hCam, [
			37.0,
			39.799999,
			13.3,
			-21.200001,
			2.3,
			41.5
		]);
		WaitFrame(90);
		StartBrightFade(SCREEN_A, 0.0, 30);
		CMND_MESWIN_LOCK();
		CMND_MESSAGE_OPEN("ev700", false, false, true);
		WaitFrame(20);
		CMND_SET_MOTION(hTenmaL, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b03");

		while (CMND_IS_RUN_CHILD_SCENE())
		{
			suspend();
		}

		CreateSpeech("ev750");
		CMND_SET_MOTION(hTenmaL, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b02");
		CreateSpeech("ev800");
		CMND_SET_MOTION(hShindouL, "\x0094\x00df\x0082\x00b5\x0082\x00de01\x0089\x00ef\x0098b01");
		CreateSpeech("ev900");
		CMND_SET_MOTION(hTenmaL, "\x008ev\x0082\x00a2\x0082\x00c2\x0082\x00ad01\x0093\x00fc");
		CreateSpeech("ev950");
		CMND_MESWIN_UNLOCK();

		while (!CMND_CHR_MTN_IS_END(hTenmaL))
		{
			suspend();
		}

		WaitFrame(30);
		CMND_SET_MOTION(hTenmaL, "\x0094\x00df\x0082\x00b5\x0082\x00de01\x0093\x00fc");
		CreateSpeech("ev1000");
		WaitFrame(80);
		CMND_SND_CLOSE(hEvSnd, 30);
		CMND_TEAM_GP_RECV_ALL();
		CMND_TEAM_TP_RECV_ALL();
		EncountEffect();
		CMND_CHR_WARP_SET(hTenmaL, true);
		SetExitRpgCamera();
		CamCtrlExit();
		CMND_DELETE_CHARA(hSky);
		CMND_DELETE_CHARA(hShindouL);
		CMND_DELETE_CHARA(hSangokuL);
		CMND_DELETE_CHARA(hSangokuhahaL);
		CMND_SET_GLOBAL_BIT_FLAG(250);
		CMND_SET_GLOBAL_BIT_FLAG(1353);
		CMND_SOCCER_BATTLE("mf04b01", "btl0004", {});
		SetDrawAndPause(true);
	}

};
ev42034000_30 <- function ()
{
	GameOver();
};
ev42034000_40 <- function ()
{
	CMND_SET_GLOBAL_BIT_FLAG(1574);
	CMND_SET_GLOBAL_BIT_FLAG(1652);
	CMND_SET_GLOBAL_BIT_FLAG(1564);
	CMND_SET_GLOBAL_BIT_FLAG(1567);
	local hMapSnd = CMND_SND_GET_BGM_SNDID();
	CMND_SND_CLOSE(hMapSnd);
	StartBrightFade(SCREEN_A, -1.0, EV_FADE_SLOW);

	while (CMND_SND_IS_PLAYING(hMapSnd))
	{
		suspend();
	}

	local hEvSnd = CMND_SND_OPEN_BGM("M_14");

	while (CMND_SND_IS_LOADING(hEvSnd))
	{
		suspend();
	}

	local hEvSe = CMND_SND_OPEN_EVENT("evt_050");

	while (CMND_SND_IS_LOADING(hEvSe))
	{
		suspend();
	}

	local hCam = CMND_GET_ACT_CAMERA();
	CamCtrlInit(hCam);
	CamCtrlSetPosRef(hCam, [
		66.199997,
		61.700001,
		97.599998,
		-3.0999999,
		-4.1999998,
		68.199997
	]);
	local hTenmaL = CMND_GET_CHARA_HANDLE(GET_HANDLE_TYPE_CTRL_PC);
	local hShinsukeL = CreateEvLowMdlForNumberNoBustup("\x0082\x00b5\x0082\x00f1\x0082\x00b7\x0082\x00afL", 5, 1);
	local hShindouL = CreateEvLowMdlForNumber("\x0082\x00b5\x0082\x00f1\x0082\x00c7\x0082\x00a4L", 9, 1);
	local hSangokuL = CreateEvLowMdlForNumber("\x0082\x00b3\x0082\x00f1\x0082\x00b2\x0082\x00adL", 1, 1, true, true);
	local hHayamiL = CreateEvLowMdlForNumber("\x0082\x00cd\x0082\x00e2\x0082\x00ddL", 7, 1);
	local hKuramaL = CreateEvLowMdlForNumber("\x0082\x00ad\x0082\x00e7\x0082\x00dcL", 11, 1);
	local hTsurugiL = CreateEvLowMdlForNumber("\x0082\x00c2\x0082\x00e9\x0082\x00acL", 10, 903);
	local hAoiL = CreateEvLowMdlForNumberNoBustup("\x0082\x00a0\x0082\x00a8\x0082\x00a2L", 36, 904);
	local hEndouL = CreateEvLowMdlForCharaNo_NPCOnly("\x0082\x00a6\x0082\x00f1\x0082\x00c7\x0082\x00a4L", 1);
	CMND_LOAD_MOTION(hShindouL, "data/chr/motion/rpg/mot_uz_event01.xc");
	WaitLoading(hShinsukeL);
	WaitLoading(hShindouL);
	WaitLoading(hSangokuL);
	WaitLoading(hHayamiL);
	WaitLoading(hKuramaL);
	WaitLoading(hTsurugiL);
	WaitLoading(hAoiL);
	WaitLoading(hEndouL);
	SetCharaPosAndMotName(hTenmaL, [
		-78.897003,
		0.26199999,
		20.525,
		148
	], "\x0097\x00a7\x0082\x00bf01");
	SetCharaPosAndMotName(hShinsukeL, [
		-68.338997,
		0.26199999,
		5.9809999,
		-45
	], "\x0097\x00a7\x0082\x00bf01");
	SetCharaPosAndMotName(hShindouL, [
		0.72299999,
		0.26199999,
		66.001999,
		190
	], "\x0090[\x008c\x00c4\x008bz01");
	SetCharaPosAndMotName(hSangokuL, [
		-7.1220002,
		0.26199999,
		69.233002,
		120
	], "\x0097\x00a7\x0082\x00bf01");
	SetCharaPosAndMotName(hHayamiL, [
		46.599998,
		0.60000002,
		-20.1,
		55
	], "\x0094\x00df\x0082\x00b5\x0082\x00de03");
	SetCharaPosAndMotName(hKuramaL, [
		57.5,
		0.60000002,
		-26.5,
		15
	], "\x0094\x00df\x0082\x00b5\x0082\x00de01");
	SetCharaPosAndMotName(hTsurugiL, [
		-89.345001,
		0.43399999,
		141.589,
		180
	], "\x0097\x00a7\x0082\x00bf01");
	SetCharaPosAndMotName(hAoiL, [
		-99.003998,
		0.285,
		11.742,
		90
	], "\x0094\x008f\x008e\x00e802");
	SetCharaPosAndMotName(hEndouL, [
		-117.14,
		0.38999999,
		58.456001,
		73
	], "\x0097\x00a7\x0082\x00bf06");
	CMND_SET_ENABLE(hShinsukeL, true);
	CMND_SET_ENABLE(hShindouL, true);
	CMND_SET_ENABLE(hSangokuL, true);
	CMND_SET_ENABLE(hHayamiL, true);
	CMND_SET_ENABLE(hKuramaL, true);
	CMND_SET_ENABLE(hTsurugiL, true);
	CMND_SET_ENABLE(hAoiL, true);
	CMND_SET_ENABLE(hEndouL, true);
	local hTenmaImg = CreateBustup(hTenmaL, "\x0082\x00c4\x0082\x00f1\x0082\x00dc\x008a\x00e7");
	WaitLoading(hTenmaImg);
	SetDrawAndPause(false);
	CMND_SND_PLAY(hEvSnd);
	CMND_SND_PLAY(hEvSe);
	StartBrightFade(SCREEN_AB, 0.0, 60);

	while (CMND_IS_BRIGHT_FADE(SCREEN_AB))
	{
		suspend();
	}

	CMND_MESWIN_LOCK();
	CMND_SET_MOTION(hSangokuL, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b02");
	CreateSpeech("ev40000");
	CMND_MESWIN_UNLOCK();
	CMND_SET_MOTION(hShindouL, "\x008e\x00f1\x0082\x00f0\x0090U\x0082\x00e901");
	WaitFrame(60);
	CMND_CHR_TURN_TRG(hShindouL, 0, -80, 30, 1);
	WaitFrame(30);
	CMND_SET_MOTION(hShindouL, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b01");
	CMND_MESWIN_LOCK();
	CreateSpeech("ev40100");
	CMND_MESWIN_UNLOCK();
	WaitFrame(40);
	CMND_MESWIN_LOCK();
	CMND_SET_MOTION(hSangokuL, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b01");
	CreateSpeech("ev40200");
	CMND_MESWIN_UNLOCK();
	CMND_SET_LOOK_AT(hShindouL, 2, -19.649, 5.3000002, 52.175999);
	CMND_MESWIN_LOCK();
	CreateSpeech("ev40300");
	CMND_MESWIN_UNLOCK();
	WaitFrame(60);
	CMND_MESWIN_LOCK();
	CMND_SET_MOTION(hSangokuL, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b01");
	CreateSpeech("ev40400");
	CMND_MESWIN_UNLOCK();
	CMND_CHR_TURN_AUTO_TRG(hSangokuL, 0, 190);

	while (CMND_CHR_POS_VAL_IS_MOVING(hSangokuL))
	{
		suspend();
	}

	WaitFrame(30);
	CMND_SET_LOOK_AT(hShindouL, 2, -40.599998, 5.3000002, 10.567);
	WaitFrame(60);
	hEvSe = CMND_SND_OPEN_EVENT("evt_050");

	while (CMND_SND_IS_LOADING(hEvSe))
	{
		suspend();
	}

	CMND_SND_PLAY(hEvSe);
	CamCtrlSetPosRef(hCam, [
		-26.700001,
		49.400002,
		78.0,
		-84.800003,
		-3.0999999,
		9.8999996
	]);
	CMND_CHR_TURN_TRG(hShindouL, 0, -170, 1, 1);
	CMND_SET_MOTION(hShindouL, "\x0097\x00a7\x0082\x00bf01");
	CMND_SET_MOTION(hTenmaL, "\x008a\x00ec\x0082\x00d101");
	WaitFrame(20);
	CMND_SET_MOTION(hShinsukeL, "\x008a\x00ec\x0082\x00d101");
	CMND_MESWIN_LOCK();
	CreateSpeech("ev40500");
	CMND_MESWIN_UNLOCK();
	CamCtrlSetPosRef(hCam, [
		66.199997,
		61.700001,
		97.599998,
		-3.0999999,
		-4.1999998,
		68.199997
	]);
	WaitFrame(60);
	CMND_MESWIN_LOCK();
	CMND_SET_MOTION(hSangokuL, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b01");
	CreateSpeech("ev40600");
	CMND_SET_MOTION(hSangokuL, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b02");
	CreateSpeech("ev40700");
	CMND_SET_MOTION(hShindouL, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b01");
	CreateSpeech("ev40800");
	CMND_MESWIN_UNLOCK();
	WaitFrame(60);
	CamCtrlSetPosRef(hCam, [
		-82.699997,
		24.0,
		89.400002,
		-130.39999,
		-1.8,
		42.400002
	]);
	WaitFrame(40);
	CreateSpeech("ev40900");
	WaitFrame(120);
	CamCtrlSetPosRef(hCam, [
		-57.099998,
		40.700001,
		194.60001,
		-99.5,
		1.0,
		111.2
	]);
	WaitFrame(60);
	CMND_MESWIN_LOCK();
	CreateSpeech("ev41000");
	CMND_MESWIN_UNLOCK();
	CMND_CHR_TURN_AUTO_TRG(hTsurugiL, 0, -110);

	while (CMND_CHR_POS_VAL_IS_MOVING(hTsurugiL))
	{
		suspend();
	}

	CMND_CHR_POS_VAL_TRG(hTsurugiL, [
		-127.698,
		0.46900001,
		163.96201
	], 999, 0, EV_MINI_CHARA_MOVE_SPEED_WALK);
	WaitFrame(40);
	StartBrightFade(SCREEN_A, -1.0, 30);
	CMND_SET_MOTION(hTenmaL, "\x0097\x00a7\x0082\x00bf01");
	CMND_SET_MOTION(hShinsukeL, "\x0097\x00a7\x0082\x00bf01");
	CMND_SET_MOTION(hTsurugiL, "\x0097\x00a7\x0082\x00bf01");
	CamCtrlSetPosRef(hCam, [
		96.599998,
		57.400002,
		46.599998,
		53.0,
		-0.69999999,
		-22.1
	]);
	WaitFrame(30);
	StartBrightFade(SCREEN_A, 0.0, 30);
	CMND_MESWIN_LOCK();
	CMND_SET_MOTION(hKuramaL, "\x0094\x00df\x0082\x00b5\x0082\x00de01\x0089\x00ef\x0098b01");
	CreateSpeech("ev41100");
	CMND_SET_ICON_TO_CHARA(hHayamiL, "\x008d\x00ac\x0097\x009001");
	CreateSpeech("ev41200");
	CMND_MESWIN_UNLOCK();
	WaitFrame(60);
	hEvSnd = CMND_SND_GET_BGM_SNDID();
	CMND_SND_CLOSE(hEvSnd, 60);
	StartBrightFade(SCREEN_A, -1.0, 60);
	SetExitRpgCamera();
	CamCtrlExit();
	SetDrawAndPause(true);
	CMND_DELETE_CHARA(hShinsukeL);
	CMND_DELETE_CHARA(hShindouL);
	CMND_DELETE_CHARA(hSangokuL);
	CMND_DELETE_CHARA(hHayamiL);
	CMND_DELETE_CHARA(hKuramaL);
	CMND_DELETE_CHARA(hTsurugiL);
	CMND_DELETE_CHARA(hAoiL);
	CMND_DELETE_CHARA(hEndouL);

	CMND_SET_GLOBAL_BIT_FLAG(1330);
	CMND_MAP_BGM_OFF();
	ReserveMapJump("mr20b03d", [
		0,
		0,
		0,
		0
	], true);

};
ev42034000_50 <- function ()
{
	local hMapSnd = CMND_SND_GET_BGM_SNDID();
	CMND_SND_CLOSE(hMapSnd);

	while (CMND_SND_IS_PLAYING(hMapSnd))
	{
		suspend();
	}

	local hCam = CMND_GET_ACT_CAMERA();
	CamCtrlInit(hCam);
	CamCtrlSetPosRef(hCam, [
		-87.699997,
		34.700001,
		64.699997,
		-64.300003,
		-3.5,
		-57.299999
	]);
	local hTenmaL = CMND_GET_CHARA_HANDLE(GET_HANDLE_TYPE_CTRL_PC);
	local hShuL = CreateEvLowMdlForNumber("\x0083V\x0083\x0085\x0083EL", 370, 18);
	local hTorisanL = CMND_CREATE_CHARA(3, "\x0082\x00c6\x0082\x00e8\x0082\x00b3\x0082\x00f1L", "data/chr/model/rpg/npc/ca0011m.xc", "dmy");
	SetCharaPosAndMotName(hTenmaL, [
		120.2,
		30.299999,
		-255.7,
		-96
	], "\x0097\x00a7\x0082\x00bf01");
	SetCharaPosAndMotName(hShuL, [
		-64.300003,
		-7.0,
		-57.299999,
		0
	], "\x0097\x00a7\x0082\x00bf01");
	SetCharaPosAndMotName(hTorisanL, [
		-60.299999,
		-7.0,
		-52.299999,
		-180
	], "\x0097\x00a7\x0082\x00bf01");
	WaitLoading(hShuL);
	WaitLoading(hTorisanL);
	CMND_SET_ENABLE(hTenmaL, false);
	CMND_SET_ENABLE(hShuL, true);
	CMND_SET_ENABLE(hTorisanL, true);
	SetDrawAndPause(false);
	local hShuH = CreateEvHiMdlForNumber("\x0083V\x0083\x0085\x0083EH", 370, 18);
	WaitFrame(60);
	StartBrightFade(SCREEN_AB, 0.0, 60);
	WaitFrame(60);
	StartStandEvent();
	SetHiMdlPosAndMotID(hShuH, EV_CHARA_POS_LEFT, [
		31,
		1,
		1
	], "cp0370");
	StandEventCharaFadeWait(hShuH, 1.0);
	WaitFrame(10);
	CMND_MESWIN_LOCK();
	CreateSpeechHide("evd100");
	StandEventCharaFadeWait(hShuH, 0.0);
	CMND_MESWIN_UNLOCK();
	EndStandEvent();
	CMND_SET_MOTION(hTorisanL, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b01");
	CreateSpeech("evd200");
	StartStandEvent();
	CMND_MESWIN_LOCK();
	SetHiMdlPosAndMotID(hShuH, EV_CHARA_POS_LEFT, [
		32,
		1,
		1
	], "cp0370");
	StandEventCharaFadeWait(hShuH, 1.0);
	CreateSpeechHide("evd300");
	CreateSpeechHide("evd400");
	CreateSpeechHide("evd500");
	CMND_MESWIN_UNLOCK();
	StandEventCharaFadeWait(hShuH, 0.0);
	EndStandEvent();
	WaitFrame(10);
	StartBrightFade(SCREEN_AB, -1.0, EV_FADE_SLOW);
	CMND_DELETE_CHARA(hShuL);
	CMND_DELETE_CHARA(hTorisanL);
	CMND_DELETE_CHARA(hShuH);
	CMND_SET_ENABLE(hTenmaL, true);
	SetDrawAndPause(true);
	local defBgmID = CMND_SND_GET_DEF_BGMID();
	local hMapSnd = CMND_SND_OPEN_BGM(defBgmID);

	while (CMND_SND_IS_LOADING(hMapSnd))
	{
		suspend();
	}

	CMND_SND_PLAY(hMapSnd);
	StartBrightFade(SCREEN_AB, -1.0, 60);
};
ev42034000_60 <- function ()
{
	local sid = CMND_SND_GET_ENV_SNDID();
	CMND_SND_CLOSE(sid, 15);
	local hMapsnd = CMND_SND_GET_BGM_SNDID();
	CMND_SND_CLOSE(hMapsnd);
	CMND_BRIGHT_FADE_ALL(-1.0, EV_FADE_SLOW);

	while (CMND_IS_BRIGHT_FADE_ALL())
	{
		suspend();
	}


	while (CMND_SND_IS_PLAYING())
	{
		suspend();
	}

	PlayTrailer(4, 3);
	CMND_SET_GLOBAL_BIT_FLAG(249);
	SaveRun(4, "mr01i02", [
		0,
		0,
		0
	]);
	ReserveMapJump("mr01i02", [
		0,
		0,
		0,
		0
	]);
};

