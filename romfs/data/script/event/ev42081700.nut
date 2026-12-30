SPrint("Event \x0089e\x008eR\x008bP\x0082\x00cc\x0093\x00fc\x0095\x0094 -- ev42081700");
Event <- function ()
{
	local hEndouL = CMND_GET_CHARA_HANDLE(GET_HANDLE_TYPE_NPC, "evc0038");
	local hTenmaL = CMND_GET_CHARA_HANDLE(GET_HANDLE_TYPE_CTRL_PC);
	StartBrightFade(SCREEN_AB, 0.0, EV_FADE_SLOW);
	QuickTurn(hTenmaL, hEndouL, true, true);
	CMND_SET_MOTION(hEndouL, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b04");
	CreateSpeech("ev100");
	local hMapSnd = CMND_SND_GET_BGM_SNDID();
	CMND_SND_STOP(hMapSnd, 60);
	StartBrightFade(SCREEN_AB, -1.0, EV_MOVIE_FADE_IN);
	local off_bit = CMND_GET_DRAW_OFF_BIT();
	CMND_SET_DRAW_OFF_BIT(off_bit | OFF_RPG);

	while (CMND_SND_IS_PLAYING(hMapSnd))
	{
		suspend();
	}

	StartBlackFadeOut(SCREEN_AB, 0.0);
	PlayMovie("scene25", "a4m25a", false, false, false, EV_MOVIE_FADE_IN);
	StartBrightFade(SCREEN_AB, -1.0, 0);
	StartBlackFadeIn(SCREEN_AB, 0.0);
	local hEvSnd = CMND_SND_OPEN_BGM("M_04");

	while (CMND_SND_IS_LOADING(hEvSnd))
	{
		suspend();
	}

	CMND_SND_PLAY(hEvSnd);
	CMND_SET_ENABLE(hTenmaL, false);
	CMND_SET_ENABLE(hEndouL, false);
	hTenmaL = ResetEvLowMdlForCharaPlayer(902);
	StartSetupHQEventChara();
	local hEvMap = CMND_CREATE_MAP("me51b08");
	local hEndouH = CreateEvHiMdlForCharaNo_NPCOnly("\x0082\x00a6\x0082\x00f1\x0082\x00c7\x0082\x00a4H", 1, false, true);
	local hHarunaH = CreateEvHiMdlForCharaNo_NPCOnly("\x0082\x00cd\x0082\x00e9\x0082\x00c8H", 4, false, true);
	local hKidouH = CreateEvHiMdlForCharaNo_NPCOnly("\x0082\x00ab\x0082\x00c7\x0082\x00a4H", 22, false, true);
	local hKageyamaH = CreateEvHiMdlForNumber("\x0082\x00a9\x0082\x00b0\x0082\x00e2\x0082\x00dcH", 17, 901, true, false, false, true);
	local hCamera = CMND_LOAD_CAMERA("\x0083J\x0083\x0081\x0083\x0089", "data/chr/motion/waza/hqev080100.pck|hqev080100_cam.xv");
	EndSetupHQEventChara();
	CMND_LOAD_MOTION(hEndouH, "data/chr/motion/waza/hqev080100/hqev080100_cn0001a.xc");
	CMND_LOAD_MOTION(hHarunaH, "data/chr/motion/waza/hqev080100/hqev080100_cn0004a.xc");
	CMND_LOAD_MOTION(hKidouH, "data/chr/motion/waza/hqev080100/hqev080100_cn0022a.xc");
	CMND_LOAD_MOTION(hKageyamaH, "data/chr/motion/waza/hqev080100/hqev080100_cp0017a.xc");
	CMND_HQ_EVENT_INIT();
	CMND_REG_HDL_HQ_EVENT(hEvMap, 0);
	CMND_REG_HDL_HQ_EVENT(hCamera, 1);
	CMND_REG_HDL_HQ_EVENT(hEndouH, 2);
	CMND_REG_HDL_HQ_EVENT(hHarunaH, 2);
	CMND_REG_HDL_HQ_EVENT(hKidouH, 2);
	CMND_REG_HDL_HQ_EVENT(hKageyamaH, 2);
	CMND_REG_MAP_LIGHT_HQ_EVENT(0, 1, 1);
	CMND_REG_MAP_LIGHT_HQ_EVENT(0, 2, 0);
	CMND_REG_MAP_LIGHT_HQ_EVENT(0, 3, 1);
	CMND_REG_MAP_LIGHT_HQ_EVENT(1, 1, 0);
	CMND_REG_MAP_LIGHT_HQ_EVENT(1, 2, 1);
	CMND_REG_MAP_LIGHT_HQ_EVENT(1, 3, 0);
	RunHQEvent("hqev080100", 3);
	CMND_DELETE_MAP(hEvMap);
	CMND_DELETE_CHARA(hEndouH);
	CMND_DELETE_CHARA(hHarunaH);
	CMND_DELETE_CHARA(hKidouH);
	CMND_DELETE_CHARA(hKageyamaH);
	CMND_DELETE_CAMERA(hCamera);
	CMND_SET_DRAW_OFF_BIT(off_bit);
	local hKirinoL = CreateEvLowMdlForNumber("\x0082\x00ab\x0082\x00e8\x0082\x00ccL", 3, 902, true, false);
	local hShinsukeL = CreateEvLowMdlForNumberNoBustup("\x0082\x00b5\x0082\x00f1\x0082\x00b7\x0082\x00afL", 5, 902, true, false);
	local hShindouL = CreateEvLowMdlForNumber("\x0082\x00b5\x0082\x00f1\x0082\x00c7\x0082\x00a4L", 9, 902, true, false);
	local hTsurugiL = CreateEvLowMdlForNumberNoBustup("\x0082\x00c2\x0082\x00e9\x0082\x00acL", 10, 902, true, false);
	local hKariyaL = CreateEvLowMdlForNumber("\x0082\x00a9\x0082\x00e8\x0082\x00e2L", 15, 902, true, false);
	local hKageyamaL = CreateEvLowMdlForNumber("\x0082\x00a9\x0082\x00b0\x0082\x00e2\x0082\x00dcL", 17, 901);
	local hHarunaL = CreateEvLowMdlForCharaNo_NPCOnlyNoBustup("\x0082\x00cd\x0082\x00e9\x0082\x00c8L", 4);
	local hKidouL = CreateEvLowMdlForCharaNo_NPCOnly("\x0082\x00ab\x0082\x00c7\x0082\x00a4L", 22);
	SetCharaPosAndMotName(hTenmaL, [
		24.299999,
		0.2,
		24.6,
		0
	], "\x008d\x00c0\x0082\x00e902");
	SetCharaPosAndMotName(hKirinoL, [
		10.2,
		0.2,
		28.799999,
		0
	], "\x0097\x00a7\x0082\x00bf04");
	SetCharaPosAndMotName(hShinsukeL, [
		45.900002,
		0.2,
		25.299999,
		-45
	], "\x008d\x00c0\x0082\x00e902");
	SetCharaPosAndMotName(hShindouL, [
		12.4,
		0.2,
		52.0,
		0
	], "\x0097\x00a7\x0082\x00bf01");
	SetCharaPosAndMotName(hTsurugiL, [
		29.700001,
		0.2,
		13.9,
		-35
	], "\x0097\x00a7\x0082\x00bf20");
	SetCharaPosAndMotName(hKariyaL, [
		38.0,
		0.2,
		13.9,
		-40
	], "\x0097\x00a7\x0082\x00bf05");
	SetCharaPosAndMotName(hKageyamaL, [
		11.8,
		0.2,
		80.400002,
		180
	], "\x0094\x00df\x0082\x00b5\x0082\x00de01");
	SetCharaPosAndMotName(hHarunaL, [
		-9.8000002,
		0.2,
		42.299999,
		17
	], "\x0097\x00a7\x0082\x00bf07");
	SetCharaPosAndMotName(hKidouL, [
		-6.8000002,
		0.2,
		51.5,
		20
	], "\x0097\x00a7\x0082\x00bf06");
	SetCharaPosAndMotName(hEndouL, [
		-0.80000001,
		0.2,
		40.5,
		15
	], "\x0097\x00a7\x0082\x00bf04");
	CMND_LOAD_MOTION(hKageyamaL, "data/chr/motion/rpg/mot_uz_event01.xc");
	CMND_SET_ENABLE(hTenmaL, true);
	CMND_SET_ENABLE(hKirinoL, true);
	CMND_SET_ENABLE(hShinsukeL, true);
	CMND_SET_ENABLE(hShindouL, true);
	CMND_SET_ENABLE(hTsurugiL, true);
	CMND_SET_ENABLE(hKariyaL, true);
	CMND_SET_ENABLE(hKageyamaL, true);
	CMND_SET_ENABLE(hHarunaL, true);
	CMND_SET_ENABLE(hKidouL, true);
	CMND_SET_ENABLE(hEndouL, true);
	WaitLoading(hTenmaL);
	WaitLoading(hKirinoL);
	WaitLoading(hShinsukeL);
	WaitLoading(hShindouL);
	WaitLoading(hTsurugiL);
	WaitLoading(hKariyaL);
	WaitLoading(hKageyamaL);
	WaitLoading(hHarunaL);
	WaitLoading(hKidouL);
	WaitLoading(hEndouL);
	SetCharaPosAndMotName(hTenmaL, [
		24.799999,
		0.2,
		24.6,
		30
	], "\x008d\x00c0\x0082\x00e902");
	local hCam = CMND_GET_ACT_CAMERA();
	CamCtrlInit(hCam);
	CamCtrlSetPosRef(hCam, [
		85.5,
		36.700001,
		74.0,
		28.6,
		8.1000004,
		39.599998
	]);
	StartBrightFade(SCREEN_AB, 0.0, EV_FADE_SLOW);
	local ShindouProc = function () : ( hShindouL, hTenmaL )
	{
		CMND_CHR_TURN_AUTO_TRG(hShindouL, hTenmaL, 0, 1);

		while (CMND_CHR_POS_VAL_IS_MOVING(hShindouL))
		{
			suspend();
		}

	};
	local KirinoProc = function () : ( hKirinoL, hTenmaL )
	{
		CMND_CHR_TURN_AUTO_TRG(hKirinoL, hTenmaL, 0, 1);

		while (CMND_CHR_POS_VAL_IS_MOVING(hKirinoL))
		{
			suspend();
		}

	};
	local TsurugiProc = function () : ( hTsurugiL, hTenmaL )
	{
		CMND_CHR_TURN_AUTO_TRG(hTsurugiL, hTenmaL, 0, 20);

		while (CMND_CHR_POS_VAL_IS_MOVING(hTsurugiL))
		{
			suspend();
		}

	};
	InitChildThread(3);
	AddChildThread(ShindouProc);
	AddChildThread(KirinoProc);
	AddChildThread(TsurugiProc);
	RunChildThread();
	CMND_RESET_TALK_CHARA();
	local hTenmaH = CreateEvHiMdlForManipChara("\x0082\x00c4\x0082\x00f1\x0082\x00dcH");
	local hShindouH = CreateEvHiMdlForNumber("\x0082\x00b5\x0082\x00f1\x0082\x00c7\x0082\x00a4H", 9, 902, true, false);
	local hTsurugiH;
	local hKageyamaH;
	StartStandEvent();
	SetHiMdlPosAndMotID(hTenmaH, EV_CHARA_POS_RIGHT, [
		11,
		5,
		1
	], "cp0008");
	SetHiMdlPosAndMotID(hShindouH, EV_CHARA_POS_LEFT, [
		11,
		1,
		1
	], "cp0009");
	StandEventCharaFadeWait([
		hShindouH,
		hTenmaH
	], 1.0);
	CMND_MESWIN_LOCK();
	CreateSpeech("ev600", 0, true);
	CreateSpeech("ev700");
	StandEventCharaFadeWait(hShindouH, 0.0);
	CMND_DELETE_CHARA(hShindouH);
	local hKirinoH = CreateEvHiMdlForNumber("\x0082\x00ab\x0082\x00e8\x0082\x00ccH", 3, 902, true, false);
	SetHiMdlPosAndMotID(hKirinoH, EV_CHARA_POS_LEFT, [
		11,
		4,
		1
	], "cp0003");
	StandEventCharaFadeWait(hKirinoH, 1.0);
	CreateSpeech("ev800");
	StandEventCharaFadeWait(hTenmaH, 0.0);
	CMND_DELETE_CHARA(hTenmaH);
	hTsurugiH = CreateEvHiMdlForNumber("\x0082\x00c2\x0082\x00e9\x0082\x00acH", 10, 902, true, false);
	SetHiMdlPosAndMotID(hTsurugiH, EV_CHARA_POS_RIGHT, [
		59,
		3,
		3
	], "cp0010");
	StandEventCharaFadeWait(hTsurugiH, 1.0);
	CreateSpeech("ev900", 0, true);
	StandEventCharaFadeWait(hKirinoH, 0.0);
	CMND_DELETE_CHARA(hKirinoH);
	hKageyamaH = CreateEvHiMdlForNumber("\x0082\x00a9\x0082\x00b0\x0082\x00e2\x0082\x00dcH", 17, 901);
	SetHiMdlPosAndMotID(hKageyamaH, EV_CHARA_POS_LEFT, [
		11,
		4,
		4
	], "cp0017");
	StandEventCharaFadeWait(hKageyamaH, 1.0);
	CreateSpeech("ev1000");
	CMND_MESWIN_UNLOCK();
	StandEventCharaFadeWait([
		hKageyamaH,
		hTsurugiH
	], 0.0);
	EndStandEvent();
	CMND_DELETE_CHARA(hTsurugiH);
	CMND_DELETE_CHARA(hKageyamaH);
	CamCtrlMoveTo(hCam, 90, [
		67.900002,
		36.700001,
		103.1,
		11.0,
		8.1000004,
		68.699997
	], 2);
	WaitCamCtrlMoving(hCam);
	local ShindouProc = function () : ( hShindouL, hKageyamaL )
	{
		CMND_CHR_TURN_AUTO_TRG(hShindouL, hKageyamaL, 0, 1);

		while (CMND_CHR_POS_VAL_IS_MOVING(hShindouL))
		{
			suspend();
		}

	};
	local KirinoProc = function () : ( hKirinoL, hKageyamaL )
	{
		CMND_CHR_TURN_AUTO_TRG(hKirinoL, hKageyamaL, 0, 1);

		while (CMND_CHR_POS_VAL_IS_MOVING(hKirinoL))
		{
			suspend();
		}

	};
	local TsurugiProc = function () : ( hTsurugiL, hKageyamaL )
	{
		CMND_CHR_TURN_AUTO_TRG(hTsurugiL, hKageyamaL, 0, 20);

		while (CMND_CHR_POS_VAL_IS_MOVING(hTsurugiL))
		{
			suspend();
		}

	};
	InitChildThread(3);
	AddChildThread(ShindouProc);
	AddChildThread(KirinoProc);
	AddChildThread(TsurugiProc);
	RunChildThread();
	local hKageyamaH = CreateEvHiMdlForNumber("\x0082\x00a9\x0082\x00b0\x0082\x00e2\x0082\x00dcH", 17, 901);
	local hEndouH = CreateEvHiMdlForCharaNo_NPCOnly("\x0082\x00a6\x0082\x00f1\x0082\x00c7\x0082\x00a4H", 1);
	CMND_RESET_TALK_CHARA();
	SetHiMdlPosAndMotID(hKageyamaH, EV_CHARA_POS_LEFT, [
		11,
		4,
		4
	], "cp0017");
	SetHiMdlPosAndMotID(hEndouH, EV_CHARA_POS_RIGHT, [
		11,
		1,
		1
	], "cn0001");
	StartStandEvent();
	StandEventCharaFadeWait(hKageyamaH, 1.0);
	CMND_MESWIN_LOCK();
	CreateSpeech("ev1100");
	CMND_MESWIN_UNLOCK();
	WaitFrame(60);
	CMND_MESWIN_LOCK();
	CreateSpeech("ev1200");
	CMND_MESWIN_UNLOCK();
	StandEventCharaFadeWait(hKageyamaH, 0.0);
	EndStandEvent();
	CMND_CHR_TURN_AUTO_TRG(hKageyamaL, 0, 0, 1);

	while (CMND_CHR_POS_VAL_IS_MOVING(hKageyamaL))
	{
		suspend();
	}

	CMND_RESET_TALK_CHARA();
	StartStandEvent();
	SetHiMdlPosAndMotID(hEndouH, EV_CHARA_POS_RIGHT, [
		11,
		1,
		1
	], "cn0001");
	SetHiMdlPosAndMotID(hKageyamaH, EV_CHARA_POS_LEFT, [
		11,
		2,
		2
	], "cp0017");
	StandEventCharaFadeWait(hEndouH, 1.0);
	CMND_MESWIN_LOCK();
	CreateSpeech("ev1300", 0, true);
	CMND_MESWIN_UNLOCK();
	StandEventCharaFadeWait(hEndouH, 0.0);
	EndStandEvent();
	local EndouProc = function () : ( hEndouL, hKageyamaL )
	{
		CMND_CHR_POS_VAL_TRG(hEndouL, [
			-0.80000001,
			0.2,
			66.199997,
			0
		], 999, 0, EV_MINI_CHARA_MOVE_SPEED_WALK);

		while (CMND_CHR_POS_VAL_IS_MOVING(hEndouL))
		{
			suspend();
		}

		CMND_CHR_TURN_AUTO_TRG(hEndouL, hKageyamaL, 0, 1);

		while (CMND_CHR_POS_VAL_IS_MOVING(hEndouL))
		{
			suspend();
		}

	};
	local KageyamaProc = function () : ( hKageyamaL, hEndouL )
	{
		WaitFrame(50);
		CMND_CHR_TURN_AUTO_TRG(hKageyamaL, hEndouL, 0, 1);

		while (CMND_CHR_POS_VAL_IS_MOVING(hKageyamaL))
		{
			suspend();
		}

	};
	InitChildThread(2);
	AddChildThread(EndouProc);
	AddChildThread(KageyamaProc);
	RunChildThread();
	CMND_RESET_TALK_CHARA();
	StartStandEvent();
	SetHiMdlPosAndMotID(hKageyamaH, EV_CHARA_POS_LEFT, [
		11,
		4,
		4
	], "cp0017");
	SetHiMdlPosAndMotID(hEndouH, EV_CHARA_POS_RIGHT, [
		11,
		1,
		1
	], "cn0001");
	StandEventCharaFadeWait([
		hKageyamaH,
		hEndouH
	], 1.0);
	CMND_MESWIN_LOCK();
	CreateSpeech("ev1400", 0, true);
	SetHiMdlPosAndMotID(hKageyamaH, EV_CHARA_POS_LEFT, [
		11,
		2,
		2
	], "cp0017");
	CreateSpeech("ev1500");
	CreateSpeech("ev1600", 0, true);
	CMND_MESWIN_UNLOCK();
	StandEventCharaFadeWait([
		hKageyamaH,
		hEndouH
	], 0.0);
	EndStandEvent();
	CMND_DELETE_CHARA(hEndouH);
	CMND_DELETE_CHARA(hKageyamaH);
	SetCharaPosAndMotName(hTenmaL, [
		17.299999,
		0.2,
		26.799999,
		0
	], "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b03");
	CamCtrlSetPosRef(hCam, [
		81.400002,
		45.5,
		103.8,
		20.6,
		-1.2,
		49.5
	]);
	CMND_RESET_TALK_CHARA();
	local hTenmaH = CreateEvHiMdlForManipChara("\x0082\x00c4\x0082\x00f1\x0082\x00dcH");
	local hKidouH;
	local hKageyamaH = CreateEvHiMdlForNumber("\x0082\x00a9\x0082\x00b0\x0082\x00e2\x0082\x00dcH", 17, 901);
	SetHiMdlPosAndMotID(hTenmaH, EV_CHARA_POS_RIGHT, [
		71,
		1,
		2
	], "cp0008");
	SetHiMdlPosAndMotID(hKageyamaH, EV_CHARA_POS_LEFT, [
		11,
		4,
		4
	], "cp0017");
	StartStandEvent();
	StandEventCharaFadeWait([
		hKageyamaH,
		hTenmaH
	], 1.0);
	CMND_MESWIN_LOCK();
	CreateSpeech("ev1700", 0, true);
	CreateSpeech("ev1800", 0, true);
	StandEventCharaFadeWait(hTenmaH, 0.0);
	CMND_DELETE_CHARA(hTenmaH);
	hKidouH = CreateEvHiMdlForCharaNo_NPCOnly("\x0082\x00ab\x0082\x00c7\x0082\x00a4H", 22);
	SetHiMdlPosAndMotID(hKidouH, EV_CHARA_POS_RIGHT, [
		61,
		1,
		1
	], "cn0022");
	StandEventCharaFadeWait(hKidouH, 1.0);
	CreateSpeech("ev1900", 0, true);
	StandEventCharaFadeWait(hKageyamaH, 0.0);
	CMND_DELETE_CHARA(hKageyamaH);
	local hHarunaH = CreateEvHiMdlForCharaNo_NPCOnly("\x0082\x00cd\x0082\x00e9\x0082\x00c8H", 4);
	SetHiMdlPosAndMotID(hHarunaH, EV_CHARA_POS_LEFT, [
		11,
		1,
		1
	], "cn0004");
	StandEventCharaFadeWait(hHarunaH, 1.0);
	CreateSpeech("ev2000");
	StandEventCharaFadeWait(hHarunaH, 0.0);
	CMND_DELETE_CHARA(hHarunaH);
	hKageyamaH = CreateEvHiMdlForNumber("\x0082\x00a9\x0082\x00b0\x0082\x00e2\x0082\x00dcH", 17, 901);
	SetHiMdlPosAndMotID(hKageyamaH, EV_CHARA_POS_LEFT, [
		11,
		1,
		1
	], "cp0017");
	StandEventCharaFadeWait(hKageyamaH, 1.0);
	CreateSpeech("ev2100");
	CMND_MESWIN_UNLOCK();
	StandEventCharaFadeWait([
		hKageyamaH,
		hKidouH
	], 0.0);
	EndStandEvent();
	CMND_DELETE_CHARA(hKageyamaH);
	CMND_DELETE_CHARA(hKidouH);
	CMND_SET_MOTION(hKirinoL, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b04");
	CreateSpeech("ev2200");
	CMND_CHR_TURN_AUTO_TRG(hKageyamaL, hKirinoL, 0, 1);

	while (CMND_CHR_POS_VAL_IS_MOVING(hKageyamaL))
	{
		suspend();
	}

	CMND_MESWIN_LOCK();
	CMND_SET_MOTION(hKageyamaL, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b04");
	CreateSpeech("ev2300");
	CMND_SET_MOTION(hKariyaL, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b04");
	CreateSpeech("ev2400");
	CMND_SET_MOTION(hKageyamaL, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b03");
	CreateSpeech("ev2500");
	CMND_SET_MOTION(hEndouL, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b06");
	CreateSpeech("ev2600");
	CMND_SET_MOTION(hTenmaL, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b03");
	CreateSpeech("ev2700");
	CMND_SET_MOTION(hKageyamaL, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b03");
	CreateSpeech("ev2800");
	AddParty_Message("para_cp0017", true, false, false, 20);
	CMND_MESWIN_UNLOCK();
	CMND_CHR_POS_VAL_TRG(hKageyamaL, [
		25.6,
		0.2,
		70.199997,
		135
	], 999, 0, EV_MINI_CHARA_MOVE_SPEED_RUN);

	while (CMND_CHR_POS_VAL_IS_MOVING(hKageyamaL))
	{
		suspend();
	}

	CMND_SET_MOTION(hKageyamaL, "\x0097\x00a7\x0082\x00bf01");
	CMND_SET_MOTION(hKageyamaL, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b03");
	SetCharaPosAndMotName(hEndouL, [
		-11.6,
		0.2,
		70.0,
		60
	], "\x0097\x00a7\x0082\x00bf01");
	SetCharaPosAndMotName(hKidouL, [
		-8.6000004,
		0.2,
		59.400002,
		60
	], "\x0097\x00a7\x0082\x00bf06");
	CMND_CHR_TURN_AUTO_TRG(hShindouL, hKageyamaL, 0);
	CMND_CHR_TURN_AUTO_TRG(hKirinoL, hKageyamaL, 0);
	CMND_CHR_TURN_AUTO_TRG(hTenmaL, hKageyamaL, 0);
	CMND_CHR_TURN_AUTO_TRG(hEndouL, hKageyamaL, 0);
	CMND_CHR_TURN_AUTO_TRG(hKidouL, hKageyamaL, 0);
	CMND_CHR_TURN_AUTO_TRG(hHarunaL, hKageyamaL, 0);
	CMND_SET_MOTION(hHarunaL, "\x0097\x00a7\x0082\x00bf07");
	CamCtrlSetPosRef(hCam, [
		42.200001,
		22.1,
		128.60001,
		10.7,
		0.2,
		68.699997
	]);
	WaitFrame(60);
	CMND_SET_MOTION(hKageyamaL, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b03");
	CMND_SET_MOTION(hKageyamaL, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b03");
	CMND_MESWIN_LOCK();
	CMND_SET_MOTION(hEndouL, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b04");
	CreateSpeech("ev2900");
	CMND_SET_MOTION(hKidouL, "\x0097\x00a7\x0082\x00bf06\x0089\x00ef\x0098b01");
	CreateSpeech("ev3000");
	CMND_MESWIN_UNLOCK();
	CMND_SET_MOTION(hKageyamaL, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b03");
	CMND_SND_CLOSE(hEvSnd, 30);
	StartBrightFade(SCREEN_AB, -1.0, EV_FADE_SLOW);
	CamCtrlExit();
	CMND_DELETE_CHARA(hKirinoL);
	CMND_DELETE_CHARA(hShinsukeL);
	CMND_DELETE_CHARA(hShindouL);
	CMND_DELETE_CHARA(hTsurugiL);
	CMND_DELETE_CHARA(hKariyaL);
	CMND_DELETE_CHARA(hKageyamaL);
	CMND_DELETE_CHARA(hHarunaL);
	CMND_DELETE_CHARA(hKidouL);
	CMND_DELETE_CHARA(hEndouL);
	CMND_SET_GLOBAL_BIT_FLAG(723);

	CMND_MAP_BGM_OFF();
	ReserveMapJump("mr20b03d", [
		0,
		0,
		0,
		0
	], true);

};

