meet_dark_flag <- 12;
dark_path_flag <- 13;
raimon_path_flag <- 14;
win_flag <- 15;

bgm <- 0;
firstPlayer <- 0;

PlayBGM <- function (newBgm)
{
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
	
	// play the newest bgm
	CMND_SND_PLAY(bgm);	
}

Event <- function ()
{
	// Turn top screen to black
	StartBrightFade(SCREEN_A, -1.0, 30);
	
	// Get first player
	firstPlayer = CMND_GET_CHARA_HANDLE(GET_HANDLE_TYPE_CTRL_PC);

	// disable first player
	CMND_SET_ENABLE(firstPlayer, false);

	// Enable screen + ost
	PlayBGM("M_04");
	StartBrightFade(SCREEN_AB, 0.0, EV_FADE_SLOW);

	// Prepare high models for stand event
	local markStandEvent = CreateEvHiMdlForNumber("markStandEvent", 1701, 219, true, true);
	local samStandEvent = CMND_CREATE_CHARA(4, "samStandEvent", "Talk", 2039, 401, true, true, false, 402, 0, false, false, DEV_MEM_NAME_EVENT, 0);	
	local timStandEvent = CMND_CREATE_CHARA(4, "timStandEvent", "Talk", 2043, 401, true, true, false, 402, 0, false, false, DEV_MEM_NAME_EVENT, 0);	
	local todStandEvent = CMND_CREATE_CHARA(4, "todStandEvent", "Talk", 2041, 401, true, true, false, 402, 0, false, false, DEV_MEM_NAME_EVENT, 0);	
	local kevinStandEvent = CMND_CREATE_CHARA(4, "kevinStandEvent", "Talk", 2047, 401, true, true, false, 402, 0, false, false, DEV_MEM_NAME_EVENT, 0);	
	local steveStandEvent = CMND_CREATE_CHARA(4, "steveStandEvent", "Talk", 2042, 401, true, true, false, 402, 0, false, false, DEV_MEM_NAME_EVENT, 0);	
	local maxStandEvent = CMND_CREATE_CHARA(4, "maxStandEvent", "Talk", 2044, 401, true, true, false, 402, 0, false, false, DEV_MEM_NAME_EVENT, 0);	
	local jimStandEvent = CMND_CREATE_CHARA(4, "jimStandEvent", "Talk", 2040, 401, true, true, false, 402, 0, false, false, DEV_MEM_NAME_EVENT, 0);	
	local nathanStandEvent = CMND_CREATE_CHARA(4, "nathanStandEvent", "Talk", 2046, 401, true, true, false, 402, 0, false, false, DEV_MEM_NAME_EVENT, 0);	
	local shawnStandEvent = CreateEvHiMdlForNumber("shawnStandEvent", 1759, 219);
	local axelStandEvent = CreateEvHiMdlForNumber("axelStandEvent", 1710, 219);
	local aliusEffect = CMND_CREATE_CHARA(3, "aliusEffect", "data/effect/ega0055.xc", "Talk");

	// Load only mark, nathan and alius models to preserve resources
	WaitLoading(markStandEvent);
	WaitLoading(nathanStandEvent);
	WaitLoading(aliusEffect);

	StartBrightFade(SCREEN_AB, 0.0, 60);
	CMND_RESET_TALK_CHARA();
	StartStandEvent();
	SetHiMdlPosAndMotID(markStandEvent, EV_CHARA_POS_LEFT, [
		74,
		8,
		3
	], "cp1701");
	SetHiMdlPosAndMotID(nathanStandEvent, EV_CHARA_POS_CENTER, [
		63,
		6,
		6
	], "cp2046");
	SetCharaPosAndMotName(aliusEffect, [
		0,
		-10.5,
		-16.0,
		0
	], "loop");
	CMND_SET_CHARA_SCALE(aliusEffect, 0.50);	
	CMND_MESWIN_LOCK();
	StandEventCharaFadeWait(markStandEvent, 1.0);
	CreateSpeech("ev10"); // Mark Talk
	StandEventCharaFadeWait(markStandEvent, 0.0);
	StandEventCharaFadeWait(nathanStandEvent, 1.0);
	CreateSpeech("ev20"); // Nathan Talk
	StandEventCharaFadeWait(nathanStandEvent, 0.0);
	SetHiMdlPosAndMotID(markStandEvent, EV_CHARA_POS_LEFT, [
		89,
		8,
		8
	], "cp1701");
	SetHiMdlPosAndMotID(nathanStandEvent, EV_CHARA_POS_RIGHT, [
		22,
		6,
		6
	], "cp2046");
	StandEventCharaFadeWait(markStandEvent, 1.0);
	CreateSpeech("ev30"); // Mark Talk	
	StandEventCharaFadeWait(nathanStandEvent, 1.0);
	CreateSpeech("ev40", 0, true); // Nathan Talk
	CMND_MESWIN_UNLOCK();
	CMND_RESET_TALK_CHARA();

	PlayBGM("evt_013");
	StartWhiteFadeOut(SCREEN_A, 0.0);
	StandEventCharaFadeWait(markStandEvent, 0.0);
	StandEventCharaFadeWait(nathanStandEvent, 0.0);			
	WaitFrame(5);
	SetHiMdlPosAndMotID(nathanStandEvent, EV_CHARA_POS_CENTER, [
		71,
		6,
		6
	], "cp2046");	
	CMND_RESET_TALK_CHARA();
	StandEventCharaFadeWait(nathanStandEvent, 1.0);
	StandEventCharaFadeWait(aliusEffect, 0.50);
	WaitFrame(5);
	PlayBGM("M_125");
	WaitFrame(5);	
	StartWhiteFadeIn(SCREEN_A, 0.0);
	CreateSpeech("ev45"); // Narrator Talk

	CMND_MESWIN_LOCK();
	
	StandEventCharaFadeWait([nathanStandEvent, aliusEffect], 0.0);
	CMND_SET_ENABLE(aliusEffect, false);
	CMND_DELETE_CHARA(aliusEffect);	
	SetHiMdlPosAndMotID(markStandEvent, EV_CHARA_POS_LEFT, [
		74,
		8,
		3
	], "cp1701");
	SetHiMdlPosAndMotID(nathanStandEvent, EV_CHARA_POS_RIGHT, [
		62,
		2,
		3
	], "cp2046");	
	StandEventCharaFadeWait(markStandEvent, 1.0);
	CreateSpeech("ev60"); // Mark Talk
	
	StandEventCharaFadeWait(nathanStandEvent, 1.0);
	CreateSpeech("ev70", 0, true); // Nathan Talk
	CreateSpeech("ev80"); // Mark Talk
	CreateSpeech("ev90", 0, true); // Nathan Talk
	CreateSpeech("ev100"); // Mark Talk	
	
	StandEventCharaFadeWait([markStandEvent, nathanStandEvent], 0.0);
	WaitLoading(todStandEvent);
	SetHiMdlPosAndMotID(todStandEvent, EV_CHARA_POS_CENTER, [
		61,
		2,
		2
	], "cp2041");
	StandEventCharaFadeWait(todStandEvent, 1.0);
	CreateSpeech("ev110"); // Tod Talk
	StandEventCharaFadeWait(todStandEvent, 0.0);
	CMND_DELETE_CHARA(todStandEvent);
	
	WaitLoading(kevinStandEvent);
	SetHiMdlPosAndMotID(kevinStandEvent, EV_CHARA_POS_CENTER, [
		71,
		3,
		1
	], "cp2047");
	StandEventCharaFadeWait(kevinStandEvent, 1.0);
	CreateSpeech("ev120"); // Kevin Talk
	StandEventCharaFadeWait(kevinStandEvent, 0.0);

	WaitLoading(axelStandEvent);
	SetHiMdlPosAndMotID(axelStandEvent, EV_CHARA_POS_DUO_LEFT2, [
		24,
		5,
		3
	], "cp1710");
	WaitLoading(shawnStandEvent);
	SetHiMdlPosAndMotID(shawnStandEvent, EV_CHARA_POS_DUO_LEFT, [
		74,
		8,
		3
	], "cp1759");
	WaitLoading(kevinStandEvent);
	CreateCustomStandEvent(kevinStandEvent, [
		4,
		-13.5,
		-21.0,
		-30
	], [	
		21,
		2,
		2
	]);
	StandEventCharaFadeWait([axelStandEvent, shawnStandEvent, kevinStandEvent], 1.0);
	CreateSpeech("ev130"); // Shawn Talk
	CreateSpeech("ev135"); // Axel Talk
	StandEventCharaFadeWait([axelStandEvent, shawnStandEvent, kevinStandEvent], 0.0);
	CMND_DELETE_CHARA(axelStandEvent);
	CMND_DELETE_CHARA(shawnStandEvent);	
	CMND_DELETE_CHARA(kevinStandEvent);		
	StandEventCharaFadeWait(markStandEvent, 1.0);
	CreateSpeech("ev140"); // Mark Talk		
	StandEventCharaFadeWait(markStandEvent, 0.0);

	WaitLoading(samStandEvent);
	SetHiMdlPosAndMotID(samStandEvent, EV_CHARA_POS_CENTER, [
		21,
		3,
		3
	], "cp2039");
	StandEventCharaFadeWait(samStandEvent, 1.0);
	CreateSpeech("ev150"); // Sam Talk
	StandEventCharaFadeWait(samStandEvent, 0.0);
	CMND_DELETE_CHARA(samStandEvent);
	
	WaitLoading(maxStandEvent);
	SetHiMdlPosAndMotID(maxStandEvent, EV_CHARA_POS_CENTER, [
		19,
		3,
		3
	], "cp2044");
	StandEventCharaFadeWait(maxStandEvent, 1.0);
	CreateSpeech("ev160"); // Sam Talk
	StandEventCharaFadeWait(maxStandEvent, 0.0);
	CMND_DELETE_CHARA(maxStandEvent);
	
	WaitLoading(steveStandEvent);
	SetHiMdlPosAndMotID(steveStandEvent, EV_CHARA_POS_CENTER, [
		41,
		2,
		2
	], "cp2042");
	StandEventCharaFadeWait(steveStandEvent, 1.0);
	CreateSpeech("ev170"); // Steve Talk
	StandEventCharaFadeWait(steveStandEvent, 0.0);
	CMND_DELETE_CHARA(steveStandEvent);	

	WaitLoading(timStandEvent);
	SetHiMdlPosAndMotID(timStandEvent, EV_CHARA_POS_CENTER, [
		71,
		3,
		3
	], "cp2043");
	StandEventCharaFadeWait(timStandEvent, 1.0);
	CreateSpeech("ev180"); // Tim Talk
	StandEventCharaFadeWait(timStandEvent, 0.0);
	CMND_DELETE_CHARA(timStandEvent);
	
	WaitLoading(jimStandEvent);
	SetHiMdlPosAndMotID(jimStandEvent, EV_CHARA_POS_CENTER, [
		21,
		7,
		7
	], "cp2040");
	StandEventCharaFadeWait(jimStandEvent, 1.0);
	CreateSpeech("ev190"); // Jim Talk
	StandEventCharaFadeWait(jimStandEvent, 0.0);
	CMND_DELETE_CHARA(jimStandEvent);	

	SetHiMdlPosAndMotID(markStandEvent, EV_CHARA_POS_LEFT, [
		89,
		8,
		8
	], "cp1701");
	SetHiMdlPosAndMotID(nathanStandEvent, EV_CHARA_POS_RIGHT, [
		22,
		6,
		6
	], "cp2046");
	StandEventCharaFadeWait(markStandEvent, 1.0);
	CreateSpeech("ev200"); // Mark Talk		
	StandEventCharaFadeWait(nathanStandEvent, 1.0);
	CreateSpeech("ev210", 0, true);

	CreateSpeech("ev220"); // Narrator Talk

	local pathQuestion = CMND_MESWIN_GET_SEL();
	local battleEventId = "btl0318";

	if (pathQuestion == 0)
	{
		// Mark
		CreateSpeech("ev230_b"); // Narrator Talk
	} else {
		// Nathan
		CreateSpeech("ev230_a"); // Narrator Talk
		battleEventId = "btl0319";
	}
	
	// Run battle
	EncountEffect();
	CMND_SOCCER_BATTLE("mf24b01c", battleEventId, {});

	// Close stand event
	EndStandEvent();
	CMND_MESWIN_UNLOCK();

	// Clean up mark and nathan models
	CMND_DELETE_CHARA(markStandEvent);
	CMND_DELETE_CHARA(nathanStandEvent);	
}