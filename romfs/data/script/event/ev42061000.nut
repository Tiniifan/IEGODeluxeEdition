SPrint("Event \x0089\x00c4\x0096\x00a2\x0082\x00cc\x0082\x00b2\x0082\x00bf\x0082\x00bb\x0082\x00a4\x0081H -- ev42061000");
Event <- function ()
{
	StartBrightFade(SCREEN_AB, -1.0, EV_FADE_SLOW);
	local hMapSnd;
	local hEvSnd;

	if (GetGameVersion() != GAME_VER_DR)
	{
		hMapSnd = CMND_SND_GET_BGM_SNDID();
		CMND_SND_CLOSE(hMapSnd, 30);

		while (CMND_SND_IS_PLAYING(hMapSnd))
		{
			suspend();
		}
	}


	if (GetGameVersion() == GAME_VER_DR)
	{
		StartSetupHQEventChara();
		local hEvMap = CMND_CREATE_MAP("me51b06d");
		local hTenmaH = CMND_CREATE_CHARA(0, "\x0082\x00c4\x0082\x00f1\x0082\x00dcH", "dmy", true);
		local hEndouH = CreateEvHiMdlForCharaNo_NPCOnly("\x0082\x00a6\x0082\x00f1\x0082\x00c7\x0082\x00a4H", 1, false, true);
		local hFuyukaH = CMND_CREATE_CHARA(3, "\x0082\x00d3\x0082\x00e4\x0082\x00a9H", "data/chr/model/waza/npc/cn0079a.xc", "File", 0, false);
		local hSalad = CMND_CREATE_CHARA(3, "\x0083T\x0083\x0089\x0083_", "data/chr/model/itm/ev_itm02.xc", "File", 0, false);
		local hDessert1 = CMND_CREATE_CHARA(3, "\x0083f\x0083U\x0081[\x0083g1", "data/chr/model/itm/ev_itm03.xc", "File", 0, false);
		local hDessert2 = CMND_CREATE_CHARA(3, "\x0083f\x0083U\x0081[\x0083g2", "data/chr/model/itm/ev_itm03.xc", "File", 0, false);
		local hChopstick1 = CMND_CREATE_CHARA(3, "\x0094\x00a21", "data/chr/model/itm/ev_itm04.xc", "File", 0, false);
		local hChopstick2 = CMND_CREATE_CHARA(3, "\x0094\x00a22", "data/chr/model/itm/ev_itm04.xc", "File", 0, false);
		local hPlate = CMND_CREATE_CHARA(3, "\x0082\x00a8\x0096~", "data/chr/model/itm/ev_itm11.xc", "File", 0, false);
		local hEff = CMND_CREATE_CHARA(3, "\x0083G\x0083t\x0083F\x0083N\x0083g", "data/chr/motion/waza/hqev060200.pck|hqev060200_ef1.xc", "dmy", true, false);
		local hCamera = CMND_LOAD_CAMERA("\x0083J\x0083\x0081\x0083\x0089", "data/chr/motion/waza/hqev060200.pck|hqev060200_cam.xv");
		EndSetupHQEventChara();
		CMND_LOAD_MOTION(hTenmaH, "data/chr/motion/waza/hqev060200/hqev060200_cp0008a.xc");
		CMND_LOAD_MOTION(hEndouH, "data/chr/motion/waza/hqev060200/hqev060200_cn0001a.xc");
		CMND_LOAD_MOTION(hFuyukaH, "data/chr/motion/waza/hqev060200/hqev060200_cn0007a.xc");
		CMND_LOAD_MOTION(hSalad, "data/chr/motion/waza/hqev060200/hqev060200_itm02.xc");
		CMND_LOAD_MOTION(hDessert1, "data/chr/motion/waza/hqev060200/hqev060200_itm03_01.xc");
		CMND_LOAD_MOTION(hDessert2, "data/chr/motion/waza/hqev060200/hqev060200_itm03_02.xc");
		CMND_LOAD_MOTION(hChopstick1, "data/chr/motion/waza/hqev060200/hqev060200_itm04_01.xc");
		CMND_LOAD_MOTION(hChopstick2, "data/chr/motion/waza/hqev060200/hqev060200_itm04_02.xc");
		CMND_LOAD_MOTION(hPlate, "data/chr/motion/waza/hqev060200/hqev060200_itm11.xc");
		CMND_HQ_EVENT_INIT();
		CMND_REG_HDL_HQ_EVENT(hEvMap, 0);
		CMND_REG_HDL_HQ_EVENT(hCamera, 1);
		CMND_REG_HDL_HQ_EVENT(hTenmaH, 2);
		CMND_REG_HDL_HQ_EVENT(hEndouH, 2);
		CMND_REG_HDL_HQ_EVENT(hFuyukaH, 2);
		CMND_REG_HDL_HQ_EVENT(hSalad, 2);
		CMND_REG_HDL_HQ_EVENT(hDessert1, 2);
		CMND_REG_HDL_HQ_EVENT(hDessert2, 2);
		CMND_REG_HDL_HQ_EVENT(hChopstick1, 2);
		CMND_REG_HDL_HQ_EVENT(hChopstick2, 2);
		CMND_REG_HDL_HQ_EVENT(hPlate, 2);
		CMND_REG_HDL_HQ_EVENT(hEff, 2);
		CMND_REG_MAP_LIGHT_HQ_EVENT(0, 1, 1);
		CMND_REG_MAP_LIGHT_HQ_EVENT(0, 2, 0);
		CMND_REG_MAP_LIGHT_HQ_EVENT(0, 3, 1);
		CMND_REG_MAP_LIGHT_HQ_EVENT(0, 4, 0);
		CMND_REG_MAP_LIGHT_HQ_EVENT(0, 5, 0);
		CMND_REG_MAP_LIGHT_HQ_EVENT(0, 6, 1);
		CMND_REG_MAP_LIGHT_HQ_EVENT(0, 7, 0);
		CMND_REG_MAP_LIGHT_HQ_EVENT(1, 1, 0);
		CMND_REG_MAP_LIGHT_HQ_EVENT(1, 2, 1);
		CMND_REG_MAP_LIGHT_HQ_EVENT(1, 3, 0);
		CMND_REG_MAP_LIGHT_HQ_EVENT(1, 4, 1);
		CMND_REG_MAP_LIGHT_HQ_EVENT(1, 5, 1);
		CMND_REG_MAP_LIGHT_HQ_EVENT(1, 6, 0);
		CMND_REG_MAP_LIGHT_HQ_EVENT(1, 7, 1);
		RunHQEvent("hqev060200", 7);
	}
	else
	{
		StartSetupHQEventChara();
		local hEvMap = CMND_CREATE_MAP("me51b06s");
		local hTenmaH = CMND_CREATE_CHARA(0, "\x0082\x00c4\x0082\x00f1\x0082\x00dcH", "dmy", true);
		local hEndouH = CreateEvHiMdlForCharaNo_NPCOnly("\x0082\x00a6\x0082\x00f1\x0082\x00c7\x0082\x00a4H", 1, false, true);
		local hNatsumiH = CreateEvHiMdlForCharaNo_NPCOnly("\x0082\x00c8\x0082\x00c2\x0082\x00ddH", 5, false, true);
		local hSalad = CMND_CREATE_CHARA(3, "\x0083T\x0083\x0089\x0083_", "data/chr/model/itm/ev_itm01.xc", "File", 0, false);
		local hPlate = CMND_CREATE_CHARA(3, "\x0082\x00a8\x0096~", "data/chr/model/itm/ev_itm05.xc", "File", 0, false);
		local hSoySauce = CMND_CREATE_CHARA(3, "\x008f\x00dd\x0096\x00fb\x0082\x00b3\x0082\x00b5", "data/chr/model/itm/ev_itm06.xc", "File", 0, false);
		local hGlass1 = CMND_CREATE_CHARA(3, "\x0083R\x0083b\x0083v1", "data/chr/model/itm/ev_itm07.xc", "File", 0, false);
		local hGlass2 = CMND_CREATE_CHARA(3, "\x0083R\x0083b\x0083v2", "data/chr/model/itm/ev_itm07.xc", "File", 0, false);
		local hSpoon1 = CMND_CREATE_CHARA(3, "\x0083X\x0083v\x0081[\x0083\x00931", "data/chr/model/itm/ev_itm10.xc", "File", 0, false);
		local hSpoon2 = CMND_CREATE_CHARA(3, "\x0083X\x0083v\x0081[\x0083\x00932", "data/chr/model/itm/ev_itm10.xc", "File", 0, false);
		local hEff = CMND_CREATE_CHARA(3, "\x0083G\x0083t\x0083F\x0083N\x0083g", "data/chr/motion/waza/hqev060100.pck|hqev060100_ef1.xc", "dmy", true, false);
		local hCamera = CMND_LOAD_CAMERA("\x0083J\x0083\x0081\x0083\x0089", "data/chr/motion/waza/hqev060100.pck|hqev060100_cam.xv");
		EndSetupHQEventChara();
		CMND_LOAD_MOTION(hTenmaH, "data/chr/motion/waza/hqev060100/hqev060100_cp0008a.xc");
		CMND_LOAD_MOTION(hEndouH, "data/chr/motion/waza/hqev060100/hqev060100_cn0001a.xc");
		CMND_LOAD_MOTION(hNatsumiH, "data/chr/motion/waza/hqev060100/hqev060100_cn0005a.xc");
		CMND_LOAD_MOTION(hSalad, "data/chr/motion/waza/hqev060100/hqev060100_itm01.xc");
		CMND_LOAD_MOTION(hPlate, "data/chr/motion/waza/hqev060100/hqev060100_itm05.xc");
		CMND_LOAD_MOTION(hSoySauce, "data/chr/motion/waza/hqev060100/hqev060100_itm06.xc");
		CMND_LOAD_MOTION(hGlass1, "data/chr/motion/waza/hqev060100/hqev060100_itm07_01.xc");
		CMND_LOAD_MOTION(hGlass2, "data/chr/motion/waza/hqev060100/hqev060100_itm07_02.xc");
		CMND_LOAD_MOTION(hSpoon1, "data/chr/motion/waza/hqev060100/hqev060100_itm10_01.xc");
		CMND_LOAD_MOTION(hSpoon2, "data/chr/motion/waza/hqev060100/hqev060100_itm10_02.xc");
		CMND_HQ_EVENT_INIT();
		CMND_REG_HDL_HQ_EVENT(hEvMap, 0);
		CMND_REG_HDL_HQ_EVENT(hCamera, 1);
		CMND_REG_HDL_HQ_EVENT(hTenmaH, 2);
		CMND_REG_HDL_HQ_EVENT(hEndouH, 2);
		CMND_REG_HDL_HQ_EVENT(hNatsumiH, 2);
		CMND_REG_HDL_HQ_EVENT(hSalad, 2);
		CMND_REG_HDL_HQ_EVENT(hPlate, 2);
		CMND_REG_HDL_HQ_EVENT(hSoySauce, 2);
		CMND_REG_HDL_HQ_EVENT(hGlass1, 2);
		CMND_REG_HDL_HQ_EVENT(hGlass2, 2);
		CMND_REG_HDL_HQ_EVENT(hSpoon1, 2);
		CMND_REG_HDL_HQ_EVENT(hSpoon2, 2);
		CMND_REG_HDL_HQ_EVENT(hEff, 2);
		CMND_REG_MAP_LIGHT_HQ_EVENT(0, 1, 1);
		CMND_REG_MAP_LIGHT_HQ_EVENT(0, 2, 0);
		CMND_REG_MAP_LIGHT_HQ_EVENT(0, 3, 0);
		CMND_REG_MAP_LIGHT_HQ_EVENT(0, 4, 0);
		CMND_REG_MAP_LIGHT_HQ_EVENT(0, 5, 0);
		CMND_REG_MAP_LIGHT_HQ_EVENT(0, 6, 0);
		CMND_REG_MAP_LIGHT_HQ_EVENT(0, 7, 0);
		CMND_REG_MAP_LIGHT_HQ_EVENT(1, 8, 0);
		CMND_REG_MAP_LIGHT_HQ_EVENT(1, 1, 0);
		CMND_REG_MAP_LIGHT_HQ_EVENT(1, 2, 1);
		CMND_REG_MAP_LIGHT_HQ_EVENT(1, 3, 1);
		CMND_REG_MAP_LIGHT_HQ_EVENT(1, 4, 1);
		CMND_REG_MAP_LIGHT_HQ_EVENT(1, 5, 1);
		CMND_REG_MAP_LIGHT_HQ_EVENT(1, 6, 1);
		CMND_REG_MAP_LIGHT_HQ_EVENT(1, 7, 1);
		CMND_REG_MAP_LIGHT_HQ_EVENT(1, 8, 1);
		RunHQEvent("hqev060100", 8);
	}

	local hCam = CMND_GET_ACT_CAMERA();
	CamCtrlInit(hCam);
	CamCtrlSetPosRef(hCam, [
		-90.300003,
		41.099998,
		37.099998,
		-24.299999,
		0.5,
		2.4000001
	]);
	local hTenmaL = CMND_GET_CHARA_HANDLE(GET_HANDLE_TYPE_CTRL_PC);
	local hEndouL = CMND_GET_CHARA_HANDLE(GET_HANDLE_TYPE_NPC, "evc0002");
	local hNatsumiL;
	local hFuyukaL;

	if (GetGameVersion() == GAME_VER_DR)
	{
		hFuyukaL = CMND_GET_CHARA_HANDLE(GET_HANDLE_TYPE_NPC, "evc0003");
		WaitLoading(hFuyukaL);
		SetCharaPosAndMotName(hFuyukaL, [
			-28.299999,
			0.30000001,
			19.584,
			155
		], "\x0097\x00a7\x0082\x00bf07");
	}
	else
	{
		hNatsumiL = CMND_GET_CHARA_HANDLE(GET_HANDLE_TYPE_NPC, "evc0001");
		SetCharaPosAndMotName(hNatsumiL, [
			-28.299999,
			0.30000001,
			19.584,
			155
		], "\x0097\x00a7\x0082\x00bf07");
		WaitLoading(hNatsumiL);
	}

	SetCharaPosAndMotName(hEndouL, [
		-20,
		0,
		-7.1999998,
		-90
	], "\x008d\x00c0\x0082\x00e902");
	SetCharaPosAndMotName(hTenmaL, [
		-20,
		0,
		3.8,
		-90
	], "\x008d\x00c0\x0082\x00e901");
	CMND_LOAD_MOTION(hEndouL, "data/chr/motion/rpg/mot_uz_event01.xc");
	CMND_LOAD_MOTION(hTenmaL, "data/chr/motion/rpg/mot_uz_event01.xc");
	WaitLoading(hTenmaL);
	WaitLoading(hEndouL);
	local hEndoImg = CreateBustup(hEndouL, "\x0082\x00a6\x0082\x00f1\x0082\x00c7\x0082\x00a4\x008a\x00e7");
	WaitLoading(hEndoImg);
	CMND_SET_ENABLE(hTenmaL, true);
	CMND_SET_ENABLE(hEndouL, true);

	if (GetGameVersion() == GAME_VER_DR)
	{
		local hFuyukaImg = CreateBustup(hFuyukaL, "\x0082\x00d3\x0082\x00e4\x0082\x00a9\x008a\x00e7");
		WaitLoading(hFuyukaImg);
		CMND_SET_ENABLE(hFuyukaL, true);
		CMND_SET_ENABLE(hNatsumiL, false);
		WaitLoading(hFuyukaL);
	}
	else
	{
		local hNatsumiImg = CreateBustup(hNatsumiL, "\x0082\x00c8\x0082\x00c2\x0082\x00dd\x008a\x00e7");
		WaitLoading(hNatsumiImg);
		CMND_SET_ENABLE(hFuyukaL, false);
		CMND_SET_ENABLE(hNatsumiL, true);
		WaitLoading(hNatsumiL);
	}


	if (GetGameVersion() != GAME_VER_DR)
	{
		CMND_SND_STOP(hEvSnd, 30);

		while (CMND_SND_IS_PLAYING(hEvSnd))
		{
			suspend();
		}

		hEvSnd = CMND_SND_OPEN_BGM("M_04");

		while (CMND_SND_IS_LOADING(hEvSnd))
		{
			suspend();
		}

		CMND_SND_PLAY(hEvSnd);
	}

	StartBrightFade(SCREEN_AB, 0.0, EV_FADE_SLOW);

	if (GetGameVersion() == GAME_VER_DR)
	{
		CMND_MESWIN_LOCK();
		CMND_SET_MOTION(hFuyukaL, "\x0097\x00a7\x0082\x00bf07\x0089\x00ef\x0098b01");
		CreateSpeech("ev1300d");

		while (CMND_CHR_POS_VAL_IS_MOVING(hFuyukaL))
		{
			suspend();
		}

		CMND_SET_MOTION(hEndouL, "\x008d\x00c0\x0082\x00e903");
		CreateSpeech("ev1400d");

		while (CMND_CHR_POS_VAL_IS_MOVING(hEndouL))
		{
			suspend();
		}

		CMND_SET_MOTION(hFuyukaL, "\x0097\x00a7\x0082\x00bf07\x0089\x00ef\x0098b02");
		CreateSpeech("ev1500d");

		while (CMND_CHR_POS_VAL_IS_MOVING(hFuyukaL))
		{
			suspend();
		}

		CMND_SET_ICON_TO_CHARA(hTenmaL, "\x0083r\x0083b\x0083N\x0083\x008a01");
		CMND_SET_ICON_TO_CHARA(hEndouL, "\x0083r\x0083b\x0083N\x0083\x008a01");
		WaitFrame(78);
		CMND_SET_MOTION(hTenmaL, "\x008d\x00c0\x0082\x00e901");
		WaitFrame(20);
		CMND_SET_MOTION(hEndouL, "\x0088\x00f8\x0082\x00c1\x0092\x00a3\x0082\x00e7\x0082\x00ea01");
		WaitFrame(10);
		CMND_SET_MOTION(hEndouL, "\x0088\x00f8\x0082\x00c1\x0092\x00a3\x0082\x00e7\x0082\x00ea01\x0097\x00a7\x0082\x00bf01");
		CreateSpeech("ev1600d");

		while (CMND_CHR_POS_VAL_IS_MOVING(hTenmaL))
		{
			suspend();
		}


		while (CMND_CHR_POS_VAL_IS_MOVING(hEndouL))
		{
			suspend();
		}

		CMND_SET_MOTION(hTenmaL, "\x008f\x00ac\x0082\x00b3\x0082\x00ad\x008d\x00c0\x0082\x00e901\x0089\x00ef\x0098b02");
		CreateSpeech("ev1700d");

		while (CMND_CHR_POS_VAL_IS_MOVING(hTenmaL))
		{
			suspend();
		}

		CMND_SET_MOTION(hFuyukaL, "\x0097\x00a7\x0082\x00bf07\x0089\x00ef\x0098b01");
		CreateSpeech("ev1800d");

		while (CMND_CHR_POS_VAL_IS_MOVING(hFuyukaL))
		{
			suspend();
		}

		local Text_DProc = function ()
		{
			WaitFrame(1);
			CreateSpeech("ev1900d");
		};
		local EndouProc = function () : ( hEndouL )
		{
			WaitFrame(1);
			CMND_SET_MOTION(hEndouL, "\x0088\x00f8\x0082\x00c1\x0092\x00a3\x0082\x00e7\x0082\x00ea01\x0089\x00ef\x0098b01");
		};
		InitChildThread(2);
		AddChildThread(Text_DProc);
		AddChildThread(EndouProc);
		RunChildThread();
		CMND_SET_MOTION(hEndouL, "\x008d\x00c0\x0082\x00e903");

		while (CMND_CHR_POS_VAL_IS_MOVING(hEndouL))
		{
			suspend();
		}

		CMND_SET_MOTION(hFuyukaL, "\x0097\x00a7\x0082\x00bf07\x0089\x00ef\x0098b01");
		CreateSpeech("ev2000d");

		while (CMND_CHR_POS_VAL_IS_MOVING(hFuyukaL))
		{
			suspend();
		}

		CMND_SET_MOTION(hTenmaL, "\x0088\x00f8\x0082\x00c1\x0092\x00a3\x0082\x00e7\x0082\x00ea01\x0097\x00a7\x0082\x00bf01");
		CMND_SET_MOTION(hFuyukaL, "\x0097\x00a7\x0082\x00bf07\x0089\x00ef\x0098b02");
		CreateSpeech("ev2100d");

		while (CMND_CHR_POS_VAL_IS_MOVING(hFuyukaL))
		{
			suspend();
		}

		CMND_SET_MOTION(hFuyukaL, "\x0097\x00a7\x0082\x00bf07\x0089\x00ef\x0098b02");
		CreateSpeech("ev2200d");

		while (CMND_CHR_POS_VAL_IS_MOVING(hFuyukaL))
		{
			suspend();
		}

		local TextProc = function ()
		{
			WaitFrame(1);
			CreateSpeech("ev2300d");
		};
		local TenmaProc = function () : ( hTenmaL )
		{
			WaitFrame(1);
			CMND_SET_MOTION(hTenmaL, "\x008f\x00ac\x0082\x00b3\x0082\x00ad\x008d\x00c0\x0082\x00e901\x0089\x00ef\x0098b02");
			WaitFrame(20);
			CMND_SET_MOTION(hTenmaL, "\x008d\x00c0\x0082\x00e901");

			while (CMND_CHR_POS_VAL_IS_MOVING(hTenmaL))
			{
				suspend();
			}

		};
		InitChildThread(2);
		AddChildThread(TextProc);
		AddChildThread(TenmaProc);
		RunChildThread();
		local TextProc = function ()
		{
			WaitFrame(1);
			CreateSpeech("ev2500d");
		};
		local EndouProc = function () : ( hEndouL )
		{
			WaitFrame(1);
			CMND_SET_MOTION(hEndouL, "\x008d\x00c0\x0082\x00e902\x0089\x00ef\x0098b01");
			WaitFrame(30);
			CMND_SET_MOTION(hEndouL, "\x0088\x00f8\x0082\x00c1\x0092\x00a3\x0082\x00e7\x0082\x00ea01");
			WaitFrame(10);
			CMND_SET_MOTION(hEndouL, "\x0088\x00f8\x0082\x00c1\x0092\x00a3\x0082\x00e7\x0082\x00ea01\x0097\x00a7\x0082\x00bf01");
		};
		InitChildThread(2);
		AddChildThread(TextProc);
		AddChildThread(EndouProc);
		RunChildThread();
		CMND_SET_MOTION(hFuyukaL, "\x0092\x00de\x0082\x00e801\x0096\x00df\x0097\x00a7\x0082\x00bf01");
		CreateSpeech("ev2600d");

		while (CMND_CHR_POS_VAL_IS_MOVING(hFuyukaL))
		{
			suspend();
		}

		CMND_SET_MOTION(hFuyukaL, "\x0097\x00a7\x0082\x00bf07\x0089\x00ef\x0098b03");
		CreateSpeech("ev2700d");

		while (CMND_CHR_POS_VAL_IS_MOVING(hFuyukaL))
		{
			suspend();
		}

		CMND_SET_MOTION(hEndouL, "\x008d\x00c0\x0082\x00e902\x0089\x00ef\x0098b01");
		CreateSpeech("ev2800d");

		while (CMND_CHR_POS_VAL_IS_MOVING(hEndouL))
		{
			suspend();
		}

		CMND_SET_MOTION(hEndouL, "\x0088\x00f8\x0082\x00c1\x0092\x00a3\x0082\x00e7\x0082\x00ea01\x0089\x00ef\x0098b01");
		CreateSpeech("ev2850d");

		while (CMND_CHR_POS_VAL_IS_MOVING(hEndouL))
		{
			suspend();
		}

		CMND_SET_MOTION(hTenmaL, "\x008f\x00ac\x0082\x00b3\x0082\x00ad\x008d\x00c0\x0082\x00e901\x0089\x00ef\x0098b02");
		CreateSpeech("ev2900d");
		CMND_MESWIN_UNLOCK();
	}
	else
	{
		CMND_MESWIN_LOCK();
		CMND_SET_MOTION(hNatsumiL, "\x0097\x00a7\x0082\x00bf07\x0089\x00ef\x0098b01");
		CreateSpeech("ev1300");
		CMND_SET_MOTION(hEndouL, "\x008d\x00c0\x0082\x00e903");
		CreateSpeech("ev1400");
		CMND_SET_MOTION(hNatsumiL, "\x0097\x00a7\x0082\x00bf07\x0089\x00ef\x0098b02");
		CreateSpeech("ev1500");
		CMND_MESWIN_UNLOCK();
		CMND_SET_ICON_TO_CHARA(hTenmaL, "\x0083r\x0083b\x0083N\x0083\x008a01");
		CMND_SET_ICON_TO_CHARA(hEndouL, "\x0083r\x0083b\x0083N\x0083\x008a01");
		WaitFrame(78);
		CMND_MESWIN_LOCK();
		CMND_SET_MOTION(hTenmaL, "\x008d\x00c0\x0082\x00e901");
		WaitFrame(20);
		CMND_SET_MOTION(hEndouL, "\x0088\x00f8\x0082\x00c1\x0092\x00a3\x0082\x00e7\x0082\x00ea01");
		WaitFrame(10);
		CMND_SET_MOTION(hEndouL, "\x0088\x00f8\x0082\x00c1\x0092\x00a3\x0082\x00e7\x0082\x00ea01\x0097\x00a7\x0082\x00bf01");
		CreateSpeech("ev1600");
		CMND_SET_MOTION(hTenmaL, "\x008f\x00ac\x0082\x00b3\x0082\x00ad\x008d\x00c0\x0082\x00e901\x0089\x00ef\x0098b02");
		CreateSpeech("ev1700");
		CMND_SET_MOTION(hNatsumiL, "\x0097\x00a7\x0082\x00bf07\x0089\x00ef\x0098b02");
		CreateSpeech("ev1800");
		local Text_SProc = function ()
		{
			WaitFrame(1);
			CreateSpeech("ev1900");
		};
		local EndouProc = function () : ( hEndouL )
		{
			WaitFrame(1);
			CMND_SET_MOTION(hEndouL, "\x0088\x00f8\x0082\x00c1\x0092\x00a3\x0082\x00e7\x0082\x00ea01\x0089\x00ef\x0098b01");
		};
		InitChildThread(2);
		AddChildThread(Text_SProc);
		AddChildThread(EndouProc);
		RunChildThread();
		CMND_SET_MOTION(hEndouL, "\x008d\x00c0\x0082\x00e903");

		while (CMND_CHR_POS_VAL_IS_MOVING(hEndouL))
		{
			suspend();
		}

		CMND_SET_MOTION(hNatsumiL, "\x0097\x00a7\x0082\x00bf07\x0089\x00ef\x0098b01");
		CreateSpeech("ev2000");
		CMND_SET_MOTION(hTenmaL, "\x0088\x00f8\x0082\x00c1\x0092\x00a3\x0082\x00e7\x0082\x00ea01\x0097\x00a7\x0082\x00bf01");
		CMND_SET_MOTION(hNatsumiL, "\x0097\x00a7\x0082\x00bf07\x0089\x00ef\x0098b02");
		CreateSpeech("ev2100");

		while (CMND_CHR_POS_VAL_IS_MOVING(hFuyukaL))
		{
			suspend();
		}

		CMND_SET_MOTION(hNatsumiL, "\x0097\x00a7\x0082\x00bf07\x0089\x00ef\x0098b02");
		CreateSpeech("ev2200");
		local TextProc = function ()
		{
			WaitFrame(1);
			CreateSpeech("ev2300");
		};
		local TenmaProc = function () : ( hTenmaL )
		{
			WaitFrame(1);
			CMND_SET_MOTION(hTenmaL, "\x008f\x00ac\x0082\x00b3\x0082\x00ad\x008d\x00c0\x0082\x00e901\x0089\x00ef\x0098b02");
			WaitFrame(20);
			CMND_SET_MOTION(hTenmaL, "\x008d\x00c0\x0082\x00e901");

			while (CMND_CHR_POS_VAL_IS_MOVING(hTenmaL))
			{
				suspend();
			}

		};
		InitChildThread(2);
		AddChildThread(TextProc);
		AddChildThread(TenmaProc);
		RunChildThread();
		local TextProc = function ()
		{
			WaitFrame(1);
			CreateSpeech("ev2500");
		};
		local EndouProc = function () : ( hEndouL )
		{
			WaitFrame(1);
			CMND_SET_MOTION(hEndouL, "\x008d\x00c0\x0082\x00e902\x0089\x00ef\x0098b01");
			WaitFrame(30);
			CMND_SET_MOTION(hEndouL, "\x0088\x00f8\x0082\x00c1\x0092\x00a3\x0082\x00e7\x0082\x00ea01");
			WaitFrame(10);
			CMND_SET_MOTION(hEndouL, "\x0088\x00f8\x0082\x00c1\x0092\x00a3\x0082\x00e7\x0082\x00ea01\x0097\x00a7\x0082\x00bf01");
		};
		InitChildThread(2);
		AddChildThread(TextProc);
		AddChildThread(EndouProc);
		RunChildThread();
		CMND_SET_MOTION(hNatsumiL, "\x0097\x00a7\x0082\x00bf07\x0089\x00ef\x0098b03");
		CreateSpeech("ev2600");
		CMND_SET_MOTION(hNatsumiL, "\x0097\x00a7\x0082\x00bf07\x0089\x00ef\x0098b02");
		CreateSpeech("ev2700");
		CMND_SET_MOTION(hEndouL, "\x008d\x00c0\x0082\x00e902\x0089\x00ef\x0098b01");
		CreateSpeech("ev2800");
		CMND_SET_MOTION(hTenmaL, "\x008f\x00ac\x0082\x00b3\x0082\x00ad\x008d\x00c0\x0082\x00e901\x0089\x00ef\x0098b01");
		CreateSpeech("ev2900");
		CMND_MESWIN_UNLOCK();
	}


	if (GetGameVersion() != GAME_VER_DR)
	{
		CMND_SND_CLOSE(hEvSnd, 30);
	}

	StartBrightFade(SCREEN_AB, -1.0, EV_FADE_SLOW);
	CMND_DELETE_CHARA(hEndouL);
	CMND_DELETE_CHARA(hNatsumiL);
	CMND_DELETE_CHARA(hFuyukaL);

	if (GetGameVersion() == GAME_VER_DR)
	{
		CMND_SET_GLOBAL_BIT_FLAG(1341);
	}
	else
	{
		CMND_SET_GLOBAL_BIT_FLAG(512);
	}

	CMND_MAP_BGM_OFF();

	// Réactiver la carte
	CMND_SET_GLOBAL_BIT_FLAG(1419, false);

	ReserveMapJump("mr02b02", [
		0,
		0,
		0,
		0
	], true);
};

