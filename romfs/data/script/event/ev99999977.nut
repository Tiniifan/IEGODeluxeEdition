firstPlayer <- 0;
arion <- 0;
funaki <- 0;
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
	funaki = CMND_GET_CHARA_HANDLE(GET_HANDLE_TYPE_NPC, "npc_funaki");

	// Init position
	SetCharaPosAndMotName(arion, firstPlayerLocation, "\x0097\x00a7\x0082\x00bf01");

	// Wait
	WaitLoading(arion);
	WaitLoading(funaki);

	// Enable tenma, factory npc and remove first player
	CMND_SET_ENABLE(arion, true);
	CMND_SET_ENABLE(funaki, true);
	CMND_SET_ENABLE(firstPlayer, false);

	SetDrawAndPause(false);

	CMND_SND_PLAY(bgm);

	if (hideQuickTurn)
	{
		QuickTurn(arion, funaki, true, true);
		CMND_SET_MOTION(funaki, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b01");

		if (enableScreenAtEnd)
		{
			StartBrightFade(SCREEN_AB, 0.0, EV_FADE_SLOW);
		}
	} else {
		StartBrightFade(SCREEN_AB, 0.0, EV_FADE_SLOW);
		QuickTurn(arion, funaki, true, true);
		CMND_SET_MOTION(funaki, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b01");
	}
}

Event <- function ()
{
    if (!CMND_GET_GLOBAL_BIT_FLAG(1744))
    {
		SetEvent(false, false, "c35");

        local arionStandEvent = CreateEvHiMdlForNumber("arionStandEvent", 8, 902);
        local funakiStandEvent = CreateEvHiMdlForNumber("funakiStandEvent", 1999, 2011);
        local riccardoStandEvent = CreateEvHiMdlForNumber("riccardoStandEvent", 9, 902);
		local eugeneStandEvent = CreateEvHiMdlForNumber("eugeneStandEvent", 7, 902);
		local aitorStandEvent = CreateEvHiMdlForNumber("aitorStandEvent", 15, 902);

        WaitLoading(arionStandEvent);
        WaitLoading(funakiStandEvent);
        WaitLoading(riccardoStandEvent);
		WaitLoading(eugeneStandEvent);
		WaitLoading(aitorStandEvent);

        SetDrawAndPause(false);
        StartBrightFade(SCREEN_AB, 0.0, 60);
        CMND_RESET_TALK_CHARA();
        StartStandEvent();
        SetHiMdlPosAndMotID(funakiStandEvent, EV_CHARA_POS_RIGHT, [
            61,
            2,
            2
        ], "cp1999");
        SetHiMdlPosAndMotID(arionStandEvent, EV_CHARA_POS_LEFT, [
            72,
            5,
            5
        ], "cp0008");
        SetHiMdlPosAndMotID(riccardoStandEvent, EV_CHARA_POS_RIGHT, [
            42,
            1,
            1
        ], "cp0009");
        SetHiMdlPosAndMotID(aitorStandEvent, EV_CHARA_POS_LEFT, [
            11,
            7,
            7
        ], "cp0015");				
        CMND_MESWIN_LOCK();
        StandEventCharaFadeWait(funakiStandEvent, 1.0);
        CreateSpeechHide("ev10", 0, true); // funaki Talk
        StandEventCharaFadeWait(arionStandEvent, 1.0);
		CreateSpeech("ev20"); // arion Talk
		StandEventCharaFadeWait(funakiStandEvent, 0.0);
		StandEventCharaFadeWait(riccardoStandEvent, 1.0);
		CreateSpeech("ev30", 0, true); // riccardo Talk
		StandEventCharaFadeWait(arionStandEvent, 0.0);
		StandEventCharaFadeWait(aitorStandEvent, 1.0);
		CreateSpeech("ev40"); // aitor Talk
        SetHiMdlPosAndMotID(riccardoStandEvent, EV_CHARA_POS_RIGHT, [
            89,
            4,
            4
        ], "cp0009");
		CreateSpeech("ev50", 0, true); // riccardo Talk
        SetHiMdlPosAndMotID(funakiStandEvent, EV_CHARA_POS_RIGHT, [
            62,
            2,
            2
        ], "cp1999");
        SetHiMdlPosAndMotID(eugeneStandEvent, EV_CHARA_POS_LEFT, [
            11,
            5,
            5
        ], "cp0007");		
		StandEventCharaFadeWait(riccardoStandEvent, 0.0);
		StandEventCharaFadeWait(aitorStandEvent, 0.0);
		StandEventCharaFadeWait(funakiStandEvent, 1.0);
		CreateSpeechHide("ev60", 0, true); // funaki Talk
		StandEventCharaFadeWait(funakiStandEvent, 0.0);
		StandEventCharaFadeWait(eugeneStandEvent, 1.0);	
		CreateSpeech("ev70"); // eugene Talk
        SetHiMdlPosAndMotID(funakiStandEvent, EV_CHARA_POS_RIGHT, [
            11,
            1,
            1
        ], "cp1999");
		StandEventCharaFadeWait(eugeneStandEvent, 0.0);		
		StandEventCharaFadeWait(funakiStandEvent, 1.0);
		CreateSpeech("ev80", 0, true); // funaki Talk
		StandEventCharaFadeWait(arionStandEvent, 1.0);
		CreateSpeech("ev90"); // arion Talk	
        SetHiMdlPosAndMotID(arionStandEvent, EV_CHARA_POS_LEFT, [
            11,
            1,
            1
        ], "cp0008");
		CreateSpeech("ev100", 0, true); // funaki Talk
        SetHiMdlPosAndMotID(arionStandEvent, EV_CHARA_POS_LEFT, [
            11,
            5,
            5
        ], "cp0008");
		CreateSpeech("ev110"); // arion Talk
		StandEventCharaFadeWait(arionStandEvent, 0.0);
		CreateSpeech("ev120", 0, true); // funaki Talk
		StandEventCharaFadeWait(arionStandEvent, 1.0);
		CreateSpeech("ev130"); // arion Talk
        SetHiMdlPosAndMotID(riccardoStandEvent, EV_CHARA_POS_RIGHT, [
            11,
            1,
            1
        ], "cp0009");
		StandEventCharaFadeWait(riccardoStandEvent, 1.0);
		StandEventCharaFadeWait(funakiStandEvent, 0.0);	
		CreateSpeech("ev140"); // riccardo Talk
		StandEventCharaFadeWait(arionStandEvent, 0.0);
		StandEventCharaFadeWait(riccardoStandEvent, 0.0);
		StandEventCharaFadeWait(funakiStandEvent, 1.0);	
		CreateSpeech("ev150", 0, true); // funaki Talk
        SetHiMdlPosAndMotID(arionStandEvent, EV_CHARA_POS_LEFT, [
            89,
            4,
            4
        ], "cp0008");		
		StandEventCharaFadeWait(arionStandEvent, 1.0);
		CreateSpeech("ev160"); // arion Talk
        SetHiMdlPosAndMotID(funakiStandEvent, EV_CHARA_POS_RIGHT, [
            71,
            1,
            1
        ], "cp1999");
		CreateSpeech("ev170", 0, true); // funaki Talk	
		
		// Disable stand event
		CMND_MESWIN_UNLOCK();
		EndStandEvent();
		StandEventCharaFadeWait(arionStandEvent, 0.0);
		StandEventCharaFadeWait(funakiStandEvent, 0.0);

		local hImg1 = CMND_LOAD_IMAGE("\x0089\x00f1\x0091z\x0097p1", "data/img/bbg01.xi");
		WaitLoading(hImg1);
		CMND_SET_ENABLE(hImg1, true);

		RunGetItem("ihk0068", 1);

		// Delete background image
		CMND_DELETE_IMAGE(hImg1);

		// Enable again stand event
		StartBrightFade(SCREEN_AB, 0.0, 60);
        CMND_RESET_TALK_CHARA();
        StartStandEvent();
        SetHiMdlPosAndMotID(funakiStandEvent, EV_CHARA_POS_RIGHT, [
            11,
            1,
            1
        ], "cp1999");
		CMND_MESWIN_LOCK();
		StandEventCharaFadeWait(funakiStandEvent, 1.0);
		CreateSpeech("ev180", 0, true); // funaki Talk	
		CMND_MESWIN_UNLOCK();
		EndStandEvent();

		// set the event as completed
		CMND_SET_GLOBAL_BIT_FLAG(1744, true);

		CMND_DELETE_CHARA(arionStandEvent);
		CMND_DELETE_CHARA(funakiStandEvent);
		CMND_DELETE_CHARA(riccardoStandEvent);
		CMND_DELETE_CHARA(eugeneStandEvent);
		CMND_DELETE_CHARA(aitorStandEvent);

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
		funaki = CMND_GET_CHARA_HANDLE(GET_HANDLE_TYPE_NPC, "npc_funaki");
		SetTaisenRoad(funaki, "ev190", "scr_br_0012", "st17");
    }
}