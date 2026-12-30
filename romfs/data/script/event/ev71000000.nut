firstPlayer <- 0;
arion <- 0;
unmei <- 0;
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
	
	// Init camera
	local hCam = CMND_GET_ACT_CAMERA();
	CamCtrlInit(hCam);

	// Create npc tenma and npc factory guy
	arion = PlayerToTenmaBgn(902);
	unmei = CMND_GET_CHARA_HANDLE(GET_HANDLE_TYPE_NPC, "npc_unmei")	
	
	// Init position
	SetCharaPosAndMotName(arion, firstPlayerLocation, "\x0097\x00a7\x0082\x00bf01");
	
	// Wait
	WaitLoading(arion);
	WaitLoading(unmei);
	
	// Enable tenma, factory npc and remove first player
	CMND_SET_ENABLE(arion, true);
	CMND_SET_ENABLE(unmei, true);
	CMND_SET_ENABLE(firstPlayer, false);
	
	SetDrawAndPause(false);
	
	CMND_SND_PLAY(bgm);
	
	if (hideQuickTurn) 
	{
		QuickTurn(arion, unmei, true, true);
		CMND_SET_MOTION(unmei, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b01");
		
		if (enableScreenAtEnd) 
		{
			StartBrightFade(SCREEN_AB, 0.0, EV_FADE_SLOW);
		}
	} else {
		StartBrightFade(SCREEN_AB, 0.0, EV_FADE_SLOW);
		QuickTurn(arion, unmei, true, true);
		CMND_SET_MOTION(unmei, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b01");	
	}
}

Skip <- function() 
{
	if (BattleFrontier.BattleVictoryRun == false) 
	{
		SetEvent(false, false, "M_29");
		
		local participateQuestion;
		
		if (!CMND_GET_GLOBAL_BIT_FLAG(2004)) 
		{			
			local riccardoStandEvent = CreateEvHiMdlForNumber("riccardoStandEvent", 9, 902);
			local arionStandEvent = CreateEvHiMdlForNumber("\x0082\x00c4\x0082\x00f1\x0082\x00dcH", 8, 902);
			local unmeiStandEvent = CreateEvHiMdlForNumber("unmeiStandEvent", 2031, 931);
			
			WaitLoading(riccardoStandEvent);
			WaitLoading(arionStandEvent);
			WaitLoading(unmeiStandEvent);

			SetDrawAndPause(false);
			StartBrightFade(SCREEN_AB, 0.0, 60);
			CMND_RESET_TALK_CHARA();
			StartStandEvent();
			SetHiMdlPosAndMotID(unmeiStandEvent, EV_CHARA_POS_LEFT, [
				11,
				1,
				1
			], "cp2031");
			SetHiMdlPosAndMotID(arionStandEvent, EV_CHARA_POS_RIGHT, [
				11,
				1,
				1
			], "cp0008");
			CMND_MESWIN_LOCK();
			StandEventCharaFadeWait(unmeiStandEvent, 1.0);
			CreateSpeech("ev100"); // Unmei Talk
			StandEventCharaFadeWait(arionStandEvent, 1.0);
			CreateSpeech("ev110", 0, true);  // Arion Talk	
			CreateSpeech("ev120");  // Unmei Talk
			SetHiMdlPosAndMotID(arionStandEvent, EV_CHARA_POS_RIGHT, [
				11,
				4,
				4
			], "cp0008");			
			CreateSpeech("ev130", 0, true);  // Arion Talk
			SetHiMdlPosAndMotID(riccardoStandEvent, EV_CHARA_POS_LEFT, [
				21,
				1,
				1
			], "cp0009");		
			StandEventCharaFadeWait(unmeiStandEvent, 0.0);
			StandEventCharaFadeWait(riccardoStandEvent, 1.0);
			CreateSpeech("ev140");  // Riccardo Talk
			SetHiMdlPosAndMotID(arionStandEvent, EV_CHARA_POS_RIGHT, [
				11,
				5,
				5
			], "cp0008");			
			CreateSpeech("ev150", 0, true);  // Arion Talk
			SetHiMdlPosAndMotID(unmeiStandEvent, EV_CHARA_POS_LEFT, [
				11,
				5,
				1
			], "cp2031");
			StandEventCharaFadeWait([riccardoStandEvent, arionStandEvent] , 0.0);
			StandEventCharaFadeWait(unmeiStandEvent, 1.0);
			CreateSpeech("ev160");  // Unmei Talk
			StandEventCharaFadeWait(arionStandEvent, 1.0);
			CreateSpeech("ev170", 0, true);  // Arion Talk
			StandEventCharaFadeWait(arionStandEvent, 0.0);
			SetHiMdlPosAndMotID(riccardoStandEvent, EV_CHARA_POS_RIGHT, [
				11,
				5,
				1
			], "cp0009");			
			StandEventCharaFadeWait(riccardoStandEvent, 1.0);
			CreateSpeech("ev180", 0, true);  // Riccardo Talk
			SetHiMdlPosAndMotID(riccardoStandEvent, EV_CHARA_POS_RIGHT, [
				41,
				1,
				1
			], "cp0009");
			CreateSpeech("ev190", 0, true);  // Riccardo Talk
			SetHiMdlPosAndMotID(unmeiStandEvent, EV_CHARA_POS_LEFT, [
				77,
				1,
				1
			], "cp2031");
			CreateSpeech("ev200");  // Unmei Talk
			SetHiMdlPosAndMotID(arionStandEvent, EV_CHARA_POS_RIGHT, [
				11,
				4,
				4
			], "cp0008");
			StandEventCharaFadeWait(riccardoStandEvent, 0.0);
			StandEventCharaFadeWait(arionStandEvent, 1.0);			
			CreateSpeech("ev210", 0, true);  // Arion Talk
			SetHiMdlPosAndMotID(riccardoStandEvent, EV_CHARA_POS_LEFT, [
				21,
				4,
				4
			], "cp0009");
			StandEventCharaFadeWait(unmeiStandEvent, 0.0);
			StandEventCharaFadeWait(riccardoStandEvent, 1.0);
			CreateSpeech("ev220");  // Riccardo Talk
			SetHiMdlPosAndMotID(arionStandEvent, EV_CHARA_POS_RIGHT, [
				11,
				5,
				5
			], "cp0008");
			CreateSpeech("ev230", 0, true);  // Arion Talk
			SetHiMdlPosAndMotID(riccardoStandEvent, EV_CHARA_POS_LEFT, [
				41,
				1,
				1
			], "cp0009");
			CreateSpeech("ev240");  // Riccardo Talk
			SetHiMdlPosAndMotID(unmeiStandEvent, EV_CHARA_POS_LEFT, [
				77,
				5,
				1
			], "cp2031");			
			StandEventCharaFadeWait([riccardoStandEvent, arionStandEvent] , 0.0);
			StandEventCharaFadeWait(unmeiStandEvent, 1.0);	
			CreateSpeech("ev250");  // Unmei Talk
			SetHiMdlPosAndMotID(arionStandEvent, EV_CHARA_POS_RIGHT, [
				11,
				5,
				5
			], "cp0008");
			StandEventCharaFadeWait(arionStandEvent, 1.0);
			CreateSpeech("ev260", 0, true);  // Arion Talk
			SetHiMdlPosAndMotID(riccardoStandEvent, EV_CHARA_POS_LEFT, [
				71,
				1,
				1
			], "cp0009");
			StandEventCharaFadeWait(unmeiStandEvent, 0.0);
			StandEventCharaFadeWait(riccardoStandEvent, 1.0);
			CreateSpeech("ev270");  // Riccardo Talk
			CMND_MESWIN_UNLOCK();
			EndStandEvent();
			StandEventCharaFadeWait([riccardoStandEvent, arionStandEvent, unmeiStandEvent], 0.0);
			StartBrightFade(SCREEN_AB, -1.0, EV_FADE_SLOW);
			//local off_bit = CMND_GET_DRAW_OFF_BIT();
			//CMND_SET_DRAW_OFF_BIT(off_bit | OFF_RPG);
			local hImg1 = CMND_LOAD_IMAGE("\x0089\x00f1\x0091z\x0097p1", "data/img/bbg01.xi");
			WaitLoading(hImg1);
			CMND_SET_ENABLE(hImg1, true);
			StartBrightFade(SCREEN_A, 0.0, EV_FADE_SLOW);
			CreateSpeech("ev280"); // Announcer
			StartBrightFade(SCREEN_A, -1.0, EV_FADE_SLOW);
			CMND_SET_ENABLE(hImg1, false);
			SetDrawAndPause(false);
			StartBrightFade(SCREEN_AB, 0.0, 60);
			CMND_RESET_TALK_CHARA();
			StartStandEvent();
			SetHiMdlPosAndMotID(unmeiStandEvent, EV_CHARA_POS_LEFT, [
				11,
				1,
				1
			], "cp2031");
			SetHiMdlPosAndMotID(arionStandEvent, EV_CHARA_POS_RIGHT, [
				11,
				5,
				5
			], "cp0008");
			CMND_MESWIN_LOCK();
			StandEventCharaFadeWait(unmeiStandEvent, 1.0);
			CreateSpeech("ev290");  // Unmei Talk
			StandEventCharaFadeWait(arionStandEvent, 1.0);
			CreateSpeech("ev300", 0, true);  // Arion Talk
			SetHiMdlPosAndMotID(riccardoStandEvent, EV_CHARA_POS_LEFT, [
				21,
				1,
				1
			], "cp0009");		
			StandEventCharaFadeWait(unmeiStandEvent, 0.0);
			StandEventCharaFadeWait(riccardoStandEvent, 1.0);
			CreateSpeech("ev310");  // Riccardo Talk
			CreateSpeech("ev320", 0, true);  // Arion Talk
			SetHiMdlPosAndMotID(riccardoStandEvent, EV_CHARA_POS_LEFT, [
				21,
				4,
				4
			], "cp0009");
			CreateSpeech("ev330");  // Riccardo Talk
			CreateSpeech("ev340", 0, true);  // Arion Talk
			SetHiMdlPosAndMotID(unmeiStandEvent, EV_CHARA_POS_RIGHT, [
				21,
				1,
				1
			], "cp2031");			
			StandEventCharaFadeWait(arionStandEvent, 0.0);
			StandEventCharaFadeWait(unmeiStandEvent, 1.0);
			CreateSpeech("ev350", 0, true);  // Unmei Talk
			SetHiMdlPosAndMotID(arionStandEvent, EV_CHARA_POS_RIGHT, [
				11,
				1,
				1
			], "cp0008");		
			StandEventCharaFadeWait(unmeiStandEvent, 0.0);
			StandEventCharaFadeWait(arionStandEvent, 1.0);
			SetHiMdlPosAndMotID(riccardoStandEvent, EV_CHARA_POS_LEFT, [
				71,
				1,
				1
			], "cp0009");
			CreateSpeech("ev360");  // Riccardo Talk
									
			participateQuestion = CMND_MESWIN_GET_SEL();
			
			CMND_MESWIN_UNLOCK();
			EndStandEvent();
		
			CMND_DELETE_CHARA(unmeiStandEvent);
			CMND_DELETE_CHARA(arionStandEvent);
			CMND_DELETE_CHARA(riccardoStandEvent);;
		} else {
			CreateSpeech("welcomeBack");
			participateQuestion = CMND_MESWIN_GET_SEL();
		}
			
		if (participateQuestion != 0)
		{
			CreateSpeech("challengeRefused");
			CMND_MESWIN_UNLOCK();
			CMND_SET_GLOBAL_BIT_FLAG(1402, 0);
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
			return;
		}
		else
		{
			if (!CMND_GET_GLOBAL_BIT_FLAG(2004)) 
			{
				CMND_SET_GLOBAL_BIT_FLAG(2004, true);
			}
			
			CreateSpeech("challengeAccepted");

			ReserveMapJump("mr05b01_vr", [
				0,
				0,
				165,
				180
			], false);			
		}
	}
};

Event <- function ()
{
	ReserveMapJump("mr05b01_vr", [
		0,
		0,
		155,
		180
	], false);	
};