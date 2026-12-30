SPrint("Event \x0090M\x008f\x0095\x0082\x00cc\x0092E\x0091\x0096 -- ev42090900");
Event <- function ()
{
	StartBrightFade(SCREEN_A, -1.0, EV_FADE_SLOW);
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

	local hCam1 = CMND_GET_ACT_CAMERA();
	CamCtrlInit(hCam1);
	CamCtrlSetPosRef(hCam1, [
		-120.3,
		43.900002,
		63.099998,
		-74.300003,
		0.5,
		-8.8999996
	]);
	local hKidouL = CMND_GET_CHARA_HANDLE(GET_HANDLE_TYPE_NPC, "evc0043");
	SetDrawAndPause(false);
	local hTenmaL = CMND_GET_CHARA_HANDLE(GET_HANDLE_TYPE_CTRL_PC);
	local hSangokuL = CreateEvLowMdlForNumber("\x0082\x00b3\x0082\x00f1\x0082\x00b2\x0082\x00adL", 1, 902);
	local hKirinoL = CreateEvLowMdlForNumber("\x0082\x00ab\x0082\x00e8\x0082\x00ccL", 3, 902);
	local hAmagiL = CreateEvLowMdlForNumber("\x0082\x00a0\x0082\x00dc\x0082\x00acL", 4, 902);
	local hShinsukeL = CreateEvLowMdlForNumber("\x0082\x00b5\x0082\x00f1\x0082\x00b7\x0082\x00afL", 5, 902);
	local hHamanoL = CreateEvLowMdlForNumber("\x0082\x00cd\x0082\x00dc\x0082\x00ccL", 6, 902);
	local hHayamiL = CreateEvLowMdlForNumber("\x0082\x00cd\x0082\x00e2\x0082\x00ddL", 7, 902);
	local hShindouL = CreateEvLowMdlForNumber("\x0082\x00b5\x0082\x00f1\x0082\x00c7\x0082\x00a4L", 9, 902);
	local hTsurugiL = CreateEvLowMdlForNumber("\x0082\x00c2\x0082\x00e9\x0082\x00acL", 10, 902);
	local hKuramaL = CreateEvLowMdlForNumber("\x0082\x00ad\x0082\x00e7\x0082\x00dcL", 11, 902);
	local hKariyaL = CreateEvLowMdlForNumber("\x0082\x00a9\x0082\x00e8\x0082\x00e2L", 15, 902);
	local hKageyamaL = CreateEvLowMdlForNumber("\x0082\x00a9\x0082\x00b0\x0082\x00e2\x0082\x00dcL", 17, 902);
	local hAoyamaL = CreateEvLowMdlForNumber("\x0082\x00a0\x0082\x00a8\x0082\x00e2\x0082\x00dcL", 26, 902);
	local hIchinoL = CreateEvLowMdlForNumber("\x0082\x00a2\x0082\x00bf\x0082\x00ccL", 29, 902);
	local hAkaneL = CreateEvLowMdlForNumber("\x0082\x00a0\x0082\x00a9\x0082\x00cbL", 37, 905);
	CMND_LOAD_MOTION(hTenmaL, "data/chr/motion/rpg/mot_uz_event01.xc");
	CMND_LOAD_MOTION(hSangokuL, "data/chr/motion/rpg/mot_uz_event01.xc");
	CMND_LOAD_MOTION(hKirinoL, "data/chr/motion/rpg/mot_uz_event01.xc");
	CMND_LOAD_MOTION(hAmagiL, "data/chr/motion/rpg/mot_uz_event01.xc");
	CMND_LOAD_MOTION(hShinsukeL, "data/chr/motion/rpg/mot_uz_event01.xc");
	CMND_LOAD_MOTION(hHamanoL, "data/chr/motion/rpg/mot_uz_event01.xc");
	CMND_LOAD_MOTION(hHayamiL, "data/chr/motion/rpg/mot_uz_event01.xc");
	CMND_LOAD_MOTION(hShindouL, "data/chr/motion/rpg/mot_uz_event01.xc");
	CMND_LOAD_MOTION(hTsurugiL, "data/chr/motion/rpg/mot_uz_event01.xc");
	CMND_LOAD_MOTION(hKuramaL, "data/chr/motion/rpg/mot_uz_event01.xc");
	CMND_LOAD_MOTION(hKariyaL, "data/chr/motion/rpg/mot_uz_event01.xc");
	CMND_LOAD_MOTION(hKageyamaL, "data/chr/motion/rpg/mot_uz_event01.xc");
	CMND_LOAD_MOTION(hAoyamaL, "data/chr/motion/rpg/mot_uz_event01.xc");
	CMND_LOAD_MOTION(hIchinoL, "data/chr/motion/rpg/mot_uz_event01.xc");
	SetCharaPosAndMotName(hTenmaL, [
		-51.599998,
		0.5,
		2.5999999,
		180
	], "\x0097\x00a7\x0082\x00bf01");
	SetCharaPosAndMotName(hSangokuL, [
		-51.599998,
		0.5,
		22.6,
		180
	], "\x0097\x00a7\x0082\x00bf06");
	SetCharaPosAndMotName(hKirinoL, [
		-28.6,
		0.5,
		12.6,
		180
	], "\x0097\x00a7\x0082\x00bf04");
	SetCharaPosAndMotName(hAmagiL, [
		-73.599998,
		0.5,
		12.6,
		180
	], "\x0097\x00a7\x0082\x00bf06");
	SetCharaPosAndMotName(hShinsukeL, [
		-73.599998,
		0.5,
		32.599998,
		180
	], "\x008dl\x0082\x00a6\x008d\x009e\x0082\x00de01");
	SetCharaPosAndMotName(hHamanoL, [
		-51.599998,
		0.5,
		12.6,
		180
	], "\x0097\x00a7\x0082\x00bf04");
	SetCharaPosAndMotName(hHayamiL, [
		-73.599998,
		0.5,
		2.5999999,
		180
	], "\x0097\x00a7\x0082\x00bf05");
	SetCharaPosAndMotName(hShindouL, [
		-28.6,
		0.5,
		22.6,
		180
	], "\x0097\x00a7\x0082\x00bf01");
	SetCharaPosAndMotName(hTsurugiL, [
		-51.599998,
		0.5,
		-7.4000001,
		180
	], "\x0097\x00a7\x0082\x00bf06");
	SetCharaPosAndMotName(hKuramaL, [
		-73.599998,
		0.5,
		22.6,
		180
	], "\x0097\x00a7\x0082\x00bf01");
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
	], "\x0097\x00a7\x0082\x00bf01");
	SetCharaPosAndMotName(hAoyamaL, [
		-73.599998,
		0.5,
		-7.4000001,
		180
	], "\x0097\x00a7\x0082\x00bf01");
	SetCharaPosAndMotName(hIchinoL, [
		-51.599998,
		0.5,
		32.599998,
		180
	], "\x0097\x00a7\x0082\x00bf04");
	SetCharaPosAndMotName(hAkaneL, [
		-109.0,
		0.5,
		-22.5,
		80
	], "\x0097\x00a7\x0082\x00bf07");
	CMND_SET_ENABLE(hTenmaL, true);
	CMND_SET_ENABLE(hSangokuL, true);
	CMND_SET_ENABLE(hKirinoL, true);
	CMND_SET_ENABLE(hAmagiL, true);
	CMND_SET_ENABLE(hShinsukeL, true);
	CMND_SET_ENABLE(hHamanoL, true);
	CMND_SET_ENABLE(hHayamiL, true);
	CMND_SET_ENABLE(hShindouL, true);
	CMND_SET_ENABLE(hTsurugiL, true);
	CMND_SET_ENABLE(hKuramaL, true);
	CMND_SET_ENABLE(hKariyaL, true);
	CMND_SET_ENABLE(hKageyamaL, true);
	CMND_SET_ENABLE(hAoyamaL, true);
	CMND_SET_ENABLE(hIchinoL, true);
	CMND_SET_ENABLE(hAkaneL, true);
	local hKariyaAkuImg = CreateBustup(hKariyaL, "\x0082\x00a9\x0082\x00e8\x0082\x00e2\x0088\x00ab");
	WaitLoading(hKariyaAkuImg);
	WaitLoading(hTenmaL);
	WaitLoading(hSangokuL);
	WaitLoading(hKirinoL);
	WaitLoading(hAmagiL);
	WaitLoading(hShinsukeL);
	WaitLoading(hHamanoL);
	WaitLoading(hHayamiL);
	WaitLoading(hShindouL);
	WaitLoading(hTsurugiL);
	WaitLoading(hKuramaL);
	WaitLoading(hKariyaL);
	WaitLoading(hKageyamaL);
	WaitLoading(hAoyamaL);
	WaitLoading(hIchinoL);
	WaitLoading(hAkaneL);
	CMND_SND_PLAY(hEvSnd);
	StartBrightFade(SCREEN_AB, 0.0, EV_FADE_SLOW);
	CMND_SET_MOTION(hKidouL, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b04");
	CreateSpeech("ev100");
	CMND_SET_ICON_TO_CHARA(hAmagiL, "\x0083r\x0083b\x0083N\x0083\x008a01");
	CMND_CHR_TURN_AUTO_TRG(hAmagiL, hKidouL, 0);

	while (CMND_CHR_POS_VAL_IS_MOVING(hAmagiL))
	{
		suspend();
	}

	CMND_SET_MOTION(hAmagiL, "\x0093{\x0082\x00e803\x0093\x00fc");
	CreateSpeech("ev200");
	CMND_SET_MOTION(hTsurugiL, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b01");
	CreateSpeech("ev300");
	CMND_SET_MOTION(hAmagiL, "\x0090U\x0082\x00e8\x008c\x00fc\x0082\x00ab\x0089E01");
	CMND_CHR_TURN_AUTO_TRG(hAmagiL, 0, 180);
	CMND_SET_MOTION(hTsurugiL, "\x0091\x0096\x0082\x00e8\x0091O02");
	EvLowMdlMove(hTsurugiL, [
		-51.599998,
		0.5,
		-70.0,
		180
	], 70);
	WaitEvLowMdlMoving(hTsurugiL);
	CMND_SET_MOTION(hTsurugiL, "\x0091\x00a7\x0090\x00d8\x0082\x00ea\x0097\x00a7\x0082\x00bf");
	CreateSpeech("ev400");
	CMND_CHR_POS_VAL_TRG(hTenmaL, [
		-51.599998,
		0.5,
		-7.4000001,
		180
	], 999, 0, EV_MINI_CHARA_MOVE_SPEED_RUN);
	CMND_SET_MOTION(hTenmaL, "\x0091\x0096\x0082\x00e8\x0091O02");
	local NishikiProc = function () : ( hAoyamaL )
	{
		DashTurn(hAoyamaL, [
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
		], "\x0091\x0096\x0082\x00e8\x0091O02", "\x0091\x00a7\x0090\x00d8\x0082\x00ea\x0097\x00a7\x0082\x00bf", 0.44999999);
	};
	local TenmaProc = function () : ( hTenmaL )
	{
		DashTurn(hTenmaL, [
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
		], "\x0091\x0096\x0082\x00e8\x0091O02", "\x0091\x00a7\x0090\x00d8\x0082\x00ea\x0097\x00a7\x0082\x00bf", 0.60000002);
	};
	local TsurugiProc = function () : ( hTsurugiL )
	{
		CMND_SET_MOTION(hTsurugiL, "\x0091\x0096\x0082\x00e8\x0091O02", 10.0);
		EvLowMdlSetRotY(hTsurugiL, 0, 20);
		EvLowMdlMove(hTsurugiL, [
			-61.599998,
			0.5,
			-70.0,
			0
		], 10);
		WaitEvLowMdlMoving(hTsurugiL);
		CMND_SET_MOTION(hTsurugiL, "\x0091\x0096\x0082\x00e8\x0091O02");
		EvLowMdlMove(hTsurugiL, [
			-61.599998,
			0.5,
			2.5999999,
			0
		], 70);
		WaitEvLowMdlMoving(hTsurugiL);
		CMND_SET_MOTION(hTsurugiL, "\x0094\x00e6\x0098J01");
	};
	InitChildThread(4);
	AddChildThread(NishikiProc);
	AddChildThread(TenmaProc);
	AddChildThread(KageyamaProc);
	AddChildThread(TsurugiProc);
	RunChildThread();
	CamCtrlExit();
	local hCam2 = CMND_GET_ACT_CAMERA();
	CamCtrlInit(hCam2);
	CamCtrlSetPosRef(hCam2, [
		-96.099998,
		35.700001,
		87.300003,
		-57.200001,
		-3.0,
		19.4
	]);
	CMND_MESWIN_LOCK();
	CMND_SET_MOTION(hKariyaL, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b02");
	CreateSpeech("ev500");
	CMND_SET_MOTION(hKirinoL, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b02");
	CreateSpeech("ev600");
	CMND_MESWIN_UNLOCK();
	CMND_SET_MOTION(hKariyaL, "\x0090U\x0082\x00e8\x008c\x00fc\x0082\x00ab\x008d\x00b601");
	CMND_CHR_TURN_AUTO_TRG(hKariyaL, hKirinoL, 0);

	while (CMND_CHR_POS_VAL_IS_MOVING(hKariyaL))
	{
		suspend();
	}

	CMND_SET_MOTION(hKariyaL, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b04");
	CreateSpeech("ev700");
	CMND_SET_MOTION(hKariyaL, "\x0090U\x0082\x00e8\x008c\x00fc\x0082\x00ab\x0089E01");
	CMND_CHR_TURN_AUTO_TRG(hKariyaL, 0, 180);
	CMND_CHR_POS_VAL_TRG(hHayamiL, [
		-73.599998,
		0.5,
		-7.4000001,
		180
	], 999, 0, EV_MINI_CHARA_MOVE_SPEED_WALK);
	CMND_SET_MOTION(hHayamiL, "\x0095\x00e0\x0082\x00ab\x0091O01");
	CMND_CHR_POS_VAL_TRG(hHamanoL, [
		-51.599998,
		0.5,
		-7.4000001,
		180
	], 999, 0, EV_MINI_CHARA_MOVE_SPEED_WALK);
	CMND_SET_MOTION(hHamanoL, "\x0095\x00e0\x0082\x00ab\x0091O01");
	CMND_CHR_POS_VAL_TRG(hKariyaL, [
		-28.6,
		0.5,
		-7.4000001,
		180
	], 999, 0, EV_MINI_CHARA_MOVE_SPEED_WALK);
	CMND_SET_MOTION(hKariyaL, "\x0095\x00e0\x0082\x00ab\x0091O01");

	while (CMND_CHR_POS_VAL_IS_MOVING(hHamanoL))
	{
		suspend();
	}

	CMND_SET_MOTION(hHamanoL, "\x0097\x00a7\x0082\x00bf01");

	while (CMND_CHR_POS_VAL_IS_MOVING(hHayamiL))
	{
		suspend();
	}

	CMND_SET_MOTION(hHayamiL, "\x0097\x00a7\x0082\x00bf01");

	while (CMND_CHR_POS_VAL_IS_MOVING(hKariyaL))
	{
		suspend();
	}

	CMND_SET_MOTION(hKariyaL, "\x0097\x00a7\x0082\x00bf01");
	WaitFrame(60);
	local HayamiProc = function () : ( hHayamiL )
	{
		CMND_SET_MOTION(hHayamiL, "\x0091\x0096\x0082\x00e8\x0091O02");
		EvLowMdlMove(hHayamiL, [
			-73.599998,
			0.5,
			-70.0,
			180
		], 70);
		WaitEvLowMdlMoving(hHayamiL);
		CMND_SET_MOTION(hHayamiL, "\x0091\x00a7\x0090\x00d8\x0082\x00ea\x0097\x00a7\x0082\x00bf");
	};
	local HamanoProc = function () : ( hHamanoL )
	{
		CMND_SET_MOTION(hHamanoL, "\x0091\x0096\x0082\x00e8\x0091O02");
		EvLowMdlMove(hHamanoL, [
			-51.599998,
			0.5,
			-70.0,
			180
		], 80);
		WaitEvLowMdlMoving(hHamanoL);
		CMND_SET_MOTION(hHamanoL, "\x0091\x00a7\x0090\x00d8\x0082\x00ea\x0097\x00a7\x0082\x00bf");
	};
	local KariyaProc = function () : ( hKariyaL )
	{
		CMND_SET_MOTION(hKariyaL, "\x0091\x0096\x0082\x00e8\x0091O02");
		EvLowMdlMove(hKariyaL, [
			-28.6,
			0.5,
			-70.0,
			180
		], 95);
		WaitEvLowMdlMoving(hKariyaL);
		CMND_SET_MOTION(hKariyaL, "\x0094\x00e6\x0098J01");
	};
	InitChildThread(3);
	AddChildThread(HayamiProc);
	AddChildThread(HamanoProc);
	AddChildThread(KariyaProc);
	RunChildThread();
	CMND_SET_MOTION(hKirinoL, "\x0090U\x0082\x00e8\x008c\x00fc\x0082\x00ab\x008d\x00b601");
	CMND_CHR_TURN_AUTO_TRG(hKirinoL, 0, -45);

	while (CMND_CHR_POS_VAL_IS_MOVING(hKirinoL))
	{
		suspend();
	}

	CMND_SET_MOTION(hKirinoL, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b02");
	CreateSpeech("ev800");
	CMND_SET_MOTION(hAmagiL, "\x0090U\x0082\x00e8\x008c\x00fc\x0082\x00ab\x0089E01");
	CMND_CHR_TURN_AUTO_TRG(hAmagiL, hKirinoL, 0);

	while (CMND_CHR_POS_VAL_IS_MOVING(hAmagiL))
	{
		suspend();
	}

	CMND_SET_MOTION(hAmagiL, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b03");
	CreateSpeech("ev900");
	CMND_SET_MOTION(hIchinoL, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b04");
	CreateSpeech("ev1000");
	CMND_SET_MOTION(hSangokuL, "\x0090U\x0082\x00e8\x008c\x00fc\x0082\x00ab\x008d\x00b601");
	CMND_CHR_TURN_AUTO_TRG(hSangokuL, hIchinoL, 0);
	CMND_SET_MOTION(hKuramaL, "\x0090U\x0082\x00e8\x008c\x00fc\x0082\x00ab\x0089E01");
	CMND_CHR_TURN_AUTO_TRG(hKuramaL, hIchinoL, 0);
	CMND_SET_MOTION(hShindouL, "\x0090U\x0082\x00e8\x008c\x00fc\x0082\x00ab\x008d\x00b601");
	CMND_CHR_TURN_AUTO_TRG(hShindouL, hIchinoL, 0);
	CMND_SET_MOTION(hAmagiL, "\x0090U\x0082\x00e8\x008c\x00fc\x0082\x00ab\x0089E01");
	CMND_CHR_TURN_AUTO_TRG(hAmagiL, hIchinoL, 0);
	CMND_SET_MOTION(hKirinoL, "\x0090U\x0082\x00e8\x008c\x00fc\x0082\x00ab\x0089E01");
	CMND_CHR_TURN_AUTO_TRG(hKirinoL, hIchinoL, 0);

	while (CMND_CHR_POS_VAL_IS_MOVING(hSangokuL))
	{
		suspend();
	}

	CMND_MESWIN_LOCK();
	CMND_SET_MOTION(hIchinoL, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b04");
	CreateSpeech("ev1100");
	CMND_SET_MOTION(hAmagiL, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b03");
	CreateSpeech("ev1200");
	CMND_MESWIN_UNLOCK();
	CMND_SET_MOTION(hTsurugiL, "\x0094\x00e6\x0098J01\x0096\x00df");

	while (!CMND_CHR_MTN_IS_END(hTsurugiL))
	{
		suspend();
	}

	CMND_SET_MOTION(hTsurugiL, "\x0097\x00a7\x0082\x00bf06");
	CMND_CHR_TURN_AUTO_TRG(hTsurugiL, hIchinoL, 0);

	while (CMND_CHR_POS_VAL_IS_MOVING(hShindouL))
	{
		suspend();
	}

	CMND_MESWIN_LOCK();
	CMND_SET_MOTION(hTsurugiL, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b02");
	CreateSpeech("ev1300");
	CMND_SET_MOTION(hShindouL, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b04");
	CreateSpeech("ev1400");
	CMND_SET_MOTION(hSangokuL, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b02");
	CreateSpeech("ev1500");
	CMND_SET_MOTION(hShindouL, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b03");
	CreateSpeech("ev1600");
	CMND_MESWIN_UNLOCK();
	CMND_SET_MOTION(hSangokuL, "\x0090U\x0082\x00e8\x008c\x00fc\x0082\x00ab\x0089E01");
	CMND_CHR_TURN_AUTO_TRG(hSangokuL, 0, 180);
	CMND_SET_MOTION(hKuramaL, "\x0090U\x0082\x00e8\x008c\x00fc\x0082\x00ab\x008d\x00b601");
	CMND_CHR_TURN_AUTO_TRG(hKuramaL, 0, 180);
	CMND_SET_MOTION(hShindouL, "\x0090U\x0082\x00e8\x008c\x00fc\x0082\x00ab\x0089E01");
	CMND_CHR_TURN_AUTO_TRG(hShindouL, 0, 180);
	CMND_SET_MOTION(hAmagiL, "\x0090U\x0082\x00e8\x008c\x00fc\x0082\x00ab\x008d\x00b601");
	CMND_CHR_TURN_AUTO_TRG(hAmagiL, 0, 180);
	CMND_SET_MOTION(hKirinoL, "\x0090U\x0082\x00e8\x008c\x00fc\x0082\x00ab\x0089E01");
	CMND_CHR_TURN_AUTO_TRG(hKirinoL, 0, 180);

	while (CMND_CHR_POS_VAL_IS_MOVING(hSangokuL))
	{
		suspend();
	}

	CreateSpeech("ev1700");
	CMND_SET_MOTION(hShinsukeL, "\x0090U\x0082\x00e8\x008c\x00fc\x0082\x00ab\x0089E01");
	CMND_CHR_TURN_AUTO_TRG(hShinsukeL, 0, 0);

	while (CMND_CHR_POS_VAL_IS_MOVING(hShinsukeL))
	{
		suspend();
	}

	CMND_CHR_POS_VAL_TRG(hShinsukeL, [
		-78.599998,
		0.5,
		72.599998,
		0
	], 999, 0, EV_MINI_CHARA_MOVE_SPEED_RUN);
	WaitFrame(70);
	local hEvSnd2 = CMND_SND_GET_BGM_SNDID();
	CMND_SND_CLOSE(hEvSnd2, 90);
	StartBrightFade(SCREEN_A, -1.0, 60);
	WaitFrame(30);
	CamCtrlExit();
	CMND_DELETE_CHARA(hAoyamaL);
	CMND_DELETE_CHARA(hIchinoL);
	CMND_DELETE_CHARA(hShinsukeL);
	CMND_DELETE_CHARA(hTsurugiL);
	CMND_DELETE_CHARA(hSangokuL);
	CMND_DELETE_CHARA(hKariyaL);
	CMND_DELETE_CHARA(hKirinoL);
	CMND_DELETE_CHARA(hShindouL);
	local hCam3 = CMND_GET_ACT_CAMERA();
	CamCtrlInit(hCam3);
	CamCtrlSetPosRef(hCam3, [
		-133.2,
		41.599998,
		23.799999,
		-87.199997,
		-2.0999999,
		-48.400002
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
	SetCharaPosAndMotName(hHamanoL, [
		-74.5,
		0.5,
		-51.5,
		-80
	], "\x0094\x00e6\x0098J01");
	SetCharaPosAndMotName(hKuramaL, [
		-90.0,
		0.5,
		-37.599998,
		-90
	], "\x0095G\x0097\x00a7\x0082\x00bf01");
	SetCharaPosAndMotName(hHayamiL, [
		-87.0,
		0.5,
		-63.799999,
		-45
	], "\x0094\x00e6\x0098J01");
	SetCharaPosAndMotName(hKageyamaL, [
		-62.400002,
		0.5,
		-38.799999,
		-105
	], "\x0091\x00a7\x0090\x00d8\x0082\x00ea\x0097\x00a7\x0082\x00bf");
	SetCharaPosAndMotName(hKidouL, [
		-103.0,
		0.5,
		-34.0,
		90
	], "\x0097\x00a7\x0082\x00bf06");
	SetCharaPosAndMotName(hAkaneL, [
		-109.0,
		0.5,
		-22.5,
		120
	], "\x0097\x00a7\x0082\x00bf07");
	local defBgmID = CMND_SND_GET_DEF_BGMID();
	local hMapSnd = CMND_SND_OPEN_BGM(defBgmID);

	while (CMND_SND_IS_LOADING(hMapSnd))
	{
		suspend();
	}

	CMND_SND_PLAY(hMapSnd);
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
		-103.0,
		0.5,
		30.0,
		0
	], 999, 0, EV_MINI_CHARA_MOVE_SPEED_WALK);
	CMND_MESWIN_LOCK();
	CreateSpeech("ev1900");
	CreateSpeech("ev2000");
	CMND_MESWIN_UNLOCK();
	CMND_SET_MOTION(hTenmaL, "\x0094\x00e6\x0098J01\x0096\x00df");

	while (!CMND_CHR_MTN_IS_END(hTenmaL))
	{
		suspend();
	}

	CMND_SET_MOTION(hTenmaL, "\x0097\x00a7\x0082\x00bf01");

	while (!CMND_CHR_MTN_IS_END(hTenmaL))
	{
		suspend();
	}

	CMND_SET_MOTION(hTenmaL, "\x008c\x00a9\x0093n\x0082\x00b701");
	CreateSpeech("ev2100");
	local AmagiProc = function () : ( hAmagiL )
	{
		CMND_SET_MOTION(hAmagiL, "\x0095G\x0097\x00a7\x0082\x00bf01\x0096\x00df");

		while (!CMND_CHR_MTN_IS_END(hAmagiL))
		{
			suspend();
		}

		CMND_SET_MOTION(hAmagiL, "\x0097\x00a7\x0082\x00bf01");

		while (!CMND_CHR_MTN_IS_END(hAmagiL))
		{
			suspend();
		}

	};
	local HamanoProc = function () : ( hHamanoL )
	{
		CMND_SET_MOTION(hHamanoL, "\x0094\x00e6\x0098J01\x0096\x00df");

		while (!CMND_CHR_MTN_IS_END(hHamanoL))
		{
			suspend();
		}

		CMND_SET_MOTION(hHamanoL, "\x0097\x00a7\x0082\x00bf01");

		while (!CMND_CHR_MTN_IS_END(hHamanoL))
		{
			suspend();
		}

	};
	local KuramaProc = function () : ( hKuramaL )
	{
		CMND_SET_MOTION(hKuramaL, "\x0095G\x0097\x00a7\x0082\x00bf01\x0096\x00df");

		while (!CMND_CHR_MTN_IS_END(hKuramaL))
		{
			suspend();
		}

		CMND_SET_MOTION(hKuramaL, "\x0097\x00a7\x0082\x00bf01");

		while (!CMND_CHR_MTN_IS_END(hKuramaL))
		{
			suspend();
		}

	};
	local HayamiProc = function () : ( hHayamiL )
	{
		CMND_SET_MOTION(hHayamiL, "\x0094\x00e6\x0098J01\x0096\x00df");

		while (!CMND_CHR_MTN_IS_END(hHayamiL))
		{
			suspend();
		}

		CMND_SET_MOTION(hHayamiL, "\x0097\x00a7\x0082\x00bf01");

		while (!CMND_CHR_MTN_IS_END(hHayamiL))
		{
			suspend();
		}

	};
	local KageyamaProc = function () : ( hKageyamaL )
	{
		CMND_SET_MOTION(hKageyamaL, "\x0094\x00e6\x0098J01\x0096\x00df");

		while (!CMND_CHR_MTN_IS_END(hKageyamaL))
		{
			suspend();
		}

		CMND_SET_MOTION(hKageyamaL, "\x0097\x00a7\x0082\x00bf01");

		while (!CMND_CHR_MTN_IS_END(hKageyamaL))
		{
			suspend();
		}

	};
	InitChildThread(5);
	AddChildThread(AmagiProc);
	AddChildThread(HamanoProc);
	AddChildThread(KuramaProc);
	AddChildThread(HayamiProc);
	AddChildThread(KageyamaProc);
	RunChildThread();
	CMND_MESWIN_LOCK();
	CMND_SET_MOTION(hKageyamaL, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b04");
	CreateSpeech("ev2200");
	CMND_SET_MOTION(hAkaneL, "\x0097\x00a7\x0082\x00bf07\x0089\x00ef\x0098b02");
	CreateSpeech("ev2300");
	CMND_MESWIN_UNLOCK();
	CMND_SET_ICON_TO_CHARA(hTenmaL, "\x0083r\x0083b\x0083N\x0083\x008a01");
	CMND_SET_ICON_TO_CHARA(hAmagiL, "\x0083r\x0083b\x0083N\x0083\x008a01");
	CMND_SET_ICON_TO_CHARA(hHamanoL, "\x0083r\x0083b\x0083N\x0083\x008a01");
	CMND_SET_ICON_TO_CHARA(hKuramaL, "\x0083r\x0083b\x0083N\x0083\x008a01");
	CMND_SET_ICON_TO_CHARA(hHayamiL, "\x0083r\x0083b\x0083N\x0083\x008a01");
	CMND_SET_ICON_TO_CHARA(hKageyamaL, "\x0083r\x0083b\x0083N\x0083\x008a01");
	CMND_CHR_TURN_AUTO_TRG(hTenmaL, hAkaneL, 0);
	CMND_CHR_TURN_AUTO_TRG(hAmagiL, hAkaneL, 0);
	CMND_CHR_TURN_AUTO_TRG(hHamanoL, hAkaneL, 0);
	CMND_CHR_TURN_AUTO_TRG(hKuramaL, hAkaneL, 0);
	CMND_CHR_TURN_AUTO_TRG(hHayamiL, hAkaneL, 0);
	CMND_CHR_TURN_AUTO_TRG(hKageyamaL, hAkaneL, 0);

	while (CMND_CHR_POS_VAL_IS_MOVING(hKuramaL))
	{
		suspend();
	}

	CMND_MESWIN_LOCK();
	CMND_SET_MOTION(hKuramaL, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b03");
	CreateSpeech("ev2400");
	CMND_SET_MOTION(hHayamiL, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b03");
	CreateSpeech("ev2500");
	CMND_MESWIN_UNLOCK();
	RemoveParty_Message("para_cp0005", false);
	CMND_MESWIN_LOCK();
	CMND_SET_MOTION(hTenmaL, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b02");
	CreateSpeech("ev2600");
	CMND_SET_MOTION(hKageyamaL, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b04");
	CreateSpeech("ev2700");
	CMND_SET_ICON_TO_CHARA(hTenmaL, "\x0082\x00d0\x0082\x00e7\x0082\x00df\x0082\x00ab01");
	CMND_SET_MOTION(hTenmaL, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b02");
	CreateSpeech("ev2800");
	CMND_MESWIN_UNLOCK();
	SetGameSubPhase(90020040, true, EV_FADE_SLOW, -1.0, SCREEN_AB);
	SetExitRpgCamera();
	CamCtrlExit();
	CMND_DELETE_CHARA(hAmagiL);
	CMND_DELETE_CHARA(hHamanoL);
	CMND_DELETE_CHARA(hKuramaL);
	CMND_DELETE_CHARA(hHayamiL);
	CMND_DELETE_CHARA(hKageyamaL);
	CMND_DELETE_CHARA(hKidouL);
	CMND_DELETE_CHARA(hAkaneL);
	CMND_SET_GLOBAL_BIT_FLAG(812);
	ReserveMapJump("mr01i21", [
		-80.0,
		0.5,
		-31.200001,
		0
	]);
};

