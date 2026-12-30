firstPlayer <- 0;
leader <- 0;
xavier <- 0;
shawn <- 0;
xavierNpc <- 0;
shawnNpc <- 0;

win_flag <- 56;
recruit_flag <- 57;
recruit_xavier_flag <- 58;

SetEvent <- function (playerX = -678, bustups = false)
{
	// Turn top screen to black
	StartBrightFade(SCREEN_A, -1.0, 30);

	// Save the first player
	firstPlayer = CMND_GET_CHARA_HANDLE(GET_HANDLE_TYPE_CTRL_PC, true);

	// Init camera
	local hCam = CMND_GET_ACT_CAMERA();
	CamCtrlInit(hCam);

	// The map characters can't move during an event, so event models replace the first player and the pirates
	xavierNpc = CMND_GET_CHARA_HANDLE(GET_HANDLE_TYPE_NPC, "npc_pirate_xavier", true);
	shawnNpc = CMND_GET_CHARA_HANDLE(GET_HANDLE_TYPE_NPC, "npc_pirate_shawn", true);
	leader = CMND_CREATE_CHARA(0, "leaderRpg", "dmy", false, false);
	xavier = CreateEvLowMdlForNumber("xavierRpg", 2033, 7, false, false, false, DEV_MEM_NAME_EVENT, !bustups);
	shawn = CreateEvLowMdlForNumber("shawnRpg", 2032, 7, false, false, false, DEV_MEM_NAME_EVENT, !bustups);

	// Wait
	WaitLoading(leader);
	WaitLoading(xavier);
	WaitLoading(shawn);

	SetCharaPosAndMotName(leader, [
		playerX, // X
		0.8, // Z
		80, // Y
		-90
	], "\x0097\x00a7\x0082\x00bf01");
	SetCharaPosAndMotName(xavier, [
		-694, // X
		0.8, // Z
		74, // Y
		-90
	], "\x0097\x00a7\x0082\x00bf01");
	SetCharaPosAndMotName(shawn, [
		-694, // X
		0.8, // Z
		86, // Y
		-90
	], "\x0097\x00a7\x0082\x00bf01");

	// Enable the event models and hide the map ones
	CMND_SET_ENABLE(leader, true);
	CMND_SET_ENABLE(xavier, true);
	CMND_SET_ENABLE(shawn, true);
	CMND_SET_ENABLE(firstPlayer, false);
	CMND_SET_ENABLE(xavierNpc, false);
	CMND_SET_ENABLE(shawnNpc, false);

	SetDrawAndPause(false);

	// The pirates turn to the first player
	CMND_CHR_TURN_TRG(xavier, leader, 0.0, 15.0, true);
	CMND_CHR_TURN_TRG(shawn, leader, 0.0, 15.0, true);
	WaitFrame(15);
	CMND_SET_MOTION(xavier, "\x0097\x00a7\x0082\x00bf01");
	CMND_SET_MOTION(shawn, "\x0097\x00a7\x0082\x00bf01");

	StartBrightFade(SCREEN_AB, 0.0, EV_FADE_SLOW);
}

EndEvent <- function ()
{
	StartBrightFade(SCREEN_AB, -1.0, EV_FADE_SLOW);

	// Back to the map characters
	CMND_SET_ENABLE(xavierNpc, true);
	CMND_SET_ENABLE(shawnNpc, true);
	CMND_DELETE_CHARA(xavier);
	CMND_DELETE_CHARA(shawn);
	CMND_SET_ENABLE(firstPlayer, true);
	CMND_CHR_WARP_SET(leader, true);
	SetDrawAndPause(true);
	PlayerToTenmaEnd(leader);
	CMND_DELETE_CHARA(leader);
	SetExitRpgCamera();
	CamCtrlExit();
}

