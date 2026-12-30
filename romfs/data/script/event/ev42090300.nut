SPrint("Event \x008bS\x0093\x00b9\x0082\x00cc\x0083X\x0083p\x0083\x008b\x0083^\x0093\x00c1\x008cP -- ev42090300");
Event <- function ()
{
	StartBrightFade(SCREEN_AB, -1.0, EV_FADE_SLOW);
	local hMapSnd = CMND_SND_GET_BGM_SNDID();
	CMND_SND_STOP(hMapSnd, 30);

	while (CMND_SND_IS_PLAYING(hMapSnd))
	{
		suspend();
	}

	local hEvSnd = CMND_SND_OPEN_BGM("M_74");

	while (CMND_SND_IS_LOADING(hEvSnd))
	{
		suspend();
	}

	SetDrawAndPause(false);
	local hCam1 = CMND_GET_ACT_CAMERA();
	CamCtrlInit(hCam1);
	CamCtrlSetPosRef(hCam1, [
		-49.099998,
		49.700001,
		39.299999,
		-98.199997,
		-3.7,
		-34.799999
	]);
	local hKidouL = CMND_GET_CHARA_HANDLE(GET_HANDLE_TYPE_NPC, "evc0043");
	local hTenmaL = CMND_GET_CHARA_HANDLE(GET_HANDLE_TYPE_CTRL_PC);
	local hAmagiL = CreateEvLowMdlForNumber("\x0082\x00a0\x0082\x00dc\x0082\x00acL", 4, 902);
	local hShinsukeL = CreateEvLowMdlForNumber("\x0082\x00b5\x0082\x00f1\x0082\x00b7\x0082\x00afL", 5, 902);
	local hHamanoL = CreateEvLowMdlForNumber("\x0082\x00cd\x0082\x00dc\x0082\x00ccL", 6, 902);
	local hShindouL = CreateEvLowMdlForNumber("\x0082\x00b5\x0082\x00f1\x0082\x00c7\x0082\x00a4L", 9, 902);
	local hTsurugiL = CreateEvLowMdlForNumber("\x0082\x00c2\x0082\x00e9\x0082\x00acL", 10, 902);
	local hKariyaL = CreateEvLowMdlForNumber("\x0082\x00a9\x0082\x00e8\x0082\x00e2L", 15, 902);
	local hKageyamaL = CreateEvLowMdlForNumber("\x0082\x00a9\x0082\x00b0\x0082\x00e2\x0082\x00dcL", 17, 902);
	local hHarunaL = CreateEvLowMdlForCharaNo_NPCOnly("\x0082\x00cd\x0082\x00e9\x0082\x00c8L", 4);
	local hAoiL = CreateEvLowMdlForNumber("\x0082\x00a0\x0082\x00a8\x0082\x00a2L", 36, 904);
	local hAkaneL = CreateEvLowMdlForNumber("\x0082\x00a0\x0082\x00a9\x0082\x00cbL", 37, 905);
	local hKidouImg = CreateBustup(hKidouL, "\x0082\x00ab\x0082\x00c7\x0082\x00a4\x008a\x00e7");
	WaitLoading(hKidouImg);
	local hTenmaImg = CreateBustup(hTenmaL, "\x0082\x00c4\x0082\x00f1\x0082\x00dc\x008a\x00e7");
	WaitLoading(hTenmaImg);
	CMND_LOAD_MOTION(hTenmaL, "data/chr/motion/rpg/mot_uz_event01.xc");
	CMND_LOAD_MOTION(hAmagiL, "data/chr/motion/rpg/mot_uz_event01.xc");
	CMND_LOAD_MOTION(hShinsukeL, "data/chr/motion/rpg/mot_uz_event01.xc");
	CMND_LOAD_MOTION(hHamanoL, "data/chr/motion/rpg/mot_uz_event01.xc");
	CMND_LOAD_MOTION(hShindouL, "data/chr/motion/rpg/mot_uz_event01.xc");
	CMND_LOAD_MOTION(hTsurugiL, "data/chr/motion/rpg/mot_uz_event01.xc");
	CMND_LOAD_MOTION(hKariyaL, "data/chr/motion/rpg/mot_uz_event01.xc");
	CMND_LOAD_MOTION(hKageyamaL, "data/chr/motion/rpg/mot_uz_event01.xc");
	SetCharaPosAndMotName(hTenmaL, [
		-89.400002,
		0.5,
		-31.1,
		-110
	], "\x0097\x00a7\x0082\x00bf01");
	SetCharaPosAndMotName(hAmagiL, [
		-98.300003,
		0.5,
		-56.099998,
		-30
	], "\x0097\x00a7\x0082\x00bf06");
	SetCharaPosAndMotName(hShinsukeL, [
		-83.400002,
		0.5,
		-37.599998,
		-90
	], "\x0097\x00a7\x0082\x00bf01");
	SetCharaPosAndMotName(hHamanoL, [
		-74.5,
		0.5,
		-41.5,
		-80
	], "\x0097\x00a7\x0082\x00bf05");
	SetCharaPosAndMotName(hShindouL, [
		-90.0,
		0.5,
		-37.599998,
		-90
	], "\x0097\x00a7\x0082\x00bf01");
	SetCharaPosAndMotName(hTsurugiL, [
		-87.0,
		0.5,
		-53.799999,
		-45
	], "\x0097\x00a7\x0082\x00bf06");
	SetCharaPosAndMotName(hKariyaL, [
		-81.0,
		0.5,
		-24.6,
		-105
	], "\x0097\x00a7\x0082\x00bf04");
	SetCharaPosAndMotName(hKageyamaL, [
		-93.400002,
		0.5,
		-47.099998,
		-60
	], "\x0097\x00a7\x0082\x00bf01");
	SetCharaPosAndMotName(hHarunaL, [
		-117.5,
		-0.5,
		-37.5,
		70
	], "\x008d\x00c0\x0082\x00e901");
	SetCharaPosAndMotName(hAoiL, [
		-117.5,
		-0.5,
		-44.5,
		70
	], "\x008d\x00c0\x0082\x00e901");
	SetCharaPosAndMotName(hAkaneL, [
		-117.5,
		-0.5,
		-50.5,
		70
	], "\x008d\x00c0\x0082\x00e901");
	CMND_SET_ENABLE(hTenmaL, true);
	CMND_SET_ENABLE(hAmagiL, true);
	CMND_SET_ENABLE(hShinsukeL, true);
	CMND_SET_ENABLE(hHamanoL, true);
	CMND_SET_ENABLE(hShindouL, true);
	CMND_SET_ENABLE(hTsurugiL, true);
	CMND_SET_ENABLE(hKariyaL, true);
	CMND_SET_ENABLE(hKageyamaL, true);
	CMND_SET_ENABLE(hHarunaL, true);
	CMND_SET_ENABLE(hAoiL, true);
	CMND_SET_ENABLE(hAkaneL, true);
	WaitLoading(hTenmaL);
	WaitLoading(hAmagiL);
	WaitLoading(hShinsukeL);
	WaitLoading(hHamanoL);
	WaitLoading(hShindouL);
	WaitLoading(hTsurugiL);
	WaitLoading(hKariyaL);
	WaitLoading(hKageyamaL);
	WaitLoading(hHarunaL);
	WaitLoading(hAoiL);
	WaitLoading(hAkaneL);
	CMND_CHR_TURN_AUTO_TRG(hKidouL, 0, 100);

	while (CMND_CHR_POS_VAL_IS_MOVING(hKidouL))
	{
		suspend();
	}

	CMND_SND_PLAY(hEvSnd);
	StartBrightFade(SCREEN_AB, 0.0, EV_FADE_SLOW);
	CMND_SET_MOTION(hKidouL, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b02");
	CreateSpeech("ev100");
	CMND_MESWIN_LOCK();
	CMND_SET_MOTION(hKidouL, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b04");
	CreateSpeech("ev200");
	CMND_SET_ICON_TO_CHARA(hTenmaL, "\x008a\x00be02");
	CMND_SET_ICON_TO_CHARA(hShinsukeL, "\x008a\x00be02");
	CMND_SET_ICON_TO_CHARA(hKageyamaL, "\x008a\x00be02");
	CMND_SET_MOTION(hTenmaL, "\x008b\x00c1\x0082\x00ad01");
	WaitFrame(5);
	CMND_SET_MOTION(hShinsukeL, "\x008b\x00c1\x0082\x00ad04");
	WaitFrame(3);
	CMND_SET_MOTION(hKageyamaL, "\x008b\x00c1\x0082\x00ad04");
	CreateSpeech("ev300");
	CMND_MESWIN_UNLOCK();
	WaitFrame(60);
	StartBrightFade(SCREEN_A, -1.0, 60);
	CamCtrlExit();
	local hCam2 = CMND_GET_ACT_CAMERA();
	CamCtrlInit(hCam2);
	CamCtrlSetPosRef(hCam2, [
		-120.3,
		48.200001,
		59.099998,
		-60.599998,
		-3.0,
		-37.5
	]);
	SetCharaPosAndMotName(hTenmaL, [
		-73.599998,
		0.5,
		2.5999999,
		180
	], "\x0097\x00a7\x0082\x00bf01");
	SetCharaPosAndMotName(hAmagiL, [
		-73.599998,
		0.5,
		12.6,
		180
	], "\x0097\x00a7\x0082\x00bf06");
	SetCharaPosAndMotName(hShinsukeL, [
		-51.599998,
		0.5,
		2.5999999,
		180
	], "\x0097\x00a7\x0082\x00bf01");
	SetCharaPosAndMotName(hHamanoL, [
		-51.599998,
		0.5,
		12.6,
		180
	], "\x0097\x00a7\x0082\x00bf05");
	SetCharaPosAndMotName(hShindouL, [
		-73.599998,
		0.5,
		-7.4000001,
		180
	], "\x0091\x0096\x0082\x00e8\x0091O02");
	SetCharaPosAndMotName(hTsurugiL, [
		-51.599998,
		0.5,
		-7.4000001,
		180
	], "\x0091\x0096\x0082\x00e8\x0091O02");
	SetCharaPosAndMotName(hKariyaL, [
		-28.6,
		0.5,
		2.5999999,
		180
	], "\x0097\x00a7\x0082\x00bf04");
	SetCharaPosAndMotName(hKageyamaL, [
		-28.6,
		0.5,
		-7.4000001,
		180
	], "\x0091\x0096\x0082\x00e8\x0091O02");
	SetCharaPosAndMotName(hHarunaL, [
		-106.0,
		0.5,
		-28.5,
		90
	], "\x0097\x00a7\x0082\x00bf07");
	SetCharaPosAndMotName(hAoiL, [
		-109.0,
		0.5,
		-22.5,
		80
	], "\x0097\x00a7\x0082\x00bf07");
	SetCharaPosAndMotName(hAkaneL, [
		-113.0,
		0.5,
		-16.5,
		70
	], "\x0097\x00a7\x0082\x00bf07");
	WaitFrame(30);
	StartBrightFade(SCREEN_A, 0.0, 60);
	local ShindouProc = function () : ( hShindouL )
	{
		DashTurn(hShindouL, [
			-73.599998,
			0.5,
			-70.0
		], [
			-83.599998,
			0.5,
			-70.0
		], [
			-83.599998,
			0.5,
			-7.4000001
		], "\x0091\x0096\x0082\x00e8\x0091O02", "\x0091\x00a7\x0090\x00d8\x0082\x00ea\x0097\x00a7\x0082\x00bf", 0.55000001);
	};
	local TsurugiProc = function () : ( hTsurugiL )
	{
		DashTurn(hTsurugiL, [
			-51.599998,
			0.5,
			-70.0
		], [
			-61.599998,
			0.5,
			-70.0
		], [
			-61.599998,
			0.5,
			-7.4000001
		], "\x0091\x0096\x0082\x00e8\x0091O02", "\x0091\x00a7\x0090\x00d8\x0082\x00ea\x0097\x00a7\x0082\x00bf", 0.5);
	};
	local KageyamaProc = function () : ( hKageyamaL )
	{
		DashTurn(hKageyamaL, [
			-28.6,
			0.5,
			-70.0
		], [
			-38.599998,
			0.5,
			-70.0
		], [
			-38.599998,
			0.5,
			-7.4000001
		], "\x0091\x0096\x0082\x00e8\x0091O02", "\x0091\x00a7\x0090\x00d8\x0082\x00ea\x0097\x00a7\x0082\x00bf", 0.34999999);
	};
	InitChildThread(3);
	AddChildThread(ShindouProc);
	AddChildThread(TsurugiProc);
	AddChildThread(KageyamaProc);
	RunChildThread();
	WaitFrame(30);
	CMND_CHR_POS_VAL_TRG(hTenmaL, [
		-73.599998,
		0.5,
		-7.4000001,
		180
	], 999, 0, EV_MINI_CHARA_MOVE_SPEED_WALK);
	CMND_SET_MOTION(hTenmaL, "\x0095\x00e0\x0082\x00ab\x0091O01");
	CMND_CHR_POS_VAL_TRG(hShinsukeL, [
		-51.599998,
		0.5,
		-7.4000001,
		180
	], 999, 0, EV_MINI_CHARA_MOVE_SPEED_WALK);
	CMND_SET_MOTION(hShinsukeL, "\x0095\x00e0\x0082\x00ab\x0091O01");
	CMND_CHR_POS_VAL_TRG(hKariyaL, [
		-28.6,
		0.5,
		-7.4000001,
		180
	], 999, 0, EV_MINI_CHARA_MOVE_SPEED_WALK);
	CMND_SET_MOTION(hKariyaL, "\x0095\x00e0\x0082\x00ab\x0091O01");

	while (CMND_CHR_POS_VAL_IS_MOVING(hKariyaL))
	{
		suspend();
	}

	CMND_SET_MOTION(hTenmaL, "\x0097\x00a7\x0082\x00bf01");
	CMND_SET_MOTION(hShinsukeL, "\x0097\x00a7\x0082\x00bf01");
	CMND_SET_MOTION(hKariyaL, "\x0097\x00a7\x0082\x00bf01");
	CMND_CHR_TURN_AUTO_TRG(hKidouL, 0, 30);
	WaitFrame(3);
	CMND_CHR_TURN_AUTO_TRG(hHarunaL, 0, 30, 7);
	WaitFrame(5);
	CMND_CHR_TURN_AUTO_TRG(hAoiL, hTenmaL, 0, 7);
	WaitFrame(2);
	CMND_CHR_TURN_AUTO_TRG(hAkaneL, hShindouL, 0, 7);
	local ShindouProc = function () : ( hShindouL )
	{
		WaitFrame(10);
		CMND_SET_MOTION(hShindouL, "\x0097\x00a7\x0082\x00bf01");
		WaitFrame(50);
		CMND_CHR_POS_VAL_TRG(hShindouL, [
			-73.599998,
			0.5,
			2.5999999,
			45
		], 999, 0, EV_MINI_CHARA_MOVE_SPEED_WALK);

		while (CMND_CHR_POS_VAL_IS_MOVING(hShindouL))
		{
			suspend();
		}

		CMND_SET_MOTION(hShindouL, "\x0090U\x0082\x00e8\x008c\x00fc\x0082\x00ab\x008d\x00b601");
		CMND_CHR_TURN_AUTO_TRG(hShindouL, 0, 180);

		while (CMND_CHR_POS_VAL_IS_MOVING(hShindouL))
		{
			suspend();
		}

		CMND_SET_MOTION(hShindouL, "\x0097\x00a7\x0082\x00bf04");
	};
	local TsurugiProc = function () : ( hTsurugiL )
	{
		CMND_SET_MOTION(hTsurugiL, "\x0097\x00a7\x0082\x00bf01");
		WaitFrame(50);
		CMND_CHR_POS_VAL_TRG(hTsurugiL, [
			-51.599998,
			0.5,
			2.5999999,
			45
		], 999, 0, EV_MINI_CHARA_MOVE_SPEED_WALK);

		while (CMND_CHR_POS_VAL_IS_MOVING(hTsurugiL))
		{
			suspend();
		}

		CMND_SET_MOTION(hTsurugiL, "\x0090U\x0082\x00e8\x008c\x00fc\x0082\x00ab\x008d\x00b601");
		CMND_CHR_TURN_AUTO_TRG(hTsurugiL, 0, 180);

		while (CMND_CHR_POS_VAL_IS_MOVING(hTsurugiL))
		{
			suspend();
		}

		CMND_SET_MOTION(hTsurugiL, "\x0097\x00a7\x0082\x00bf06");
	};
	local KageyamaProc = function () : ( hKageyamaL )
	{
		WaitFrame(20);
		CMND_SET_MOTION(hKageyamaL, "\x0097\x00a7\x0082\x00bf01");
		WaitFrame(50);
		CMND_CHR_POS_VAL_TRG(hKageyamaL, [
			-28.6,
			0.5,
			2.5999999,
			45
		], 999, 0, EV_MINI_CHARA_MOVE_SPEED_WALK);

		while (CMND_CHR_POS_VAL_IS_MOVING(hKageyamaL))
		{
			suspend();
		}

		CMND_SET_MOTION(hKageyamaL, "\x0090U\x0082\x00e8\x008c\x00fc\x0082\x00ab\x008d\x00b601");
		CMND_CHR_TURN_AUTO_TRG(hKageyamaL, 0, 180);

		while (CMND_CHR_POS_VAL_IS_MOVING(hKageyamaL))
		{
			suspend();
		}

		CMND_SET_MOTION(hKageyamaL, "\x0097\x00a7\x0082\x00bf04");
	};
	local TenmaProc = function () : ( hTenmaL )
	{
		DashTurn(hTenmaL, [
			-73.599998,
			0.5,
			-70.0
		], [
			-83.599998,
			0.5,
			-70.0
		], [
			-83.599998,
			0.5,
			-7.4000001
		], "\x0091\x0096\x0082\x00e8\x0091O02", "\x0091\x00a7\x0090\x00d8\x0082\x00ea\x0097\x00a7\x0082\x00bf", 0.51999998);
	};
	local ShinsukeProc = function () : ( hShinsukeL )
	{
		DashTurn(hShinsukeL, [
			-51.599998,
			0.5,
			-70.0
		], [
			-61.599998,
			0.5,
			-70.0
		], [
			-61.599998,
			0.5,
			-7.4000001
		], "\x0091\x0096\x0082\x00e8\x0091O02", "\x0094\x00e6\x0098J01", 0.55000001);
	};
	local KariyaProc = function () : ( hKariyaL )
	{
		DashTurn(hKariyaL, [
			-28.6,
			0.5,
			-70.0
		], [
			-38.599998,
			0.5,
			-70.0
		], [
			-38.599998,
			0.5,
			-7.4000001
		], "\x0091\x0096\x0082\x00e8\x0091O02", "\x0094\x00e6\x0098J01", 0.60000002);
	};
	local HamanoProc = function () : ( hHamanoL )
	{
		CMND_CHR_POS_VAL_TRG(hHamanoL, [
			-51.599998,
			0.5,
			-7.4000001,
			180
		], 999, 0, EV_MINI_CHARA_MOVE_SPEED_WALK);

		while (CMND_CHR_POS_VAL_IS_MOVING(hHamanoL))
		{
			suspend();
		}

		CMND_SET_MOTION(hHamanoL, "\x0097\x00a7\x0082\x00bf05");

		while (CMND_CHR_POS_VAL_IS_MOVING(hHamanoL))
		{
			suspend();
		}

	};
	local AmagiProc = function () : ( hAmagiL )
	{
		CMND_CHR_POS_VAL_TRG(hAmagiL, [
			-73.599998,
			0.5,
			-7.4000001,
			180
		], 999, 0, EV_MINI_CHARA_MOVE_SPEED_WALK);

		while (CMND_CHR_POS_VAL_IS_MOVING(hAmagiL))
		{
			suspend();
		}

		CMND_SET_MOTION(hAmagiL, "\x0097\x00a7\x0082\x00bf06");

		while (CMND_CHR_POS_VAL_IS_MOVING(hAmagiL))
		{
			suspend();
		}

	};
	InitChildThread(8);
	AddChildThread(ShindouProc);
	AddChildThread(TsurugiProc);
	AddChildThread(KageyamaProc);
	AddChildThread(TenmaProc);
	AddChildThread(ShinsukeProc);
	AddChildThread(KariyaProc);
	AddChildThread(HamanoProc);
	AddChildThread(AmagiProc);
	RunChildThread();
	CMND_MESWIN_LOCK();
	CreateSpeech("ev400");
	CMND_SET_MOTION(hAoiL, "\x0097\x00a7\x0082\x00bf07\x0089\x00ef\x0098b01");
	CreateSpeech("ev500");
	CMND_SET_MOTION(hAkaneL, "\x0097\x00a7\x0082\x00bf07\x0089\x00ef\x0098b01");
	CreateSpeech("ev600");
	CMND_MESWIN_UNLOCK();
	CMND_SET_MOTION(hHarunaL, "\x0090U\x0082\x00e8\x008c\x00fc\x0082\x00ab\x008d\x00b601");
	CMND_CHR_TURN_AUTO_TRG(hHarunaL, hKidouL, 0, 7);

	while (CMND_CHR_POS_VAL_IS_MOVING(hHarunaL))
	{
		suspend();
	}

	CMND_SET_MOTION(hHarunaL, "\x0097\x00a7\x0082\x00bf07\x0089\x00ef\x0098b02");
	CreateSpeech("ev700");
	CMND_SET_MOTION(hKidouL, "\x0090U\x0082\x00e8\x008c\x00fc\x0082\x00ab\x008d\x00b601");
	CMND_CHR_TURN_AUTO_TRG(hKidouL, hShinsukeL, 0);

	while (CMND_CHR_POS_VAL_IS_MOVING(hKidouL))
	{
		suspend();
	}

	CMND_SET_MOTION(hKidouL, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b02");
	CreateSpeech("ev800");
	CMND_SET_MOTION(hShinsukeL, "\x0090U\x0082\x00e8\x008c\x00fc\x0082\x00ab\x008d\x00b601");
	CMND_CHR_TURN_AUTO_TRG(hShinsukeL, hKidouL, 0);

	while (CMND_CHR_POS_VAL_IS_MOVING(hShinsukeL))
	{
		suspend();
	}

	CMND_SET_ICON_TO_CHARA(hShinsukeL, "\x0083r\x0083b\x0083N\x0083\x008a01");
	CMND_SET_MOTION(hShinsukeL, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b02");
	CreateSpeech("ev900");
	CMND_CHR_TURN_AUTO_TRG(hTenmaL, hKidouL, 0);
	WaitFrame(1);
	CMND_CHR_TURN_AUTO_TRG(hTsurugiL, hKidouL, 0);
	WaitFrame(2);
	CMND_CHR_TURN_AUTO_TRG(hKageyamaL, hKidouL, 0);
	WaitFrame(1);
	CMND_CHR_TURN_AUTO_TRG(hShindouL, hKidouL, 0);
	WaitFrame(3);
	CMND_CHR_TURN_AUTO_TRG(hKariyaL, hKidouL, 0);
	WaitFrame(2);
	CMND_CHR_TURN_AUTO_TRG(hAmagiL, hKidouL, 0);
	WaitFrame(1);
	CMND_CHR_TURN_AUTO_TRG(hHamanoL, hKidouL, 0);
	WaitFrame(2);
	CMND_SET_MOTION(hKidouL, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b04");
	CreateSpeech("ev1000");
	CMND_SET_ICON_TO_CHARA(hAmagiL, "\x0083r\x0083b\x0083N\x0083\x008a01");
	CMND_SET_MOTION(hAmagiL, "\x008b\x00c1\x0082\x00ad03");
	CreateSpeech("ev1100");
	CMND_SET_MOTION(hKidouL, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b04");
	CreateSpeech("ev1200");
	CMND_SET_ICON_TO_CHARA(hAmagiL, "\x008a\x00be02");
	CMND_SET_ICON_TO_CHARA(hHamanoL, "\x008a\x00be02");
	CMND_SET_ICON_TO_CHARA(hTenmaL, "\x008a\x00be02");
	WaitFrame(60);
	StartBrightFade(SCREEN_A, -1.0, 60);
	CamCtrlExit();
	SetCharaPosAndMotName(hTenmaL, [
		-28.6,
		0.5,
		-7.4000001,
		180
	], "\x0094\x00e6\x0098J01");
	SetCharaPosAndMotName(hAmagiL, [
		-73.599998,
		0.5,
		-7.4000001,
		180
	], "\x0094\x00e6\x0098J01");
	SetCharaPosAndMotName(hShinsukeL, [
		-51.599998,
		0.5,
		2.5999999,
		180
	], "\x0094\x00e6\x0098J01");
	SetCharaPosAndMotName(hHamanoL, [
		-51.599998,
		0.5,
		-7.4000001,
		180
	], "\x0094\x00e6\x0098J01");
	SetCharaPosAndMotName(hShindouL, [
		-51.599998,
		0.5,
		12.6,
		180
	], "\x0091\x00a7\x0090\x00d8\x0082\x00ea\x0097\x00a7\x0082\x00bf");
	SetCharaPosAndMotName(hTsurugiL, [
		-73.599998,
		0.5,
		12.6,
		180
	], "\x0091\x00a7\x0090\x00d8\x0082\x00ea\x0097\x00a7\x0082\x00bf");
	SetCharaPosAndMotName(hKariyaL, [
		-28.6,
		0.5,
		2.5999999,
		180
	], "\x0095G\x0097\x00a7\x0082\x00bf01");
	SetCharaPosAndMotName(hKageyamaL, [
		-73.599998,
		0.5,
		2.5999999,
		180
	], "\x0094\x00e6\x0098J01");
	CMND_CHR_TURN_AUTO_TRG(hKidouL, 0, 90);
	CMND_CHR_TURN_AUTO_TRG(hHarunaL, 0, 90, 7);
	CMND_CHR_TURN_AUTO_TRG(hAoiL, 0, 90, 7);
	CMND_CHR_TURN_AUTO_TRG(hAkaneL, 0, 90, 7);
	WaitFrame(30);
	StartBrightFade(SCREEN_A, 0.0, 60);
	CMND_SET_MOTION(hAmagiL, "\x0082\x00d3\x0082\x00e7\x0082\x00d3\x0082\x00e7\x008e~\x0082\x00dc\x0082\x00e9");
	CMND_SET_MOTION(hHamanoL, "\x0082\x00d3\x0082\x00e7\x0082\x00d3\x0082\x00e7\x008e~\x0082\x00dc\x0082\x00e9");
	CMND_SET_MOTION(hTenmaL, "\x0082\x00d3\x0082\x00e7\x0082\x00d3\x0082\x00e7\x008e~\x0082\x00dc\x0082\x00e9");
	local AmagiProc = function () : ( hAmagiL )
	{
		EvLowMdlMove(hAmagiL, [
			-73.599998,
			0.5,
			-70.0,
			180
		], 185);
		WaitEvLowMdlMoving(hAmagiL);
	};
	local HamanoProc = function () : ( hHamanoL )
	{
		EvLowMdlMove(hHamanoL, [
			-51.599998,
			0.5,
			-70.0,
			180
		], 180);
		WaitEvLowMdlMoving(hHamanoL);
	};
	local TenmaProc = function () : ( hTenmaL )
	{
		EvLowMdlMove(hTenmaL, [
			-28.6,
			0.5,
			-70.0,
			180
		], 175);
		WaitEvLowMdlMoving(hTenmaL);
	};
	InitChildThread(3);
	AddChildThread(AmagiProc);
	AddChildThread(HamanoProc);
	AddChildThread(TenmaProc);
	RunChildThread();
	CreateSpeech("ev1300");
	CreateSpeech("ev1400");
	local AmagiProc = function () : ( hAmagiL )
	{
		WaitFrame(30);
		CMND_SET_MOTION(hAmagiL, "\x0082\x00d3\x0082\x00e7\x0082\x00d3\x0082\x00e7\x008e~\x0082\x00dc\x0082\x00e9");
		EvLowMdlSetRotY(hAmagiL, 0, 70);
		EvLowMdlMove(hAmagiL, [
			-83.599998,
			0.5,
			-70.0,
			0
		], 70);
		WaitEvLowMdlMoving(hAmagiL);
		CMND_SET_MOTION(hAmagiL, "\x0082\x00d3\x0082\x00e7\x0082\x00d3\x0082\x00e7\x008e~\x0082\x00dc\x0082\x00e9");
		EvLowMdlMove(hAmagiL, [
			-83.599998,
			0.5,
			-28.4,
			0
		], 185);
		WaitEvLowMdlMoving(hAmagiL);
		CMND_SET_MOTION(hAmagiL, "\x0095G\x0097\x00a7\x0082\x00bf01");
	};
	local HamanoProc = function () : ( hHamanoL )
	{
		WaitFrame(10);
		CMND_SET_MOTION(hHamanoL, "\x0082\x00d3\x0082\x00e7\x0082\x00d3\x0082\x00e7\x008e~\x0082\x00dc\x0082\x00e9");
		EvLowMdlSetRotY(hHamanoL, 0, 60);
		EvLowMdlMove(hHamanoL, [
			-61.599998,
			0.5,
			-70.0,
			0
		], 60);
		WaitEvLowMdlMoving(hHamanoL);
		CMND_SET_MOTION(hHamanoL, "\x0082\x00d3\x0082\x00e7\x0082\x00d3\x0082\x00e7\x008e~\x0082\x00dc\x0082\x00e9");
		EvLowMdlMove(hHamanoL, [
			-61.599998,
			0.5,
			-7.4000001,
			0
		], 180);
		WaitEvLowMdlMoving(hHamanoL);
		CMND_SET_MOTION(hHamanoL, "\x0094\x00e6\x0098J01");
	};
	local TenmaProc = function () : ( hTenmaL )
	{
		CMND_SET_MOTION(hTenmaL, "\x0082\x00d3\x0082\x00e7\x0082\x00d3\x0082\x00e7\x008e~\x0082\x00dc\x0082\x00e9");
		EvLowMdlSetRotY(hTenmaL, 0, 50);
		EvLowMdlMove(hTenmaL, [
			-38.599998,
			0.5,
			-70.0,
			0
		], 50);
		WaitEvLowMdlMoving(hTenmaL);
		CMND_SET_MOTION(hTenmaL, "\x0082\x00d3\x0082\x00e7\x0082\x00d3\x0082\x00e7\x008e~\x0082\x00dc\x0082\x00e9");
		EvLowMdlMove(hTenmaL, [
			-38.599998,
			0.5,
			-7.4000001,
			0
		], 175);
		WaitEvLowMdlMoving(hTenmaL);
		CMND_SET_MOTION(hTenmaL, "\x0091\x00a7\x0090\x00d8\x0082\x00ea\x0097\x00a7\x0082\x00bf");
	};
	InitChildThread(3);
	AddChildThread(AmagiProc);
	AddChildThread(HamanoProc);
	AddChildThread(TenmaProc);
	RunChildThread();
	CreateSpeech("ev1500");
	CMND_SET_MOTION(hKidouL, "\x0090U\x0082\x00e8\x008c\x00fc\x0082\x00ab\x008d\x00b601");
	CMND_CHR_TURN_AUTO_TRG(hKidouL, hShindouL, 0);

	while (CMND_CHR_POS_VAL_IS_MOVING(hKidouL))
	{
		suspend();
	}

	CMND_SET_MOTION(hKidouL, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b04");
	CreateSpeech("ev1600");
	CMND_SET_MOTION(hShindouL, "\x0094\x00e6\x0098J01\x0096\x00df");

	while (!CMND_CHR_MTN_IS_END(hShindouL))
	{
		suspend();
	}

	CMND_SET_MOTION(hShindouL, "\x0097\x00a7\x0082\x00bf01");
	CMND_CHR_TURN_AUTO_TRG(hShindouL, hKidouL, 0);

	while (CMND_CHR_POS_VAL_IS_MOVING(hShindouL))
	{
		suspend();
	}

	CMND_SET_MOTION(hShindouL, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b02");
	CreateSpeech("ev1700");
	StartBrightFade(SCREEN_A, -1.0, 60);
	local hEvSe = CMND_SND_OPEN_EVENT("evt_036");

	while (CMND_SND_IS_LOADING(hEvSe))
	{
		suspend();
	}

	CamCtrlExit();
	CMND_DELETE_CHARA(hHarunaL);
	CMND_DELETE_CHARA(hAoiL);
	CMND_DELETE_CHARA(hAkaneL);
	local hCam5 = CMND_GET_ACT_CAMERA();
	CamCtrlInit(hCam5);
	CamCtrlSetPosRef(hCam5, [
		-112.9,
		60.200001,
		23.1,
		-88.900002,
		-1.3,
		-47.400002
	]);
	SetCharaPosAndMotName(hTenmaL, [
		-80.0,
		0.5,
		-31.200001,
		-110
	], "\x0091\x00a7\x0090\x00d8\x0082\x00ea\x0097\x00a7\x0082\x00bf");
	SetCharaPosAndMotName(hAmagiL, [
		-98.300003,
		0.5,
		-66.099998,
		-30
	], "\x0095G\x0097\x00a7\x0082\x00bf01");
	SetCharaPosAndMotName(hShinsukeL, [
		-78.400002,
		0.5,
		-47.599998,
		-90
	], "\x0095G\x0097\x00a7\x0082\x00bf01");
	SetCharaPosAndMotName(hHamanoL, [
		-72.739998,
		0.5,
		-63.226002,
		-80
	], "\x0094\x00e6\x0098J01");
	SetCharaPosAndMotName(hShindouL, [
		-90.620003,
		0.5,
		-27.047001,
		-120
	], "\x0097\x00a7\x0082\x00bf04");
	SetCharaPosAndMotName(hTsurugiL, [
		-87.0,
		0.5,
		-63.799999,
		-45
	], "\x0097\x00a7\x0082\x00bf06");
	SetCharaPosAndMotName(hKariyaL, [
		-72.400002,
		0.5,
		-38.799999,
		-105
	], "\x0094\x00e6\x0098J01");
	SetCharaPosAndMotName(hKageyamaL, [
		-93.400002,
		0.5,
		-52.099998,
		-60
	], "\x0091\x00a7\x0090\x00d8\x0082\x00ea\x0097\x00a7\x0082\x00bf");
	CMND_CHR_TURN_AUTO_TRG(hKidouL, 0, 90);
	WaitFrame(30);
	StartBrightFade(SCREEN_A, 0.0, 60);
	CMND_SET_MOTION(hKidouL, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b04");
	CreateSpeech("ev1800");
	CMND_SET_MOTION(hKidouL, "\x0090U\x0082\x00e8\x008c\x00fc\x0082\x00ab\x0089E01");
	CMND_CHR_TURN_AUTO_TRG(hKidouL, 0, 0);

	while (CMND_CHR_POS_VAL_IS_MOVING(hKidouL))
	{
		suspend();
	}

	CMND_CHR_POS_VAL_TRG(hKidouL, [
		-103.403,
		0.5,
		17.771
	], 999, 0, EV_MINI_CHARA_MOVE_SPEED_WALK);
	CMND_SET_CHARA_CULLING(hKidouL, false);
	CreateSpeech("ev1900");
	CMND_SET_MOTION(hTenmaL, "\x0094\x00e6\x0098J01\x0096\x00df");

	while (!CMND_CHR_MTN_IS_END(hTenmaL))
	{
		suspend();
	}

	CMND_SET_MOTION(hTenmaL, "\x0097\x00a7\x0082\x00bf01");
	CMND_CHR_TURN_AUTO_TRG(hTenmaL, hKageyamaL, 0);

	while (CMND_CHR_POS_VAL_IS_MOVING(hTenmaL))
	{
		suspend();
	}

	CMND_SET_MOTION(hTenmaL, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b04");
	CreateSpeech("ev2000");
	CreateSpeech("ev2100");
	CMND_SET_MOTION(hKariyaL, "\x0094\x00e6\x0098J01\x0096\x00df");

	while (!CMND_CHR_MTN_IS_END(hKariyaL))
	{
		suspend();
	}

	CMND_SET_MOTION(hKariyaL, "\x0097\x00a7\x0082\x00bf01");
	CMND_CHR_TURN_AUTO_TRG(hKariyaL, hShinsukeL, 0);

	while (CMND_CHR_POS_VAL_IS_MOVING(hKariyaL))
	{
		suspend();
	}

	CMND_SET_MOTION(hKariyaL, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b04");
	CreateSpeech("ev2200");
	CMND_SET_MOTION(hShinsukeL, "\x0095G\x0097\x00a7\x0082\x00bf01\x0096\x00df");

	while (!CMND_CHR_MTN_IS_END(hShinsukeL))
	{
		suspend();
	}

	CreateSpeech("ev2300");
	CMND_SND_CLOSE(hEvSnd, 90);
	CMND_SND_PLAY(hEvSe);
	CMND_SET_MOTION(hShinsukeL, "\x0082\x00b1\x0082\x00af\x0082\x00e902");

	while (!CMND_CHR_MTN_IS_END(hShinsukeL))
	{
		suspend();
	}

	CMND_SET_ICON_TO_CHARA(hTenmaL, "\x0083r\x0083b\x0083N\x0083\x008a01");
	CMND_SET_ICON_TO_CHARA(hTsurugiL, "\x0083r\x0083b\x0083N\x0083\x008a01");
	CMND_SET_ICON_TO_CHARA(hKageyamaL, "\x0083r\x0083b\x0083N\x0083\x008a01");
	CMND_SET_ICON_TO_CHARA(hKariyaL, "\x0083r\x0083b\x0083N\x0083\x008a01");
	CMND_SET_ICON_TO_CHARA(hShindouL, "\x0083r\x0083b\x0083N\x0083\x008a01");
	CMND_SET_ICON_TO_CHARA(hHamanoL, "\x0083r\x0083b\x0083N\x0083\x008a01");
	CMND_SET_ICON_TO_CHARA(hAmagiL, "\x0083r\x0083b\x0083N\x0083\x008a01");
	CMND_CHR_TURN_AUTO_TRG(hTenmaL, hShinsukeL, 0);
	CMND_CHR_TURN_AUTO_TRG(hShindouL, hShinsukeL, 0);
	WaitFrame(1);
	CMND_CHR_TURN_AUTO_TRG(hTsurugiL, hShinsukeL, 0);
	CMND_CHR_TURN_AUTO_TRG(hHamanoL, hShinsukeL, 0);
	WaitFrame(2);
	CMND_CHR_TURN_AUTO_TRG(hKageyamaL, hShinsukeL, 0);
	CMND_CHR_TURN_AUTO_TRG(hAmagiL, hShinsukeL, 0);
	CreateSpeech("ev2400");
	CMND_SET_MOTION(hShinsukeL, "\x0082\x00b1\x0082\x00af\x0082\x00e901");

	while (!CMND_CHR_MTN_IS_END(hShinsukeL))
	{
		suspend();
	}

	CMND_MESWIN_LOCK();
	CMND_SET_MOTION(hTenmaL, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b03");
	CreateSpeech("ev2500");
	CMND_SET_MOTION(hKageyamaL, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b03");
	CreateSpeech("ev2600");
	CMND_MESWIN_UNLOCK();
	WaitFrame(30);
	StartBrightFade(SCREEN_AB, -1.0, EV_FADE_SLOW);
	SetExitRpgCamera();
	CamCtrlExit();
	CMND_DELETE_CHARA(hShinsukeL);
	CMND_DELETE_CHARA(hTsurugiL);
	CMND_DELETE_CHARA(hKariyaL);
	CMND_DELETE_CHARA(hKageyamaL);
	CMND_DELETE_CHARA(hAmagiL);
	CMND_DELETE_CHARA(hHamanoL);
	CMND_DELETE_CHARA(hShindouL);
	SetDrawAndPause(true);
	CMND_SET_GLOBAL_BIT_FLAG(803);
	CMND_MAP_BGM_OFF();
	ReserveMapJump("mr01i22", [
		0,
		0,
		0,
		0
	], true);
};