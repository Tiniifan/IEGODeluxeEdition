firstPlayer <- 0;
arion <- 0;
unmei <- 0;
bgm <- 0;

Event <- function ()
{
	// Turn top screen to black
	StartBrightFade(SCREEN_A, -1.0, 30);

	// Get first player
	firstPlayer = CMND_GET_CHARA_HANDLE(GET_HANDLE_TYPE_CTRL_PC);	

	// Create npc
	local sabel = CreateEvLowMdlForCharaNo_NPCOnly("sabel", 24);
	local destin = CreateEvLowMdlForNumber("destin", 2031, 931);
	local victor = CreateEvLowMdlForNumber("victor", 10, 902);
	local arion = PlayerToTenmaBgn(902);
	local vinci = CreateEvLowMdlForCharaNo_NPCOnly("vinci", 1052);
	local gerasimov = CreateEvLowMdlForCharaNo_NPCOnly("gerasimov", 1043);	

	// Wait
	WaitLoading(sabel);
	WaitLoading(destin);
	WaitLoading(arion);
	WaitLoading(victor);
	WaitLoading(vinci);
	WaitLoading(gerasimov);

	// Set Position
	SetCharaPosAndMotName(sabel, [
		-5,
		0,
		130,
		360		
	], "\x0097\x00a7\x0082\x00bf01");
	SetCharaPosAndMotName(destin, [
		5,
		0,
		130,
		360		
	], "\x0097\x00a7\x0082\x00bf01");
	SetCharaPosAndMotName(victor, [
		-5,
		0,
		155,
		180		
	], "\x0097\x00a7\x0082\x00bf01");	
	SetCharaPosAndMotName(arion, [
		5,
		0,
		155,
		180		
	], "\x0097\x00a7\x0082\x00bf01");
	SetCharaPosAndMotName(vinci, [
		-25,
		0,
		55,
		360		
	], "\x0097\x00a7\x0082\x00bf01");
	SetCharaPosAndMotName(gerasimov, [
		25,
		0,
		55,
		360		
	], "\x0097\x00a7\x0082\x00bf01");

	// Enable npc and remove first player
	CMND_SET_ENABLE(sabel, true);
	CMND_SET_ENABLE(destin, true);
	CMND_SET_ENABLE(victor, true);
	CMND_SET_ENABLE(arion, true);
	CMND_SET_ENABLE(firstPlayer, false);

	// Enable screen
	SetDrawAndPause(false);
	StartBrightFade(SCREEN_AB, 0.0, EV_FADE_SLOW);

	CMND_SET_ICON_TO_CHARA(victor, "\x0083r\x0083b\x0083N\x0083\x008a01");
	QuickTurn(victor, sabel, true, false);
	WaitFrame(60);

	local victorStandEvent = CreateEvHiMdlForNumber("victorStandEvent", 10, 902);
	local arionStandEvent = CreateEvHiMdlForNumber("arionStandEvent", 8, 902);
	local destinStandEvent = CreateEvHiMdlForNumber("destinStandEvent", 2031, 931);
	local sabelStandEvent = CreateEvHiMdlForCharaNo_NPCOnly("sabelStandEvent", 24);

	WaitLoading(victorStandEvent);
	WaitLoading(arionStandEvent);
	WaitLoading(destinStandEvent);
	WaitLoading(sabelStandEvent);

	CMND_RESET_TALK_CHARA();
	StartStandEvent();
	SetHiMdlPosAndMotID(victorStandEvent, EV_CHARA_POS_LEFT, [
		71,
		3,
		1
	], "cp0010");
	SetHiMdlPosAndMotID(sabelStandEvent, EV_CHARA_POS_RIGHT, [
		21,
		1,
		1
	], "cn0024");
	CMND_MESWIN_LOCK();
	StandEventCharaFadeWait(victorStandEvent, 1.0);
	CreateSpeech("ev100"); // Victor Talk
	StandEventCharaFadeWait(sabelStandEvent, 1.0);
	CreateSpeech("ev110", 0, true);  // Sabel Talk	
	StandEventCharaFadeWait([victorStandEvent, sabelStandEvent], 0.0);
	SetHiMdlPosAndMotID(destinStandEvent, EV_CHARA_POS_LEFT, [
		21,
		1,
		1
	], "cp2031");
	SetHiMdlPosAndMotID(victorStandEvent, EV_CHARA_POS_RIGHT, [
		91,
		3,
		1
	], "cp0010");
	StandEventCharaFadeWait(destinStandEvent, 1.0);
	CreateSpeech("ev120"); // Destin Talk
	StandEventCharaFadeWait(victorStandEvent, 1.0);
	CreateSpeech("ev130", 0, true);  // Victor Talk	
	CreateSpeech("ev140"); // Destin Talk
	CreateSpeech("ev150", 0, true);  // Victor Talk
	CreateSpeech("ev160"); // Destin Talk
	CMND_MESWIN_UNLOCK();
	EndStandEvent();
	CMND_DELETE_CHARA(victorStandEvent);
	CMND_DELETE_CHARA(arionStandEvent);
	CMND_DELETE_CHARA(destinStandEvent);
	CMND_DELETE_CHARA(sabelStandEvent);

	QuickTurn(destin, sabel, true, false);
	CreateSpeech("ev170"); // Destin Talk

	local vinciWalk = function () : ( vinci )
	{
		WaitFrame(1);
		CMND_SET_ENABLE(vinci, true);
		CMND_CHR_POS_VAL_TRG(vinci, [
			-25,
			0,
			130
		], 999, 0, EV_MINI_CHARA_MOVE_SPEED_WALK);
		
		while (CMND_CHR_POS_VAL_IS_MOVING(vinci))
		{
			suspend();
		}

		CMND_CHR_TURN_AUTO_TRG(vinci, 0, 360, 1);
	};	

	local gerasimovWalk = function () : ( gerasimov )
	{
		WaitFrame(1);
		CMND_SET_ENABLE(gerasimov, true);
		CMND_CHR_POS_VAL_TRG(gerasimov, [
			25,
			0,
			130
		], 999, 0, EV_MINI_CHARA_MOVE_SPEED_WALK);
		
		while (CMND_CHR_POS_VAL_IS_MOVING(gerasimov))
		{
			suspend();
		}
		
		CMND_CHR_TURN_AUTO_TRG(gerasimov, 0, 360, 1);
	};		

	InitChildThread(2);
	AddChildThread(vinciWalk);
	AddChildThread(gerasimovWalk);
	RunChildThread();

	CMND_SET_ICON_TO_CHARA(destin, "\x0083r\x0083b\x0083N\x0083\x008a01");
	QuickTurn(destin, vinci, true, false);
	CreateSpeech("ev180"); // Destin Talk
	QuickTurn(destin, gerasimov, true, false);
	CreateSpeech("ev190"); // Destin Talk
	QuickTurn(destin, arion, true, false);
	CreateSpeech("ev200"); // Destin Talk
	CreateSpeech("ev210"); // Arion Talk
	CreateSpeech("ev220"); // Destin Talk
	QuickTurn(destin, sabel, true, true);
	CreateSpeech("ev230"); // Sabel Talk
	CreateSpeech("ev240"); // Destin Talk
	CreateSpeech("ev250"); // Sabel Talk
	QuickTurn(destin, arion, true, false);
	QuickTurn(sabel, victor, true, false);
	CreateSpeech("ev260"); // Destin Talk

	StartBrightFade(SCREEN_AB, -1.0, EV_FADE_SLOW);
	CMND_SET_ENABLE(firstPlayer, true);
	CMND_CHR_WARP_SET(arion, true);
	SetDrawAndPause(true);
	PlayerToTenmaEnd(arion);
	SetExitRpgCamera();
	CamCtrlExit();

	// npc_vinci
	// npc_destin
	// npc_sabel
	// npc_guard
	// npc_gerasimov
};