Recruit <- function (pirate)
{
	SetEvent(-664, true);

	local joiner = shawn;
	local other = xavier;
	local speech = "join_shawn";

	if (pirate == "para_cp2033") {
		joiner = xavier;
		other = shawn;
		speech = "join_xavier";
	}

	// The pirate walks to the first player
	CMND_CHR_POS_VAL_TRG(joiner, [
		-674, // X
		0.8, // Z
		80 // Y
	], 999, 0, EV_MINI_CHARA_MOVE_SPEED_WALK);

	while (CMND_CHR_POS_VAL_IS_MOVING(joiner))
	{
		suspend();
	}

	// The pirate faces the first player, who looks at him
	CMND_CHR_TURN_TRG(joiner, leader, 0.0, 15.0, true);
	WaitFrame(15);
	CMND_SET_MOTION(joiner, "\x0097\x00a7\x0082\x00bf01");
	EvLowMdlSetLookAtChara_Head(leader, joiner);

	// The other pirate is shocked
	CMND_CHR_TURN_TRG(other, joiner, 0.0, 15.0, true);
	CMND_SET_ICON_TO_CHARA(other, "\x0083r\x0083b\x0083N\x0083\x008a01");
	CMND_SET_MOTION(other, "\x008b\x00c1\x0082\x00ad02");
	WaitFrame(30);

	// He apologizes to his mate
	CMND_CHR_TURN_TRG(joiner, other, 0.0, 15.0, true);
	WaitFrame(15);
	CMND_SET_MOTION(joiner, "\x0097\x00a7\x0082\x00bf01");
	CreateSpeech(speech + "1");

	// Then he turns back to the first player
	CMND_CHR_TURN_TRG(joiner, leader, 0.0, 15.0, true);
	WaitFrame(15);
	CMND_SET_MOTION(joiner, "\x0097\x00a7\x0082\x00bf01");
	CreateSpeech(speech + "2");

	CMND_SET_MOTION(other, "\x0097\x00a7\x0082\x00bf01");

	// Recruitment window
	StartBrightFade(SCREEN_AB, -1.0, 30.0);

	local now_draw_off_bit = CMND_GET_DRAW_OFF_BIT();
	local now_pause_bit = CMND_GET_PAUSE_BIT();
	CMND_SET_DRAW_OFF_BIT(now_draw_off_bit | OFF_RPG_MINIMAP);
	CMND_SET_PAUSE_BIT(now_pause_bit | OFF_RPG_MINIMAP);
	CMND_MAKE_CHILD_MENU_SCENE("AddMember", CMND_GET_HASH(pirate));
	suspend();

	while (CMND_IS_RUN_CHILD_SCENE()) {
		suspend();
	}

	CMND_SET_DRAW_OFF_BIT(now_draw_off_bit);
	CMND_SET_PAUSE_BIT(now_pause_bit);

	// If this flag is true, it means that the user has enabled level sharing between party
	if (CMND_GET_GLOBAL_BIT_FLAG(1749)) {
		local newPlayer = CMND_GET_PARTY_HANDLE(pirate);

		if (newPlayer) {
			SetPlayerLevelSameAsParty(newPlayer);
		}
	}

	StartBrightFade(SCREEN_AB, 0.0, EV_FADE_SLOW);

	//end event
	EndEvent();
}

Event <- function ()
{
	local recruit = CMND_GET_TEMP_BIT_FLAG(recruit_flag);
	local pirate = "para_cp2032";

	if (CMND_GET_TEMP_BIT_FLAG(recruit_xavier_flag)) {
		pirate = "para_cp2033";
	}

	CMND_SET_TEMP_BIT_FLAG(win_flag, false);
	CMND_SET_TEMP_BIT_FLAG(recruit_flag, false);
	CMND_SET_TEMP_BIT_FLAG(recruit_xavier_flag, false);

	// A pirate joins the team
	if (recruit) {
		Recruit(pirate);
		return;
	}

	local hasShawn = CMND_GET_PARTY_HANDLE("para_cp2032");
	local hasXavier = CMND_GET_PARTY_HANDLE("para_cp2033");

	SetEvent();

	local leaderStandEvent = CreateEvHiMdlForManipChara("leaderStandEvent");
	local xavierStandEvent = CreateEvHiMdlForNumber("xavierStandEvent", 2033, 7, false);
	local shawnStandEvent = CreateEvHiMdlForNumber("shawnStandEvent", 2032, 7, false);
	WaitLoading(leaderStandEvent);
	WaitLoading(xavierStandEvent);
	WaitLoading(shawnStandEvent);

	StartBrightFade(SCREEN_AB, 0.0, 60);
	CMND_RESET_TALK_CHARA();
	StartStandEvent();
	SetHiMdlPosAndMotID(leaderStandEvent, EV_CHARA_POS_LEFT, [
		11,
		1,
		1
	], "", CMND_GET_CHARABASEID(CMND_GET_PT_TOP_CHARA_CRC()));
	SetHiMdlPosAndMotID(xavierStandEvent, EV_CHARA_POS_DUO_RIGHT, [
		61,
		2,
		2
	], "cp2033");
	SetHiMdlPosAndMotID(shawnStandEvent, EV_CHARA_POS_DUO_RIGHT2, [
		11,
		1,
		3
	], "cp2032");
	StandEventCharaFadeWait([leaderStandEvent, xavierStandEvent, shawnStandEvent], 1.0);
	CMND_MESWIN_LOCK();

	if (hasShawn && hasXavier)
	{
		// Both pirates are already in the team
		CreateSpeech("congrats_xavier", 0, true);
		CreateSpeech("congrats_shawn", 0, true);

	} else {

		// The pirate who is still missing doesn't speak
		local shawnSpeaks = !hasXavier;

		if (!hasShawn && !hasXavier) {
			shawnSpeaks = CMND_BTL_GET_RAND(0, 2) == 1;
		}

		if (shawnSpeaks) {
			CreateSpeech("missing_shawn", 0, true);
		} else {
			CreateSpeech("missing_xavier", 0, true);
		}
	}

	StandEventCharaFadeWait([leaderStandEvent, xavierStandEvent, shawnStandEvent], 0.0);
	CMND_MESWIN_UNLOCK();
	EndStandEvent();
	CMND_DELETE_CHARA(leaderStandEvent);
	CMND_DELETE_CHARA(xavierStandEvent);
	CMND_DELETE_CHARA(shawnStandEvent);

	//end event
	EndEvent();
}
