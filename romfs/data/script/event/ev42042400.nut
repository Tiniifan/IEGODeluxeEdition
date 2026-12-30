SPrint("Event \x0090l\x0082\x00cc\x0090\x0094\x0082\x00be\x0082\x00af\x0082\x00cc\x0093\x009a\x0082\x00a6 -- ev42042400");
Event <- function ()
{

	if (!CMND_GET_GLOBAL_BIT_FLAG(326))
	{
		ev42042400_10();
	}
	else
	{

		if (CMND_GET_GLOBAL_BIT_FLAG(326) && !CMND_GET_GLOBAL_BIT_FLAG(1331) && !CMND_GET_GLOBAL_BIT_FLAG(327))
		{
			ev42042400_20();
		}
		else
		{

			if (CMND_GET_GLOBAL_BIT_FLAG(1331) && !CMND_GET_GLOBAL_BIT_FLAG(1332))
			{
				ev42042400_40();
			}
			else
			{

				if (!CMND_GET_GLOBAL_BIT_FLAG(327))
				{
					ev42042400_50();
				}
				else
				{
					ev42042400_30();
				}
			}
		}
	}

};
ev42042400_10 <- function ()
{
	StartBrightFade(SCREEN_A, -1.0, EV_FADE_SLOW);
	local hMapSnd = CMND_SND_GET_BGM_SNDID();
	CMND_SND_STOP(hMapSnd, 30);

	while (CMND_SND_IS_PLAYING(hMapSnd))
	{
		suspend();
	}

	local hEvSnd = CMND_SND_OPEN_BGM("M_18");

	while (CMND_SND_IS_LOADING(hEvSnd))
	{
		suspend();
	}

	SetDrawAndPause(false);
	local hCam1 = CMND_GET_ACT_CAMERA();
	CamCtrlInit(hCam1);
	CamCtrlSetPosRef(hCam1, [
		-123.9,
		60.900002,
		-49.0,
		-87.599998,
		0.69999999,
		-115.0
	]);
	local hSasukeAL = CMND_GET_CHARA_HANDLE(GET_HANDLE_TYPE_NPC, "evc0001");
	local hTenmaL = CMND_GET_CHARA_HANDLE(GET_HANDLE_TYPE_CTRL_PC);
	local hAkiL = CreateEvLowMdlForCharaNo_NPCOnly("\x0082\x00a0\x0082\x00abL", 6);
	local hSasukeBL = CreateEvLowMdlForCharaNo_Animal("\x0082\x00b3\x0082\x00b7\x0082\x00afL", 35, false, 2);
	CMND_SET_SHADOW_BONE(hSasukeBL, "c_c1", true, 0.40000001);
	CMND_SET_SHADOW_SCALE(hSasukeBL, 1.0, 1.0, 2.3);
	SetCharaPosAndMotName(hSasukeAL, [
		-96.099998,
		0.0,
		-119.9,
		57
	], "\x0097\x00a7\x0082\x00bf02");
	SetCharaPosAndMotName(hSasukeBL, [
		-96.099998,
		0.0,
		-119.9,
		57
	], "\x0097\x00a7\x0082\x00bf02");
	SetCharaPosAndMotName(hTenmaL, [
		-85.0,
		0.0,
		-112.0,
		-123
	], "\x0097\x00a7\x0082\x00bf01");
	SetCharaPosAndMotName(hAkiL, [
		-85.0,
		3.5,
		-199.0,
		0
	], "\x0095\x00e0\x0082\x00ab\x0091O07");
	CMND_SET_ENABLE(hSasukeAL, false);
	CMND_SET_ENABLE(hSasukeBL, true);
	CMND_SET_ENABLE(hTenmaL, true);
	CMND_SET_ENABLE(hAkiL, false);
	local hTenmaImg = CreateBustup(hTenmaL, "\x0082\x00c4\x0082\x00f1\x0082\x00dc\x008a\x00e7");
	WaitLoading(hTenmaImg);
	local hSasukeImg = CreateBustup(hSasukeBL, "\x0083T\x0083X\x0083P\x008a\x00e7");
	WaitLoading(hSasukeImg);
	WaitLoading(hSasukeAL);
	WaitLoading(hSasukeBL);
	WaitLoading(hTenmaL);
	WaitLoading(hAkiL);
	CMND_SND_PLAY(hEvSnd);
	StartBrightFade(SCREEN_AB, 0.0, EV_FADE_SLOW);
	WaitFrame(30);
	CMND_MESWIN_LOCK();
	CMND_SET_MOTION(hTenmaL, "\x0083\x0084\x0083\x0093\x0083L\x0081[\x008d\x00c0\x0082\x00e801");
	CreateSpeech("ev100");
	CMND_SET_MOTION(hSasukeBL, "\x0097\x00a7\x0082\x00bf02\x0089\x00ef\x0098b02");
	CreateSpeech("ev200");

	while (!CMND_CHR_MTN_IS_END(hSasukeBL))
	{
		suspend();
	}

	CMND_MESWIN_UNLOCK();
	WaitFrame(60);
	CMND_MESWIN_LOCK();
	CMND_SET_MOTION(hTenmaL, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b02");
	CreateSpeech("ev300");
	CMND_SET_MOTION(hTenmaL, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b04");
	CreateSpeech("ev400");
	CreateSpeech("ev500");
	CMND_MESWIN_UNLOCK();
	CMND_SET_ENABLE(hAkiL, true);
	CMND_CHR_POS_VAL_TRG(hAkiL, [
		-85.0,
		0.0,
		-130.0,
		0
	], 999, 0, EV_MINI_CHARA_MOVE_SPEED_WALK, 7);
	CMND_SET_MOTION(hTenmaL, "\x0090U\x0082\x00e8\x008c\x00fc\x0082\x00ab\x0089E11");
	CMND_CHR_TURN_AUTO_TRG(hTenmaL, 0, 180);
	CMND_SET_MOTION(hSasukeBL, "\x0090U\x0082\x00e8\x008c\x00fc\x0082\x00ab\x008d\x00b601");
	CMND_CHR_TURN_TRG(hSasukeBL, 0, 160, 60, 0);

	while (CMND_CHR_POS_VAL_IS_MOVING(hTenmaL))
	{
		suspend();
	}


	while (CMND_CHR_POS_VAL_IS_MOVING(hSasukeBL))
	{
		suspend();
	}


	while (CMND_CHR_POS_VAL_IS_MOVING(hAkiL))
	{
		suspend();
	}

	CMND_SET_MOTION(hAkiL, "\x0097\x00a7\x0082\x00bf07");
	CMND_MESWIN_LOCK();
	CMND_SET_MOTION(hTenmaL, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b02");
	CreateSpeech("ev600");
	CMND_SET_MOTION(hAkiL, "\x0097\x00a7\x0082\x00bf07\x0089\x00ef\x0098b02");
	CreateSpeech("ev700");
	CMND_SET_MOTION(hSasukeBL, "\x0097\x00a7\x0082\x00bf01\x0093\x00fc");
	CMND_SET_MOTION(hAkiL, "\x0097\x00a7\x0082\x00bf07\x0089\x00ef\x0098b01");
	CreateSpeech("ev800");
	CMND_SET_MOTION(hAkiL, "\x0097\x00a7\x0082\x00bf07\x0089\x00ef\x0098b01");
	CreateSpeech("ev900");
	CMND_SET_MOTION(hAkiL, "\x0097\x00a7\x0082\x00bf07\x0089\x00ef\x0098b01");
	CreateSpeech("ev1000");
	CreateSpeech("ev1100");
	CMND_SET_MOTION(hAkiL, "\x0090U\x0082\x00e8\x008c\x00fc\x0082\x00ab\x008d\x00b671");
	CMND_CHR_TURN_AUTO_TRG(hAkiL, hTenmaL, 0, 7);

	while (CMND_CHR_POS_VAL_IS_MOVING(hAkiL))
	{
		suspend();
	}

	CMND_SET_MOTION(hAkiL, "\x0097\x00a7\x0082\x00bf07\x0089\x00ef\x0098b03");
	CreateSpeech("ev1200");
	CMND_SET_MOTION(hAkiL, "\x0097\x00a7\x0082\x00bf07\x0089\x00ef\x0098b02");
	CreateSpeech("ev1300");
	CMND_SET_MOTION(hTenmaL, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b04");
	CreateSpeech("ev1400");
	CMND_SET_MOTION(hTenmaL, "\x008c\x00a9\x008f\x00e3\x0082\x00b0\x0082\x00e901");
	CreateSpeech("ev1500");
	CMND_MESWIN_UNLOCK();
	CMND_SND_CLOSE(hEvSnd, 30);
	StartBrightFade(SCREEN_AB, -1.0, 60);
	CamCtrlExit();
	CMND_DELETE_CHARA(hSasukeAL);
	CMND_DELETE_CHARA(hSasukeBL);
	CMND_DELETE_CHARA(hAkiL);
	CMND_DELETE_CHARA(hTenmaL);
	CMND_CREATE_MANIP_CHARA(0, 902);
	CMND_SET_GLOBAL_BIT_FLAG(326);
	CMND_MAP_BGM_OFF();
	ReserveMapJump("mr02i52", [
		0,
		0,
		0,
		0
	], true);
};
ev42042400_20 <- function ()
{
	SetDrawAndPause(false);
	local hMapSnd = CMND_SND_GET_BGM_SNDID();
	CMND_SND_CLOSE(hMapSnd);

	while (CMND_SND_IS_PLAYING(hMapSnd))
	{
		suspend();
	}

	local hEvSnd = CMND_SND_OPEN_BGM("M_21");

	while (CMND_SND_IS_LOADING(hEvSnd))
	{
		suspend();
	}

	local hCam2 = CMND_GET_ACT_CAMERA();
	CamCtrlInit(hCam2);
	CamCtrlSetPosRef(hCam2, [
		156.89999,
		46.299999,
		54.0,
		117.8,
		6.0999999,
		-9.8000002
	]);
	local hTenmaL = CMND_GET_CHARA_HANDLE(GET_HANDLE_TYPE_CTRL_PC);
	local hTsurugiL = CreateEvLowMdlForNumber("\x0082\x00c2\x0082\x00e9\x0082\x00acL", 10, 903);
	local hYuuichiL = CreateEvLowMdlForCharaNo_Animal("\x0082\x00e4\x0082\x00a4\x0082\x00a2\x0082\x00bfL", 19);
	local hKurokiL = CreateEvLowMdlForCharaNo_NPCOnly("\x0082\x00ad\x0082\x00eb\x0082\x00abL", 24);
	SetCharaPosAndMotName(hTsurugiL, [
		90,
		0.30000001,
		-10.0,
		90
	], "\x0097\x00a7\x0082\x00bf20");
	SetCharaPosAndMotName(hYuuichiL, [
		105.0,
		0.30000001,
		50.0,
		45
	], "\x0097\x00a7\x0082\x00bf01");
	CMND_SET_ENABLE(hTenmaL, false);
	CMND_SET_ENABLE(hTsurugiL, true);
	CMND_SET_ENABLE(hYuuichiL, true);
	CMND_SET_ENABLE(hKurokiL, false);
	WaitLoading(hTsurugiL);
	WaitLoading(hYuuichiL);
	WaitLoading(hKurokiL);
	local hKurokiImg = CreateBustup(hKurokiL, "\x0082\x00ad\x0082\x00eb\x0082\x00ab\x008a\x00e7");
	WaitLoading(hKurokiImg);
	local hImg = CMND_LOAD_IMAGE("\x008d\x0095\x0083o\x0083b\x0083N", "data/img/bbg01.xi");
	WaitLoading(hImg);
	CMND_SND_PLAY(hEvSnd);
	local FadeProc = function ()
	{
		WaitFrame(1);
		StartBrightFade(SCREEN_AB, 0.0, 60);
	};
	local TextProc = function ()
	{
		WaitFrame(120);
		CreateSpeech("ev1600");
	};
	local TsurugiProc = function () : ( hTsurugiL )
	{
		WaitFrame(1);
		CMND_CHR_POS_VAL_TRG(hTsurugiL, [
			120.0,
			0.30000001,
			-10.0,
			90
		], 999, 0, EV_MINI_CHARA_MOVE_SPEED_WALK, 20);

		while (CMND_CHR_POS_VAL_IS_MOVING(hTsurugiL))
		{
			suspend();
		}

		CMND_SET_MOTION(hTsurugiL, "\x0090U\x0082\x00e8\x008c\x00fc\x0082\x00ab\x0089E20");
		CMND_CHR_TURN_AUTO_TRG(hTsurugiL, 0, 0, 20);

		while (CMND_CHR_POS_VAL_IS_MOVING(hTsurugiL))
		{
			suspend();
		}

	};
	InitChildThread(3);
	AddChildThread(FadeProc);
	AddChildThread(TextProc);
	AddChildThread(TsurugiProc);
	RunChildThread();
	CMND_SET_ICON_TO_CHARA(hTsurugiL, "\x0083r\x0083b\x0083N\x0083\x008a01");
	CMND_SET_MOTION(hTsurugiL, "\x008b\x00c1\x0082\x00ad05\x0093\x00fc");

	while (!CMND_CHR_MTN_IS_END(hTsurugiL))
	{
		suspend();
	}

	CamCtrlExit();
	CMND_SET_ENABLE(hTsurugiL, false);
	SetCharaPosAndMotName(hYuuichiL, [
		105.0,
		0.30000001,
		35.0,
		45
	], "\x0097\x00a7\x0082\x00bf01");
	local hCam3 = CMND_GET_ACT_CAMERA();
	CamCtrlInit(hCam3);
	CamCtrlSetPosRef(hCam3, [
		137.60001,
		58.400002,
		-22.700001,
		112.1,
		3.2,
		37.400002
	]);
	CMND_SET_MOTION(hYuuichiL, "\x0095\x00e0\x0082\x00ab01");
	EvLowMdlMove(hYuuichiL, [
		110.0,
		0.30000001,
		40.0,
		45
	], 20);
	WaitEvLowMdlMoving(hYuuichiL);
	CMND_SET_MOTION(hYuuichiL, "\x0097\x00a7\x0082\x00bf01");
	CMND_SET_MOTION(hYuuichiL, "\x0095\x00e0\x0082\x00ab01");
	EvLowMdlMove(hYuuichiL, [
		113.0,
		0.30000001,
		43.0,
		45
	], 50);
	WaitEvLowMdlMoving(hYuuichiL);
	CMND_SET_MOTION(hYuuichiL, "\x0097\x00a7\x0082\x00bf01");
	CMND_SET_MOTION(hYuuichiL, "\x0095\x00e0\x0082\x00ab01");
	EvLowMdlMove(hYuuichiL, [
		115.0,
		0.30000001,
		45.0,
		45
	], 20);
	WaitEvLowMdlMoving(hYuuichiL);
	CMND_SET_MOTION(hYuuichiL, "\x0097\x00a7\x0082\x00bf01");
	CMND_SET_MOTION(hYuuichiL, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b03");
	CreateSpeech("ev1700");
	CMND_SET_MOTION(hYuuichiL, "\x0095\x00e0\x0082\x00ab01");
	EvLowMdlMove(hYuuichiL, [
		117.0,
		0.30000001,
		47.0,
		45
	], 50);
	WaitEvLowMdlMoving(hYuuichiL);
	CMND_SET_MOTION(hYuuichiL, "\x0097\x00a7\x0082\x00bf01");
	CMND_SET_MOTION(hYuuichiL, "\x0095\x00e0\x0082\x00ab01");
	EvLowMdlMove(hYuuichiL, [
		120.0,
		0.30000001,
		50.0,
		45
	], 20);
	WaitEvLowMdlMoving(hYuuichiL);
	CMND_SET_MOTION(hYuuichiL, "\x0097\x00a7\x0082\x00bf01");
	CMND_SET_MOTION(hYuuichiL, "\x0095\x00e0\x0082\x00ab01");
	EvLowMdlMove(hYuuichiL, [
		125.0,
		0.30000001,
		55.0,
		45
	], 50);
	WaitEvLowMdlMoving(hYuuichiL);
	CMND_SET_MOTION(hYuuichiL, "\x0097\x00a7\x0082\x00bf01");
	CMND_SET_MOTION(hYuuichiL, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b03");
	CreateSpeech("ev1800");
	CMND_SET_MOTION(hYuuichiL, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b01");
	CreateSpeech("ev1900");
	CMND_SET_MOTION(hYuuichiL, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b02");
	CreateSpeech("ev2000");
	CamCtrlExit();
	local hCam4 = CMND_GET_ACT_CAMERA();
	CamCtrlInit(hCam4);
	CamCtrlSetPosRef(hCam4, [
		156.89999,
		46.299999,
		54.0,
		117.8,
		6.0999999,
		-9.8000002
	]);
	CMND_SET_ENABLE(hTsurugiL, true);
	CMND_SET_MOTION(hTsurugiL, "\x0094\x00df\x0082\x00b5\x0082\x00de01");
	CreateSpeech("ev2100");
	local hEvSe = CMND_SND_OPEN_EVENT("evt_021");

	while (CMND_SND_IS_LOADING(hEvSe))
	{
		suspend();
	}

	CMND_SND_PLAY(hEvSe);
	StartBrightFade(SCREEN_A, 1.0, 10);
	CMND_SET_ENABLE(hImg, true);
	StartBrightFade(SCREEN_A, 0.0, 15);
	CMND_SET_ENABLE(hKurokiImg, true);
	CreateSpeech("ev2200");
	CMND_SET_ENABLE(hKurokiImg, false);
	StartBrightFade(SCREEN_A, 1.0, 10);
	CMND_DELETE_IMAGE(hImg);
	StartBrightFade(SCREEN_A, 0.0, 15);
	CMND_SET_MOTION(hTsurugiL, "\x008ev\x0082\x00a2\x0082\x00c2\x0082\x00ad01\x0093\x00fc");
	CreateSpeech("ev2300");
	CamCtrlExit();
	SetCharaPosAndMotName(hTsurugiL, [
		120,
		0.30000001,
		5.0,
		0
	], "\x0097\x00a7\x0082\x00bf01");
	SetCharaPosAndMotName(hYuuichiL, [
		122,
		0.30000001,
		72.102997,
		180
	], "\x0097\x00a7\x0082\x00bf01");
	CMND_DELETE_CHARA(hKurokiL);
	CMND_DELETE_IMAGE(hKurokiImg);
	local hCam5 = CMND_GET_ACT_CAMERA();
	CamCtrlInit(hCam5);
	CamCtrlSetPosRef(hCam5, [
		143.89999,
		53.5,
		92.300003,
		115.8,
		-4.6999998,
		22.5
	]);
	local YuuichiProc = function () : ( hYuuichiL, hTsurugiL )
	{
		WaitFrame(1);
		CMND_SET_MOTION(hYuuichiL, "\x0095\x00e0\x0082\x00ab01");
		EvLowMdlMove(hYuuichiL, [
			122.0,
			0.30000001,
			45.0
		], 100);
		WaitEvLowMdlMoving(hYuuichiL);
		CMND_SET_MOTION(hYuuichiL, "\x0097\x00a7\x0082\x00bf01");
		CMND_SET_MOTION(hYuuichiL, "\x0095\x00e0\x0082\x00ab01");
		CMND_CHR_TURN_AUTO_TRG(hYuuichiL, hTsurugiL, 0);

		while (CMND_CHR_POS_VAL_IS_MOVING(hYuuichiL))
		{
			suspend();
		}

		CMND_SET_MOTION(hYuuichiL, "\x0097\x00a7\x0082\x00bf01");
	};
	local TextProc = function ()
	{
		WaitFrame(30);
		CreateSpeech("ev2400");
	};
	InitChildThread(2);
	AddChildThread(YuuichiProc);
	AddChildThread(TextProc);
	RunChildThread();
	CMND_CHR_POS_VAL_TRG(hTsurugiL, [
		120.0,
		0.30000001,
		32.0,
		0
	], 999, 0, EV_MINI_CHARA_MOVE_SPEED_WALK, 20);

	while (CMND_CHR_POS_VAL_IS_MOVING(hTsurugiL))
	{
		suspend();
	}

	CMND_SET_MOTION(hTsurugiL, "\x0090U\x0082\x00e8\x008c\x00fc\x0082\x00ab\x008d\x00b620");
	CMND_CHR_TURN_AUTO_TRG(hTsurugiL, hYuuichiL, 0, 20);

	while (CMND_CHR_POS_VAL_IS_MOVING(hTsurugiL))
	{
		suspend();
	}

	CMND_MESWIN_LOCK();
	CMND_SET_MOTION(hTsurugiL, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b01");
	CreateSpeech("ev2500");
	CMND_SET_MOTION(hYuuichiL, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b02");
	CreateSpeech("ev2600");
	CMND_MESWIN_UNLOCK();
	CMND_SET_MOTION(hTsurugiL, "\x0090U\x0082\x00e8\x008c\x00fc\x0082\x00ab\x008d\x00b620");
	CMND_CHR_TURN_AUTO_TRG(hTsurugiL, 0, 180, 20);

	while (CMND_CHR_POS_VAL_IS_MOVING(hTsurugiL))
	{
		suspend();
	}

	CMND_CHR_POS_VAL_TRG(hTsurugiL, [
		120.0,
		0.30000001,
		-10.0,
		180
	], 999, 0, EV_MINI_CHARA_MOVE_SPEED_WALK, 20);
	WaitFrame(30);
	CMND_SND_CLOSE(hEvSnd, 60);
	WaitFrame(30);
	StartBrightFade(SCREEN_AB, -1.0, 60);

	while (CMND_SND_IS_PLAYING(hEvSnd))
	{
		suspend();
	}

	CamCtrlExit();
	CMND_SET_ENABLE(hTenmaL, true);
	CMND_DELETE_CHARA(hTsurugiL);
	CMND_DELETE_CHARA(hYuuichiL);

	CMND_SET_GLOBAL_BIT_FLAG(1331);
	CMND_MAP_BGM_OFF();
	ReserveMapJump("mr20b03d", [
		0,
		0,
		0,
		0
	], true);

};
ev42042400_40 <- function ()
{
	local hMapSnd = CMND_SND_GET_BGM_SNDID();
	CMND_SND_CLOSE(hMapSnd);

	while (CMND_SND_IS_PLAYING(hMapSnd))
	{
		suspend();
	}

	local hEvSnd = CMND_SND_OPEN_BGM("M_92");

	while (CMND_SND_IS_LOADING(hEvSnd))
	{
		suspend();
	}

	local hCam = CMND_GET_ACT_CAMERA();
	CamCtrlInit(hCam);
	CamCtrlSetPosRef(hCam, [
		-80.099998,
		89.099998,
		75.599998,
		-68.900002,
		-3.9000001,
		-14.9
	]);
	local hTenmaL = CMND_GET_CHARA_HANDLE(GET_HANDLE_TYPE_CTRL_PC);
	local hShuL = CreateEvLowMdlForNumber("\x0083V\x0083\x0085\x0083EL", 370, 922);
	local hInu1L = CreateEvLowMdlForCharaNo_Animal("\x0082\x00a2\x0082\x00ca\x0082PL", 1, true);
	local hInu2L = CreateEvLowMdlForCharaNo_Animal("\x0082\x00a2\x0082\x00ca\x0082QL", 10, true);
	local hBallL = CreateEvLowMdlBall("\x0083{\x0081[\x0083\x008b1");
	CMND_LOAD_MOTION(hTenmaL, "data/chr/motion/rpg/mot_uz_event01.xc");
	CMND_LOAD_MOTION(hShuL, "data/chr/motion/rpg/mot_uz_game01.xc");
	WaitLoading(hTenmaL);
	WaitLoading(hShuL);
	WaitLoading(hInu1L);
	WaitLoading(hInu2L);
	WaitLoading(hBallL);
	SetCharaPosAndMotName(hTenmaL, [
		-65.0,
		0.30000001,
		-10.4,
		-170
	], "\x0097\x00a7\x0082\x00bf01");
	SetCharaPosAndMotName(hShuL, [
		-104.5,
		0.30000001,
		-107.2,
		10
	], "\x0097\x00a7\x0082\x00bf01");
	SetCharaPosAndMotName(hInu1L, [
		-12.7,
		0.30000001,
		-28.299999,
		-120
	], "\x0097\x00a7\x0082\x00bf01");
	SetCharaPosAndMotName(hInu2L, [
		-23.299999,
		0.30000001,
		-30.700001,
		100
	], "\x0097\x00a7\x0082\x00bf01");
	SetCharaPosAndMotName(hBallL, [
		-101.4,
		-2.0,
		-102.2,
		10
	], "\x0097\x00a7\x0082\x00bf");
	CMND_SET_ENABLE(hTenmaL, true);
	CMND_SET_ENABLE(hShuL, true);
	CMND_SET_ENABLE(hInu1L, true);
	CMND_SET_ENABLE(hInu2L, true);
	CMND_SET_ENABLE(hBallL, true);
	CMND_SET_CHARA_SCALE(hInu2L, 0.80000001);
	CMND_SET_ALPHA(hBallL, 0.0);
	local hTenmaImg = CreateBustup(hTenmaL, "\x0082\x00c4\x0082\x00f1\x0082\x00dc\x008a\x00e7");
	WaitLoading(hTenmaImg);
	SetDrawAndPause(false);
	local hShuH = CreateEvHiMdlForNumber("\x0083V\x0083\x0085\x0083EH", 370, 922);
	local hTenmaH = CreateEvHiMdlForManipChara("\x0082\x00c4\x0082\x00f1\x0082\x00dcH");
	StartBrightFade(SCREEN_AB, 0.0, 60);
	WaitFrame(60);
	CMND_SET_MOTION(hTenmaL, "\x008c\x00a9\x0093n\x0082\x00b701");
	WaitFrame(90);
	CreateSpeech("ev4100");
	CreateSpeech("ev4200");
	CMND_SET_MOTION(hTenmaL, "\x0097\x00a7\x0082\x00bf01");
	CMND_SET_ICON_TO_CHARA(hTenmaL, "\x0083r\x0083b\x0083N\x0083\x008a01");
	CreateSpeechHide("ev4300");
	CamCtrlMoveTo(hCam, 60, [
		-94.900002,
		102.5,
		85.699997,
		-79.400002,
		-3.9000001,
		-40.799999
	], 3);
	WaitFrame(90);
	StartStandEvent();
	SetHiMdlPosAndMotID(hShuH, EV_CHARA_POS_LEFT, [
		11,
		1,
		1
	], "cp0370");
	SetHiMdlPosAndMotID(hTenmaH, EV_CHARA_POS_RIGHT, [
		11,
		4,
		4
	], "cp0008");
	StandEventCharaFadeWait(hShuH, 1.0);
	WaitFrame(10);
	CMND_SND_PLAY(hEvSnd);
	CMND_MESWIN_LOCK();
	CreateSpeechHide("ev4400");
	StandEventCharaFadeWait(hTenmaH, 1.0);
	CreateSpeech("ev4500", 0, true);
	CreateSpeechHide("ev4600");
	SetHiMdlPosAndMotID(hTenmaH, EV_CHARA_POS_RIGHT, [
		11,
		5,
		5
	], "cp0008");
	CreateSpeech("ev4700", 0, true);
	CreateSpeechHide("ev4800");
	CreateSpeechHide("ev4900");
	SetHiMdlPosAndMotID(hTenmaH, EV_CHARA_POS_RIGHT, [
		11,
		4,
		4
	], "cp0008");
	CreateSpeech("ev5000", 0, true);
	CreateSpeechHide("ev5100");
	CMND_MESWIN_UNLOCK();
	StandEventCharaFadeWait([
		hShuH,
		hTenmaH
	], 0.0);
	EndStandEvent();
	WaitFrame(10);
	local TenmaProc = function () : ( hTenmaL )
	{
		WaitFrame(30);
		CMND_SET_MOTION(hTenmaL, "\x008b\x00c1\x0082\x00ad01");

		while (!CMND_CHR_MTN_IS_END(hTenmaL))
		{
			suspend();
		}

	};
	local ShuProc = function () : ( hShuL, hBallL )
	{
		WaitFrame(1);
		CMND_SET_MOTION(hShuL, "\x0097\x00a7\x0082\x00bf02");
		StandEventCharaFadeWait(hBallL, 1.0, 30);

		while (!CMND_CHR_MTN_IS_END(hShuL))
		{
			suspend();
		}

	};
	InitChildThread(2);
	AddChildThread(TenmaProc);
	AddChildThread(ShuProc);
	RunChildThread();
	CMND_SET_ICON_TO_CHARA(hTenmaL, "\x008a\x00be02");
	CreateSpeech("ev5200");
	StartBrightFade(SCREEN_A, -1.0, EV_FADE_NORMAL);
	CMND_SET_ENABLE(hTenmaL, false);
	CMND_SET_ENABLE(hShuL, false);
	CMND_SET_ENABLE(hInu1L, false);
	CMND_SET_ENABLE(hInu2L, false);
	CMND_SET_ENABLE(hBallL, false);
	local off_bit = CMND_GET_DRAW_OFF_BIT();
	CMND_SET_DRAW_OFF_BIT(off_bit | OFF_RPG);
	CMND_INIT_SKILL_SCRIPT();
	SetChrPrmDetailForSkillScript("ATK", 1, 370, 922, true, false, 922, 0, 0);
	RunSkillScript("vsj0001", "mv20b05", 0, 0, true, false);
	CMND_SET_DRAW_OFF_BIT(off_bit);
	CMND_SET_ENABLE(hTenmaL, true);
	CMND_SET_ENABLE(hShuL, true);
	CMND_SET_ENABLE(hInu1L, true);
	CMND_SET_ENABLE(hInu2L, true);
	CMND_SET_ENABLE(hBallL, true);
	CMND_SET_MOTION(hShuL, "\x0097\x00a7\x0082\x00bf01");
	CMND_BRIGHT_FADE(SCREEN_A, 0.0, EV_FADE_NORMAL);
	EvLowMdlMove(hBallL, [
		-57.599998,
		0.0,
		28.4,
		0
	], 20);
	CMND_SET_MOTION(hTenmaL, "\x0097\x00a7\x0082\x00bf01");
	CMND_CHR_TURN_TRG(hTenmaL, 0, -80, 15, 1, 3.0);

	while (CMND_CHR_POS_VAL_IS_MOVING(hTenmaL))
	{
		suspend();
	}

	CMND_SET_MOTION(hTenmaL, "\x008b\x00c1\x0082\x00ad01");

	while (!CMND_CHR_MTN_IS_END(hTenmaL))
	{
		suspend();
	}

	WaitFrame(60);
	CMND_CHR_TURN_AUTO_TRG(hTenmaL, 0, -170, 1);
	CreateSpeech("ev5300");
	CreateSpeechHide("ev5400");
	local Inu1Proc = function () : ( hInu1L )
	{
		WaitFrame(30);
		CMND_SET_MOTION(hInu1L, "\x0091\x0096\x0082\x00e8\x0091O01");
		CMND_CHR_TURN_TRG(hInu1L, 0, -80, 15, 0, 3.0);
		WaitFrame(10);
		CMND_CHR_POS_VAL_TRG(hInu1L, [
			-33.0,
			-3.4000001,
			-36.599998,
			-80
		], 999, 0, EV_MINI_CHARA_MOVE_SPEED_RUN);

		while (CMND_CHR_POS_VAL_IS_MOVING(hInu1L))
		{
			suspend();
		}

		CMND_SET_MOTION(hInu1L, "\x0097\x00a7\x0082\x00bf01");
	};
	local Inu2Proc = function () : ( hInu2L )
	{
		WaitFrame(1);
		CMND_SET_MOTION(hInu2L, "\x0091\x0096\x0082\x00e8\x0091O01");
		CMND_CHR_TURN_TRG(hInu2L, 0, -80, 15, 0, 3.0);
		WaitFrame(10);
		CMND_CHR_POS_VAL_TRG(hInu2L, [
			-67.800003,
			-7.0,
			-35.599998,
			-80
		], 999, 0, EV_MINI_CHARA_MOVE_SPEED_RUN);

		while (CMND_CHR_POS_VAL_IS_MOVING(hInu2L))
		{
			suspend();
		}

		CMND_SET_MOTION(hInu2L, "\x0097\x00a7\x0082\x00bf01");
	};
	local ShuProc = function () : ( hShuL, hBallL )
	{
		WaitFrame(1);
		CMND_SET_MOTION(hShuL, "\x0097\x00a7\x0082\x00bf02");
		CMND_SET_ALPHA(hBallL, 0.0);
		SetCharaPosAndMotName(hBallL, [
			-101.4,
			-2.0,
			-102.2,
			10
		], "\x0097\x00a7\x0082\x00bf");
		StandEventCharaFadeWait(hBallL, 1.0, 30);
		CMND_SET_MOTION(hShuL, "\x0083p\x0083X\x0091O03\x0093\x00fc", 0, 20);
	};
	local TenmaProc = function () : ( hTenmaL )
	{
		WaitFrame(1);
		CMND_SET_MOTION(hTenmaL, "\x008b\x00c1\x0082\x00ad04", 0, 10);
	};
	InitChildThread(4);
	AddChildThread(Inu1Proc);
	AddChildThread(Inu2Proc);
	AddChildThread(ShuProc);
	AddChildThread(TenmaProc);
	RunChildThread();
	local stp_bit = CMND_GET_PAUSE_BIT();
	CMND_SET_PAUSE_BIT(stp_bit | OFF_EVENT_CHARA);
	CreateSpeech("ev5500");
	local hEvSe = CMND_SND_OPEN_EVENT("evt_100");

	while (CMND_SND_IS_LOADING(hEvSe))
	{
		suspend();
	}

	StartWhiteFadeOut(SCREEN_A, 30);
	CMND_SND_PLAY(hEvSe);
	CMND_SET_MOTION(hShuL, "\x0097\x00a7\x0082\x00bf02");
	SetCharaPosAndMotName(hBallL, [
		-41.599998,
		-4.0,
		-72.300003,
		0.0
	], "\x0097\x00a7\x0082\x00bf");
	SetCharaPosAndMotName(hTenmaL, [
		-63.200001,
		-7.0,
		-50.599998,
		-10
	], "\x0082\x00b1\x0082\x00af\x0082\x00e902");
	CMND_CHR_TURN_AUTO_TRG(hInu2L, hTenmaL, 0, 1);
	CMND_SET_MOTION(hInu2L, "\x0097\x00a7\x0082\x00bf01");
	CreateSpeech("ev5600");
	CMND_SET_PAUSE_BIT(stp_bit);
	StartWhiteFadeIn(SCREEN_A, 30);
	CreateSpeech("ev5700");
	CMND_SET_MOTION(hTenmaL, "\x0082\x00b1\x0082\x00af\x0082\x00e902\x0096\x00df");

	while (!CMND_CHR_MTN_IS_END(hTenmaL))
	{
		suspend();
	}

	CreateSpeech("ev5800");
	CreateSpeechHide("ev5900");
	CMND_CHR_TURN_AUTO_TRG(hTenmaL, hShuL, 0, 1);

	while (CMND_CHR_POS_VAL_IS_MOVING(hTenmaL))
	{
		suspend();
	}

	WaitFrame(30);
	StartStandEvent();
	SetHiMdlPosAndMotID(hShuH, EV_CHARA_POS_LEFT, [
		11,
		1,
		1
	], "cp0370");
	SetHiMdlPosAndMotID(hTenmaH, EV_CHARA_POS_RIGHT, [
		11,
		4,
		5
	], "cp0008");
	StandEventCharaFadeWait(hShuH, 1.0);
	WaitFrame(10);
	CMND_MESWIN_LOCK();
	CreateSpeechHide("ev6000");
	StandEventCharaFadeWait(hTenmaH, 1.0);
	CreateSpeech("ev6100", 0, true);
	SetHiMdlPosAndMotID(hShuH, EV_CHARA_POS_LEFT, [
		11,
		2,
		2
	], "cp0370");
	CreateSpeechHide("ev6200");
	CreateSpeech("ev6300");
	SetHiMdlPosAndMotID(hTenmaH, EV_CHARA_POS_RIGHT, [
		11,
		1,
		1
	], "cp0008");
	CreateSpeech("ev6400", 0, true);
	CMND_MESWIN_UNLOCK();
	local hEvSnd = CMND_SND_GET_BGM_SNDID();
	CMND_SND_CLOSE(hEvSnd, 60);
	StandEventCharaFadeWait([
		hShuH,
		hTenmaH
	], 0.0);
	EndStandEvent();
	WaitFrame(10);
	WaitFrame(60);
	StartBrightFade(SCREEN_AB, -1.0, 60);
	CMND_DELETE_CHARA(hShuL);
	CMND_DELETE_CHARA(hInu1L);
	CMND_DELETE_CHARA(hShuH);
	CMND_DELETE_CHARA(hTenmaH);
	CMND_SET_GLOBAL_BIT_FLAG(1332);
	CMND_MAP_BGM_OFF();
	ReserveMapJump("mr02i07", [
		0,
		0,
		0,
		0
	], true);
};
ev42042400_50 <- function ()
{
	local hMapSnd = CMND_SND_GET_BGM_SNDID();
	CMND_SND_CLOSE(hMapSnd);

	while (CMND_SND_IS_PLAYING(hMapSnd))
	{
		suspend();
	}

	StartBrightFade(SCREEN_A, -1.0, EV_FADE_SLOW);
	local hCam = CMND_GET_ACT_CAMERA();
	CamCtrlInit(hCam);
	CamCtrlSetPosRef(hCam, [
		21.5,
		37.400002,
		60.700001,
		-4.3000002,
		1.2,
		-11.8
	]);
	SetDrawAndPause(false);
	local hTenmaL = CMND_GET_CHARA_HANDLE(GET_HANDLE_TYPE_CTRL_PC);
	SetCharaPosAndMotName(hTenmaL, [
		-10.4,
		1.7,
		-19.700001,
		90
	], "\x008d\x00c0\x0082\x00e901");
	CMND_SET_CHARA_GROUND(hTenmaL, false);
	CMND_SET_ENABLE(hTenmaL, true);
	local hTenmaImg = CreateBustup(hTenmaL, "\x0082\x00c4\x0082\x00f1\x0082\x00dc\x008a\x00e7");
	WaitLoading(hTenmaImg);
	WaitFrame(30);
	StartBrightFade(SCREEN_AB, 0.0, 60);
	WaitFrame(60);
	CreateSpeech("ev6500");
	CMND_MESWIN_LOCK();
	CreateSpeech("ev6600");
	CreateSpeech("ev6700");
	CMND_MESWIN_UNLOCK();
	WaitFrame(60);
	StartBrightFade(SCREEN_AB, -1.0, 60);
	CMND_SET_GLOBAL_BIT_FLAG(327);
	CMND_MAP_BGM_OFF();
	ReserveMapJump("mr02b21", [
		0,
		0,
		0,
		0
	], true);
};
ev42042400_30 <- function ()
{
	local hMapSnd = CMND_SND_GET_BGM_SNDID();
	CMND_SND_CLOSE(hMapSnd);
	StartBrightFade(SCREEN_A, -1.0, EV_FADE_SLOW);
	SetDrawAndPause(false);
	local hCam6 = CMND_GET_ACT_CAMERA();
	CamCtrlInit(hCam6);
	CamCtrlSetPosRef(hCam6, [
		-131.7,
		47.900002,
		-81.300003,
		-86.5,
		3.4000001,
		-151.3
	]);
	local hSasukeAL = CMND_GET_CHARA_HANDLE(GET_HANDLE_TYPE_NPC, "evc0001");
	local hTenmaL = CMND_GET_CHARA_HANDLE(GET_HANDLE_TYPE_CTRL_PC);
	local hAkiL = CreateEvLowMdlForCharaNo_NPCOnly("\x0082\x00a0\x0082\x00abL", 6);
	local hSasukeBL = CreateEvLowMdlForCharaNo_Animal("\x0082\x00b3\x0082\x00b7\x0082\x00afL", 35, false, 2);
	CMND_SET_SHADOW_BONE(hSasukeBL, "c_c1", true, 0.1);
	CMND_SET_SHADOW_SCALE(hSasukeBL, 1.0, 1.0, 2.3);
	SetCharaPosAndMotName(hSasukeAL, [
		-57.5,
		0.0,
		-167.8,
		-63
	], "\x0097\x00a7\x0082\x00bf02");
	SetCharaPosAndMotName(hSasukeBL, [
		-80.0,
		0.0,
		-167.0,
		-10
	], "\x0097\x00a7\x0082\x00bf02");
	SetCharaPosAndMotName(hTenmaL, [
		-85.0,
		0.0,
		-137.0,
		180
	], "\x0097\x00a7\x0082\x00bf01");
	SetCharaPosAndMotName(hAkiL, [
		-95.0,
		0.0,
		-167.0,
		10
	], "\x0097\x00a7\x0082\x00bf07");
	CMND_SET_ENABLE(hSasukeAL, false);
	CMND_SET_ENABLE(hSasukeBL, true);
	CMND_SET_ENABLE(hTenmaL, true);
	CMND_SET_ENABLE(hAkiL, true);
	local hTenmaImg = CreateBustup(hTenmaL, "\x0082\x00c4\x0082\x00f1\x0082\x00dc\x008a\x00e7");
	WaitLoading(hTenmaImg);
	local hSasukeImg = CreateBustup(hSasukeBL, "\x0083T\x0083X\x0083P\x008a\x00e7");
	WaitLoading(hSasukeImg);
	WaitLoading(hSasukeBL);
	WaitLoading(hTenmaL);
	WaitLoading(hAkiL);
	local hImg = CMND_LOAD_IMAGE("\x008d\x0095\x0083o\x0083b\x0083N", "data/img/bbg01.xi");
	WaitLoading(hImg);
	CMND_SET_ENABLE(hImg, true);
	StartBrightFade(SCREEN_AB, 0.0, EV_FADE_SLOW);
	CreateSpeech("ev2700");
	CMND_TEAM_GP_RECV_ALL();
	CMND_TEAM_TP_RECV_ALL();
	StartBrightFade(SCREEN_A, -1.0, EV_FADE_SLOW);
	CMND_DELETE_IMAGE(hImg);
	local defBgmID = CMND_SND_GET_DEF_BGMID();
	local hMapSnd = CMND_SND_OPEN_BGM(defBgmID);

	while (CMND_SND_IS_LOADING(hMapSnd))
	{
		suspend();
	}

	CMND_SND_PLAY(hMapSnd);
	StartBrightFade(SCREEN_A, 0.0, EV_FADE_SLOW);
	WaitFrame(30);
	CMND_MESWIN_LOCK();
	CMND_SET_MOTION(hTenmaL, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b03");
	CreateSpeech("ev2800");
	CMND_SET_MOTION(hSasukeBL, "\x0082\x00a9\x0082\x00dd\x0082\x00c2\x0082\x00ad01\x0089\x00ef\x0098b01", 2);
	CreateSpeech("ev2900");
	CMND_MESWIN_UNLOCK();
	CMND_SET_MOTION(hTenmaL, "\x0090U\x0082\x00e8\x008c\x00fc\x0082\x00ab\x008d\x00b611");
	CMND_CHR_TURN_AUTO_TRG(hTenmaL, 0, 0);

	while (CMND_CHR_POS_VAL_IS_MOVING(hTenmaL))
	{
		suspend();
	}

	CMND_CHR_POS_VAL_TRG(hTenmaL, [
		-85.0,
		0.0,
		-70.0,
		0
	], 999, 0, EV_MINI_CHARA_MOVE_SPEED_RUN);
	CMND_CHR_TURN_AUTO_TRG(hSasukeBL, 0, 90);
	EvLowMdlRunWalk(hSasukeBL, [
		-57.5,
		0.0,
		-167.8,
		90
	], S_WALK_01);
	CMND_SET_MOTION(hSasukeBL, "\x0095\x00e0\x0082\x00ab01");
	WaitEvLowMdlMoving(hSasukeBL);
	CMND_SET_MOTION(hSasukeBL, "\x0097\x00a7\x0082\x00bf01\x0093\x00fc");
	WaitCamCtrlMoving(hCam6);
	CMND_SET_MOTION(hAkiL, "\x0097\x00a7\x0082\x00bf07\x0089\x00ef\x0098b03");
	CreateSpeech("ev3000");
	StartBrightFade(SCREEN_A, -1.0, EV_FADE_SLOW);
	SetCharaPosAndMotName(hTenmaL, [
		20.5,
		0.2,
		-34.599998,
		0
	], "\x0097\x00a7\x0082\x00bf01");
	CMND_CHR_WARP_SET(hTenmaL, true);
	SetExitRpgCamera();
	CamCtrlExit();
	CMND_SET_ENABLE(hSasukeAL, true);
	CMND_DELETE_CHARA(hAkiL);
	CMND_DELETE_CHARA(hSasukeBL);
	SetDrawAndPause(true);
	OutlineEffect(40040010);
	CMND_SET_GLOBAL_BIT_FLAG(325);
	CMND_SET_GLOBAL_BIT_FLAG(NOT_HERE_SHINSUKE, true);
};

