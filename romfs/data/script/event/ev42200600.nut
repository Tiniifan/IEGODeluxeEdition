SPrint("Event \x0081yS\x0081z\x0083q\x0083\x008d\x0083g\x0083C\x0083x\x0083\x0093\x0083g\x0082S -- ev42200600");
Event <- function ()
{
	local hMapSnd = CMND_SND_GET_BGM_SNDID();
	CMND_SND_CLOSE(hMapSnd, 60);

	while (CMND_SND_IS_PLAYING(hMapSnd))
	{
		suspend();
	}

	local hEvSnd = CMND_SND_OPEN_BGM("M_03");

	while (CMND_SND_IS_LOADING(hEvSnd))
	{
		suspend();
	}

	local hEvSe = CMND_SND_OPEN_EVENT("evt_001");

	while (CMND_SND_IS_LOADING(hEvSe))
	{
		suspend();
	}

	local hCam = CMND_GET_ACT_CAMERA();
	CamCtrlInit(hCam);
	CamCtrlSetPosRef(hCam, [
		-126.2,
		47.299999,
		211.7,
		-200.8,
		-6.6999998,
		100.8
	]);
	local hTenmaL = CMND_GET_CHARA_HANDLE(GET_HANDLE_TYPE_CTRL_PC);
	local hHirotoL = CreateEvLowMdlForCharaNo_NPCOnly("\x0082\x00d0\x0082\x00eb\x0082\x00c6L", 63);
	local hMidorikawaL = CreateEvLowMdlForCharaNo_NPCOnly("\x0082\x00dd\x0082\x00c7\x0082\x00e8\x0082\x00a9\x0082\x00edL", 65);
	SetCharaPosAndMotName(hTenmaL, [
		-173.0,
		0.30000001,
		88.300003,
		-6
	], "\x0097\x00a7\x0082\x00bf01");
	SetCharaPosAndMotName(hHirotoL, [
		-255.5,
		0.30000001,
		95.800003,
		69
	], "\x0097\x00a7\x0082\x00bf01");
	SetCharaPosAndMotName(hMidorikawaL, [
		-225.2,
		0.30000001,
		112.6,
		43
	], "\x0097\x00a7\x0082\x00bf01");
	WaitLoading(hTenmaL);
	WaitLoading(hHirotoL);
	WaitLoading(hMidorikawaL);
	CMND_SET_ENABLE(hTenmaL, true);
	CMND_SET_ENABLE(hHirotoL, true);
	CMND_SET_ENABLE(hMidorikawaL, false);
	SetDrawAndPause(false);
	local hTenmaH = CreateEvHiMdlForManipChara("\x0082\x00c4\x0082\x00f1\x0082\x00dcH");
	local hHirotoH = CreateEvHiMdlForCharaNo_NPCOnly("\x0082\x00d0\x0082\x00eb\x0082\x00c6H", 63);
	local hImg1 = CreateImage("\x0083q\x0083\x008d\x0083g\x0082\x00a9\x0082\x00b1", "cut1004s");
	WaitLoading(hImg1);
	CMND_SND_PLAY(hEvSnd);
	StartBrightFade(SCREEN_AB, 0.0, EV_FADE_SLOW);
	CMND_CHR_PATH_SETUP(hHirotoL, EV_MINI_CHARA_MOVE_SPEED_WALK, 1, [
		-227.8,
		0.30000001,
		116.4,
		20
	], [
		-193.5,
		0.30000001,
		133.7
	]);
	local TenmaProc = function () : ( hTenmaL, hHirotoL )
	{
		CMND_CHR_POS_VAL_TRG(hTenmaL, [
			-174.7,
			0.30000001,
			121.9,
			0
		], 999, 0, EV_MINI_CHARA_MOVE_SPEED_WALK);

		while (CMND_CHR_POS_VAL_IS_MOVING(hTenmaL))
		{
			suspend();
		}

		CMND_SET_MOTION(hTenmaL, "\x0097\x00a7\x0082\x00bf01");
		CMND_CHR_TURN_AUTO_TRG(hTenmaL, hHirotoL, 0, 1);
	};
	local HirotoProc = function () : ( hHirotoL )
	{

		while (CMND_CHR_POS_VAL_IS_MOVING(hHirotoL))
		{
			suspend();
		}

		CMND_SET_MOTION(hHirotoL, "\x0097\x00a7\x0082\x00bf01");
	};
	InitChildThread(2);
	AddChildThread(TenmaProc);
	AddChildThread(HirotoProc);
	RunChildThread();

	while (CMND_CHR_POS_VAL_IS_MOVING(hTenmaL))
	{
		suspend();
	}

	CMND_MESWIN_LOCK();
	CreateSpeech("ev100");
	CMND_MESWIN_UNLOCK();
	CMND_CHR_TURN_AUTO_TRG(hHirotoL, hTenmaL, 0, 1);

	while (CMND_CHR_POS_VAL_IS_MOVING(hHirotoL))
	{
		suspend();
	}

	CMND_SET_MOTION(hHirotoL, "\x0097\x00a7\x0082\x00bf01");
	CMND_MESWIN_LOCK();
	CreateSpeech("ev200");
	CMND_MESWIN_UNLOCK();
	StartStandEvent();
	SetHiMdlPosAndMotID(hHirotoH, EV_CHARA_POS_LEFT, [
		61,
		1,
		1
	], "cn0063");
	SetHiMdlPosAndMotID(hTenmaH, EV_CHARA_POS_RIGHT, [
		11,
		1,
		1
	], "cp0008");
	StandEventCharaFadeWait([
		hTenmaH,
		hHirotoH
	], 1.0);
	WaitFrame(10);
	CMND_MESWIN_LOCK();
	CreateSpeech("ev300", 0, true);
	CreateSpeech("ev400");
	CreateSpeech("ev500");
	CreateSpeech("ev600", 0, true);
	CreateSpeech("ev700");
	CreateSpeech("ev800");
	CMND_MESWIN_UNLOCK();
	CMND_SND_PLAY(hEvSe);
	StartBrightFade(SCREEN_A, 1.0, EV_FADE_SLOW);
	CMND_SET_ENABLE(hImg1, true);
	StartBrightFade(SCREEN_A, 0.0, 60);
	WaitFrame(60);
	StartBrightFade(SCREEN_A, 1.0, EV_FADE_SLOW);
	CMND_SET_ENABLE(hImg1, false);
	StartBrightFade(SCREEN_A, 0.0, 60);
	CMND_MESWIN_LOCK();
	CreateSpeech("ev900");
	CreateSpeech("ev1000");
	CreateSpeech("ev1100", 0, true);
	CreateSpeech("ev1200");
	CreateSpeech("ev1300", 0, true);
	CMND_MESWIN_UNLOCK();
	WaitFrame(30);
	StandEventCharaFadeWait([
		hTenmaH,
		hHirotoH
	], 0.0);
	EndStandEvent();
	WaitFrame(10);
	CMND_CHR_POS_VAL_TRG(hTenmaL, [
		-172.7,
		0.30000001,
		192.2
	], 999, 0, EV_MINI_CHARA_MOVE_SPEED_WALK);
	WaitFrame(90);
	CMND_CHR_TURN_AUTO_TRG(hHirotoL, hTenmaL, 0, 1);

	while (CMND_CHR_POS_VAL_IS_MOVING(hHirotoL))
	{
		suspend();
	}

	CMND_SET_MOTION(hHirotoL, "\x0097\x00a7\x0082\x00bf01");
	WaitFrame(30);
	StartBrightFade(SCREEN_A, -1.0, 60.0);
	WaitFrame(30);
	CMND_SET_ENABLE(hTenmaL, false);
	SetCharaPosAndMotName(hHirotoL, [
		-189.39999,
		0.30000001,
		140.3,
		105
	], "\x0097\x00a7\x0082\x00bf06");
	CMND_SET_ENABLE(hMidorikawaL, true);
	CMND_CHR_POS_VAL_TRG(hMidorikawaL, [
		-193.7,
		0.30000001,
		128.8
	], 999, 0, EV_MINI_CHARA_MOVE_SPEED_WALK);
	StartBrightFade(SCREEN_A, 0.0, EV_FADE_SLOW);
	WaitEvLowMdlMoving(hMidorikawaL);
	CMND_SET_MOTION(hMidorikawaL, "\x0097\x00a7\x0082\x00bf05");
	WaitFrame(30);
	CMND_MESWIN_LOCK();
	CreateSpeech("ev1400");
	CreateSpeech("ev1500");
	CMND_MESWIN_UNLOCK();
	WaitFrame(30);
	CMND_CHR_TURN_AUTO_TRG(hHirotoL, hMidorikawaL, 0, 1);

	while (CMND_CHR_POS_VAL_IS_MOVING(hHirotoL))
	{
		suspend();
	}

	CMND_SET_MOTION(hHirotoL, "\x0097\x00a7\x0082\x00bf01");
	WaitFrame(15);
	CMND_CHR_TURN_AUTO_TRG(hMidorikawaL, hHirotoL, 0, 1);

	while (CMND_CHR_POS_VAL_IS_MOVING(hMidorikawaL))
	{
		suspend();
	}

	CMND_SET_MOTION(hMidorikawaL, "\x0097\x00a7\x0082\x00bf01");
	WaitFrame(30);
	CMND_MESWIN_LOCK();
	CreateSpeech("ev1600");
	CreateSpeech("ev1700");
	CreateSpeech("ev1800");
	CMND_MESWIN_UNLOCK();
	CMND_SET_GLOBAL_BIT_FLAG(1314);
	local hEvSnd = CMND_SND_GET_BGM_SNDID();
	CMND_SND_CLOSE(hEvSnd, 60);
	StartBrightFade(SCREEN_AB, -1.0, EV_FADE_SLOW);

	while (CMND_SND_IS_PLAYING(hEvSnd))
	{
		suspend();
	}

	CMND_DELETE_CHARA(hHirotoL);
	CMND_DELETE_CHARA(hMidorikawaL);
	CMND_DELETE_IMAGE(hImg1);
	CMND_DELETE_CHARA(hTenmaH);
	CMND_DELETE_CHARA(hHirotoH);
	SetDrawAndPause(true);
	CMND_SET_ENABLE(hTenmaL, true);
	CMND_CHR_WARP_SET(hTenmaL, true);
	ReserveMapJump("mr20b05", [
		0,
		0,
		0,
		0
	]);
};

