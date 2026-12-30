SPrint("Event \x0089~\x0093\x00b0\x0082\x00cc\x0082\x00a8\x008eg\x0082\x00a2\x008fI\x0082\x00ed\x0082\x00e8 -- ev42060900");
Event <- function ()
{

	if (!CMND_GET_GLOBAL_BIT_FLAG(538))
	{
		ev42060900_10();
	}
	else
	{
		ev42060900_20();
	}

};
ev42060900_10 <- function ()
{
	StartBrightFade(SCREEN_AB, -1.0, EV_FADE_SLOW);
	local hEvSe = CMND_SND_OPEN_EVENT("evt_030");

	while (CMND_SND_IS_LOADING(hEvSe))
	{
		suspend();
	}

	SetDrawAndPause(false);
	local hCam1 = CMND_GET_ACT_CAMERA();
	CamCtrlInit(hCam1);
	CamCtrlSetPosRef(hCam1, [
		21.4,
		46.299999,
		18.5,
		38.639999,
		1.8,
		-75.0
	]);
	local hTenmaL = CMND_GET_CHARA_HANDLE(GET_HANDLE_TYPE_CTRL_PC);
	local hEndouL = CMND_GET_CHARA_HANDLE(GET_HANDLE_TYPE_NPC, "evc0011");
	local hKeitai = CMND_CREATE_CHARA(3, "\x0082\x00a6\x0082\x00f1\x0082\x00c7\x0082\x00a4\x0082\x00af\x0082\x00a2\x0082\x00bd\x0082\x00a2", "data/chr/model/itm/itm0003.xc", "dmy");
	CMND_LOAD_MOTION(hEndouL, "data/chr/motion/rpg/mot_uz_event01.xc");
	WaitLoading(hKeitai);
	local hTenmaImg = CreateBustup(hTenmaL, "\x0082\x00c4\x0082\x00f1\x0082\x00dc\x008a\x00e7");
	WaitLoading(hTenmaImg);
	local hEndoImg = CreateBustup(hEndouL, "\x0082\x00a6\x0082\x00f1\x0082\x00c7\x0082\x00a4\x008a\x00e7");
	WaitLoading(hEndoImg);
	SetCharaPosAndMotName(hEndouL, [
		47,
		0.0,
		-92,
		-35
	], "\x0097\x00a7\x0082\x00bf04");
	SetCharaPosAndMotName(hTenmaL, [
		33.5,
		0.0,
		-83.599998,
		145
	], "\x0097\x00a7\x0082\x00bf01");
	CMND_SET_PARENT(hKeitai, hEndouL, "r_a4");
	CMND_SET_MOTION(hKeitai, "\x0097\x00a7\x0082\x00bf02");
	CMND_SET_ENABLE(hTenmaL, true);
	CMND_SET_ENABLE(hEndouL, true);
	CMND_SET_ENABLE(hKeitai, true);
	StartBrightFade(SCREEN_AB, 0.0, EV_FADE_SLOW);
	CMND_SET_MOTION(hEndouL, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b02");
	CMND_MESWIN_LOCK();
	CreateSpeech("ev100");

	if (CMND_GET_GAME_VERSION() == GAME_VER_DR)
	{

		if (CMND_GET_GLOBAL_BIT_FLAG(510))
		{
			RunGetItem("ihd0004", 1);
		}
		else
		{
			RunGetItem("ihs0004", 1);
		}
	}
	else
	{

		if (CMND_GET_GLOBAL_BIT_FLAG(510))
		{
			RunGetItem("iho0005", 1);
		}
		else
		{
			RunGetItem("ihs0015", 1);
		}
	}

	CMND_SET_MOTION(hTenmaL, "\x0082\x00a4\x0082\x00c8\x0082\x00b8\x0082\x00ad01", 2);
	CreateSpeech("ev200");
	CMND_MESWIN_UNLOCK();
	CMND_SET_MOTION(hTenmaL, "\x0094\x00df\x0082\x00b5\x0082\x00de03", 2);
	CMND_SET_MOTION(hEndouL, "\x008c\x00a9\x008f\x00e3\x0082\x00b0\x0082\x00e901");
	WaitFrame(120);
	CMND_SET_MOTION(hEndouL, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b01");
	CMND_MESWIN_LOCK();
	CreateSpeech("ev300");
	CMND_SET_MOTION(hTenmaL, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b03");
	CMND_SET_ICON_TO_CHARA(hTenmaL, "\x0083\x008b\x0083\x0093\x0083\x008b\x0083\x009301");
	CreateSpeech("ev400");
	CMND_SET_MOTION(hEndouL, "\x0082\x00a4\x0082\x00c8\x0082\x00b8\x0082\x00ad01");
	CreateSpeech("ev500");
	CMND_SET_MOTION(hEndouL, "\x0093d\x0098b01");
	CMND_SET_MOTION(hKeitai, "\x0097\x00a7\x0082\x00bf01\x0093\x00fc");
	WaitFrame(60);
	CMND_SND_PLAY(hEvSe);
	WaitFrame(60);
	CreateSpeech("ev600");
	CMND_SET_MOTION(hEndouL, "\x0093d\x0098b01\x0096\x00df");
	CMND_SET_MOTION(hKeitai, "\x0097\x00a7\x0082\x00bf02\x0093\x00fc");
	WaitFrame(30);
	CMND_SND_CLOSE(hEvSe);
	hEvSe = CMND_SND_OPEN_EVENT("evt_030");

	while (CMND_SND_IS_LOADING(hEvSe))
	{
		suspend();
	}

	CMND_SND_PLAY(hEvSe);
	CMND_SET_MOTION(hTenmaL, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b01");
	CreateSpeech("ev700");
	CMND_SET_MOTION(hEndouL, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b02");
	CreateSpeech("ev800");
	CMND_MESWIN_UNLOCK();
	WaitFrame(10);
	CMND_SET_ICON_TO_CHARA(hTenmaL, "\x0083r\x0083b\x0083N\x0083\x008a01");
	WaitFrame(85);
	CMND_SET_MOTION(hTenmaL, "\x008b\x00c1\x0082\x00ad03");
	CreateSpeech("ev900");
	WaitFrame(30);
	StartBrightFade(SCREEN_AB, -1.0, EV_FADE_SLOW);
	CMND_DELETE_CHARA(hEndouL);
	CMND_DELETE_CHARA(hKeitai);
	CMND_SET_GLOBAL_BIT_FLAG(538);
	CMND_MAP_BGM_OFF();

	if (CMND_GET_GAME_VERSION() == GAME_VER_DR)
	{
		ReserveMapJump("me01i04d", [
			0,
			0,
			0,
			0
		], true);
	}
	else
	{
		ReserveMapJump("me01i04s", [
			0,
			0,
			0,
			0
		], true);
	}

};
ev42060900_20 <- function ()
{
	local hMapSnd = CMND_SND_GET_BGM_SNDID();
	CMND_SND_CLOSE(hMapSnd);
	local off_bit = CMND_GET_DRAW_OFF_BIT();
	CMND_SET_DRAW_OFF_BIT(off_bit | OFF_RPG);

	while (CMND_SND_IS_PLAYING(hMapSnd))
	{
		suspend();
	}

	StartBlackFadeOut(SCREEN_AB, 0.0);
	StartBrightFade(SCREEN_AB, 0.0, EV_FADE_NORMAL);

	if (CMND_GET_GAME_VERSION() == GAME_VER_DR)
	{
		PlayMovie("scene20-b", "a4m20b", false, false, false);
	}
	else
	{
		PlayMovie("scene20-a", "a4m20a", false, false, false);
	}

	StartBrightFade(SCREEN_AB, -1.0, EV_FADE_NORMAL);
	StartBlackFadeIn(SCREEN_AB, 0.0);
	CMND_SET_DRAW_OFF_BIT(off_bit);
	local hCam2 = CMND_GET_ACT_CAMERA();
	CamCtrlInit(hCam2);
	CamCtrlSetPosRef(hCam2, [
		312.10001,
		51.299999,
		35.599998,
		307.29999,
		6.9000001,
		-29.6
	]);
	local hTenmaL = CMND_GET_CHARA_HANDLE(GET_HANDLE_TYPE_CTRL_PC);
	local hEndouL = CreateEvLowMdlForCharaNo_NPCOnly("\x0082\x00a6\x0082\x00f1\x0082\x00c7\x0082\x00a4L", 1);
	local hFuyukaL = CreateEvLowMdlForCharaNo_NPCOnly("\x0082\x00d3\x0082\x00e4\x0082\x00a9L", 79);
	local hNatsumiL = CreateEvLowMdlForCharaNo_NPCOnly("\x0082\x00c8\x0082\x00c2\x0082\x00ddL", 5);
	SetCharaPosAndMotName(hEndouL, [
		308.79999,
		-2.8,
		-59.099998,
		-10
	], "\x0097\x00a7\x0082\x00bf01");
	SetCharaPosAndMotName(hTenmaL, [
		298.89999,
		0.30000001,
		-54.0,
		-2
	], "\x0097\x00a7\x0082\x00bf01");
	SetCharaPosAndMotName(hFuyukaL, [
		306.0,
		0.30000001,
		-33.700001,
		180
	], "\x0097\x00a7\x0082\x00bf07");
	SetCharaPosAndMotName(hNatsumiL, [
		306.0,
		0.30000001,
		-33.700001,
		180
	], "\x0097\x00a7\x0082\x00bf07");
	local hTenmaH;
	local hEndouH;
	local hFuyukaH;
	local hNatsumiH;
	CMND_SET_ENABLE(hTenmaL, true);
	CMND_SET_ENABLE(hEndouL, true);

	if (CMND_GET_GAME_VERSION() == GAME_VER_DR)
	{
		CMND_SET_ENABLE(hFuyukaL, true);
		CMND_SET_ENABLE(hNatsumiL, false);
		WaitLoading(hFuyukaL);
	}
	else
	{
		CMND_SET_ENABLE(hFuyukaL, false);
		CMND_SET_ENABLE(hNatsumiL, true);
		WaitLoading(hNatsumiL);
	}

	WaitLoading(hEndouL);
	local hEvSnd = CMND_SND_OPEN_BGM("M_18");

	while (CMND_SND_IS_LOADING(hEvSnd))
	{
		suspend();
	}

	CMND_SND_PLAY(hEvSnd);
	StartBrightFade(SCREEN_AB, 0.0, 100.0);
	WaitFrame(60);

	if (CMND_GET_GAME_VERSION() == GAME_VER_DR)
	{
		StartStandEvent();
		hTenmaH = CreateEvHiMdlForManipChara("\x0082\x00c4\x0082\x00f1\x0082\x00dcH");
		hEndouH = CreateEvHiMdlForCharaNo_NPCOnly("\x0082\x00a6\x0082\x00f1\x0082\x00c7\x0082\x00a4H", 1);
		hFuyukaH = CreateEvHiMdlForCharaNo_NPCOnly("\x0082\x00d3\x0082\x00e4\x0082\x00a9H", 79);
		SetHiMdlPosAndMotID(hTenmaH, EV_CHARA_POS_LEFT, [
			11,
			1,
			1
		], "cp0008");
		SetHiMdlPosAndMotID(hEndouH, EV_CHARA_POS_LEFT, [
			11,
			2,
			2
		], "cn0001");
		SetHiMdlPosAndMotID(hFuyukaH, EV_CHARA_POS_RIGHT, [
			11,
			2,
			2
		], "cn0079");
		StandEventCharaFadeWait([
			hTenmaH,
			hFuyukaH
		], 1.0);
		WaitFrame(10);
		CMND_MESWIN_LOCK();
		CreateSpeech("ev1000d", 0, true);
		StandEventCharaFadeWait(hTenmaH, 0.0);
		StandEventCharaFadeWait(hEndouH, 1.0);
		CreateSpeech("ev1100d");

		if (CMND_GET_GLOBAL_BIT_FLAG(510))
		{
			SetHiMdlPosAndMotID(hFuyukaH, EV_CHARA_POS_RIGHT, [
				11,
				1,
				4
			], "cn0079");
			CreateSpeech("ev1300d", 0, true);
		}
		else
		{
			CreateSpeech("ev1200d", 0, true);
		}

		StandEventCharaFadeWait(hEndouH, 0.0);
		StandEventCharaFadeWait(hTenmaH, 1.0);
		SetHiMdlPosAndMotID(hFuyukaH, EV_CHARA_POS_RIGHT, [
			11,
			1,
			1
		], "cn0079");
		CreateSpeech("ev1400d", 0, true);
		StandEventCharaFadeWait(hFuyukaH, 0.0);
		CreateSpeech("ev1500d");
		StandEventCharaFadeWait(hTenmaH, 0.0);
		CMND_MESWIN_UNLOCK();
		StartBrightFade(SCREEN_AB, -1.0, EV_FADE_SLOW);
		EndStandEvent();
		WaitFrame(10);
		CMND_DELETE_CHARA(hTenmaH);
		CMND_DELETE_CHARA(hEndouH);
		CMND_DELETE_CHARA(hFuyukaH);
		CMND_DELETE_CHARA(hEndouL);
		CMND_DELETE_CHARA(hFuyukaL);
	}
	else
	{
		StartStandEvent();
		hTenmaH = CreateEvHiMdlForManipChara("\x0082\x00c4\x0082\x00f1\x0082\x00dcH");
		hEndouH = CreateEvHiMdlForCharaNo_NPCOnly("\x0082\x00a6\x0082\x00f1\x0082\x00c7\x0082\x00a4H", 1);
		hNatsumiH = CreateEvHiMdlForCharaNo_NPCOnly("\x0082\x00c8\x0082\x00c2\x0082\x00ddH", 5);
		SetHiMdlPosAndMotID(hTenmaH, EV_CHARA_POS_LEFT, [
			11,
			1,
			1
		], "cp0008");
		SetHiMdlPosAndMotID(hEndouH, EV_CHARA_POS_LEFT, [
			11,
			2,
			2
		], "cn0001");
		SetHiMdlPosAndMotID(hNatsumiH, EV_CHARA_POS_RIGHT, [
			11,
			1,
			1
		], "cn0005");
		StandEventCharaFadeWait([
			hTenmaH,
			hNatsumiH
		], 1.0);
		WaitFrame(10);
		CMND_MESWIN_LOCK();
		CreateSpeech("ev1000", 0, true);
		StandEventCharaFadeWait(hTenmaH, 0.0);
		StandEventCharaFadeWait(hEndouH, 1.0);
		CreateSpeech("ev1100");

		if (CMND_GET_GLOBAL_BIT_FLAG(510))
		{
			SetHiMdlPosAndMotID(hNatsumiH, EV_CHARA_POS_RIGHT, [
				11,
				3,
				3
			], "cn0005");
			CreateSpeech("ev1300", 0, true);
		}
		else
		{
			CreateSpeech("ev1200", 0, true);
		}

		StandEventCharaFadeWait(hEndouH, 0.0);
		StandEventCharaFadeWait(hTenmaH, 1.0);
		SetHiMdlPosAndMotID(hNatsumiH, EV_CHARA_POS_RIGHT, [
			11,
			1,
			4
		], "cn0005");
		CreateSpeech("ev1400", 0, true);
		StandEventCharaFadeWait(hNatsumiH, 0.0);
		CreateSpeech("ev1500");
		StandEventCharaFadeWait(hTenmaH, 0.0);
		CMND_MESWIN_UNLOCK();
		StartBrightFade(SCREEN_AB, -1.0, EV_FADE_SLOW);
		EndStandEvent();
		WaitFrame(10);
		CMND_DELETE_CHARA(hEndouL);
		CMND_DELETE_CHARA(hNatsumiL);
		CMND_DELETE_CHARA(hTenmaH);
		CMND_DELETE_CHARA(hEndouH);
		CMND_DELETE_CHARA(hNatsumiH);
	}

	SetDrawAndPause(true);
	SetGameSubPhase(60020030, true);
	CMND_SET_GLOBAL_BIT_FLAG(511);
	SetCharaPosAndMotName(hTenmaL, [
		6,
		0.30000001,
		-30,
		0
	], "\x0097\x00a7\x0082\x00bf01");
	CMND_CHR_WARP_SET(hTenmaL, true);
	SetExitRpgCamera();
	CamCtrlExit();
};

