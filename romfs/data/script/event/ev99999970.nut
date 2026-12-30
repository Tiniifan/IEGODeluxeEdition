firstPlayer <- 0;
arion <- 0;
cryptix <- 0;
bgm <- 0;

SetEvent <- function (hideQuickTurn, enableScreenAtEnd, newBgm)
{
	// Turn top screen to black
	StartBrightFade(SCREEN_A, -1.0, 30);

	// Save the first player's location
	firstPlayer = CMND_GET_CHARA_HANDLE(GET_HANDLE_TYPE_CTRL_PC);
	local firstPlayerLocation = [
		0,
		0,
		0,
		0
	];
	CMND_GET_POSRY(firstPlayer, firstPlayerLocation);

	// Stop to play currently BGM
	local hMapSnd = CMND_SND_GET_BGM_SNDID();
	CMND_SND_STOP(hMapSnd, 30);

	// Prepare the new BGM
	bgm = CMND_SND_OPEN_BGM(newBgm);
	while (CMND_SND_IS_LOADING(bgm))
	{
		suspend();
	}

	while (CMND_SND_IS_LOADING(bgm))
	{
		suspend();
	}

	// Init camera
	local hCam = CMND_GET_ACT_CAMERA();
	CamCtrlInit(hCam);

	// Create npc tenma and npc factory guy
	arion = PlayerToTenmaBgn(902);
	cryptix = CMND_GET_CHARA_HANDLE(GET_HANDLE_TYPE_NPC, "npc_cryptix");

	// Init position
	SetCharaPosAndMotName(arion, firstPlayerLocation, "\x0097\x00a7\x0082\x00bf01");

	// Wait
	WaitLoading(arion);
	WaitLoading(cryptix);

	// Enable tenma, factory npc and remove first player
	CMND_SET_ENABLE(arion, true);
	CMND_SET_ENABLE(cryptix, true);
	CMND_SET_ENABLE(firstPlayer, false);

	SetDrawAndPause(false);

	CMND_SND_PLAY(bgm);

	if (hideQuickTurn)
	{
		QuickTurn(arion, cryptix, true, true);
		CMND_SET_MOTION(cryptix, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b01");

		if (enableScreenAtEnd)
		{
			StartBrightFade(SCREEN_AB, 0.0, EV_FADE_SLOW);
		}
	} else {
		StartBrightFade(SCREEN_AB, 0.0, EV_FADE_SLOW);
		QuickTurn(arion, cryptix, true, true);
		CMND_SET_MOTION(cryptix, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b01");
	}
}

Event <- function ()
{
    if (!CMND_GET_GLOBAL_BIT_FLAG(1743))
    {
		SetEvent(false, false, "c35");

        local arionStandEvent = CreateEvHiMdlForNumber("arionStandEvent", 8, 902);
        local cryptixdStandEventLeft = CreateEvHiMdlForCharaNo_NPCOnly("cryptixdStandEventLeft",  211);
        local cryptixdStandEventRight = CreateEvHiMdlForCharaNo_NPCOnly("cryptixdStandEventRight", 211);

        WaitLoading(arionStandEvent);
        WaitLoading(cryptixdStandEventLeft);
        WaitLoading(cryptixdStandEventRight);

        SetDrawAndPause(false);
        StartBrightFade(SCREEN_AB, 0.0, 60);
        CMND_RESET_TALK_CHARA();
        StartStandEvent();
        SetHiMdlPosAndMotID(cryptixdStandEventLeft, EV_CHARA_POS_LEFT, [
            61,
            1,
            1
        ], "cn0211");
        SetHiMdlPosAndMotID(arionStandEvent, EV_CHARA_POS_LEFT, [
            72,
            5,
            5
        ], "cp0008");
        SetHiMdlPosAndMotID(cryptixdStandEventRight, EV_CHARA_POS_RIGHT, [
            22,
            1,
            1
        ], "cn0211");
        CMND_MESWIN_LOCK();
        StandEventCharaFadeWait(cryptixdStandEventLeft, 1.0);
        CreateSpeechHide("ev10"); // cryptix Talk
        StandEventCharaFadeWait(cryptixdStandEventLeft, 0.0);
        StandEventCharaFadeWait(cryptixdStandEventRight, 1.0);
        CreateSpeechHide("ev20", 0, true); // cryptix Talk
        StandEventCharaFadeWait(arionStandEvent, 1.0);
        CreateSpeech("ev30"); // arion Talk
		StandEventCharaFadeWait(arionStandEvent, 0.0);
        SetHiMdlPosAndMotID(cryptixdStandEventRight, EV_CHARA_POS_RIGHT, [
            16,
            5,
            5
        ], "cn0211");
		CreateSpeechHide("ev40", 0, true); // cryptix Talk
		StandEventCharaFadeWait(arionStandEvent, 1.0);
        SetHiMdlPosAndMotID(arionStandEvent, EV_CHARA_POS_LEFT, [
            89,
            4,
            4
        ], "cp0008");
		CreateSpeech("ev50"); // arion Talk
        SetHiMdlPosAndMotID(cryptixdStandEventRight, EV_CHARA_POS_RIGHT, [
            22,
            1,
            1
        ], "cn0211");
		CreateSpeech("ev60", 0, true); // cryptix Talk
        SetHiMdlPosAndMotID(arionStandEvent, EV_CHARA_POS_LEFT, [
            72,
            5,
            5
        ], "cp0008");
		CreateSpeech("ev70"); // arion Talk
        SetHiMdlPosAndMotID(cryptixdStandEventRight, EV_CHARA_POS_RIGHT, [
            69,
            1,
            1
        ], "cn0211");
		CreateSpeech("ev80", 0, true); // cryptix Talk
        SetHiMdlPosAndMotID(arionStandEvent, EV_CHARA_POS_LEFT, [
            71,
            2,
            2
        ], "cp0008");
		CreateSpeech("ev90"); // arion Talk
        SetHiMdlPosAndMotID(cryptixdStandEventRight, EV_CHARA_POS_RIGHT, [
            62,
            1,
            1
        ], "cn0211");
		CreateSpeech("ev100", 0, true); // cryptix Talk
		CMND_MESWIN_UNLOCK();
		EndStandEvent();
		StandEventCharaFadeWait(cryptixdStandEventRight, 0.0);

		local hImg1 = CMND_LOAD_IMAGE("\x0089\x00f1\x0091z\x0097p1", "data/img/bbg01.xi");
		WaitLoading(hImg1);
		CMND_SET_ENABLE(hImg1, true);

		RunGetItem("ihk0067", 1);

		// Delete background image
		CMND_DELETE_IMAGE(hImg1);

		// Enable again stand event
		StartBrightFade(SCREEN_AB, 0.0, 60);
        CMND_RESET_TALK_CHARA();
        StartStandEvent();
        SetHiMdlPosAndMotID(arionStandEvent, EV_CHARA_POS_LEFT, [
            19,
            5,
            5
        ], "cp0008");
		CMND_MESWIN_LOCK();
		StandEventCharaFadeWait(arionStandEvent, 1.0);
		CreateSpeech("ev110"); // arion Talk
		CMND_MESWIN_UNLOCK();
		EndStandEvent();

		// set the event as completed
		CMND_SET_GLOBAL_BIT_FLAG(1743, true);

		CMND_DELETE_CHARA(arionStandEvent);
		CMND_DELETE_CHARA(cryptixdStandEventLeft);
		CMND_DELETE_CHARA(cryptixdStandEventRight);

		// Exit event
		CMND_SND_CLOSE(bgm, 30);
		StartBrightFade(SCREEN_AB, -1.0, EV_FADE_SLOW);
		CMND_SET_ENABLE(firstPlayer, true);
		CMND_CHR_WARP_SET(arion, true);
		SetDrawAndPause(true);
		PlayerToTenmaEnd(arion);
		SetExitRpgCamera();
		CamCtrlExit();

		local defBgmID = CMND_SND_GET_DEF_BGMID();
		local hMapSnd = CMND_SND_OPEN_BGM(defBgmID);

		while (CMND_SND_IS_LOADING(hMapSnd))
		{
			suspend();
		}

		CMND_SND_PLAY(hMapSnd);
    }
	else
	{
		cryptix = CMND_GET_CHARA_HANDLE(GET_HANDLE_TYPE_NPC, "npc_cryptix");
		SetTaisenRoad(cryptix, "ev200", "scr_br_0011", "c19");
    }
}