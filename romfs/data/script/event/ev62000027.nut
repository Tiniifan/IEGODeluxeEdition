firstPlayer <- 0;
arion <- 0;
nakata <- 0;
riccardo <- 0;

win_1 <- 12;
win_2 <- 14;
win_3 <- 15;
lost <- 30;

SetEvent <- function (hideQuickTurn, enableScreenAtEnd)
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

	// Init camera
	local hCam = CMND_GET_ACT_CAMERA();
	CamCtrlInit(hCam);

	// Create npc tenma and npc factory guy
	arion = PlayerToTenmaBgn(902);
	nakata = CMND_GET_CHARA_HANDLE(GET_HANDLE_TYPE_NPC, "eventNakata2");

	// Init position
	//SetCharaPosAndMotName(arion, firstPlayerLocation, "\x0097\x00a7\x0082\x00bf01");

	// Wait
	WaitLoading(arion);
	WaitLoading(nakata);

	SetCharaPosAndMotName(arion, [
		-6, // X
		-10, // Z
		85, // Y
		180
	], "\x0097\x00a7\x0082\x00bf01");

	// Enable tenma, factory npc and remove first player
	CMND_SET_ENABLE(arion, true);
	CMND_SET_ENABLE(nakata, true);
	CMND_SET_ENABLE(firstPlayer, false);

	SetDrawAndPause(false);

	if (hideQuickTurn)
	{
		QuickTurn(arion, nakata, true, true);
		//CMND_SET_MOTION(nakata, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b01");

		if (enableScreenAtEnd)
		{
			StartBrightFade(SCREEN_AB, 0.0, EV_FADE_SLOW);
		}

	} else {
		StartBrightFade(SCREEN_AB, 0.0, EV_FADE_SLOW);
		QuickTurn(arion, nakata, true, true);
		//CMND_SET_MOTION(nakata, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b01");
	}

}

Event <- function ()
{
	SetEvent(true, true);

	local arionStandEvent = CreateEvHiMdlForNumber("arionStandEvent", 8, 902);
	local nakataStandEvent = CreateEvHiMdlForNumber("nakataStandEvent", 2035, 117);
	local riccardoStandEvent = CreateEvHiMdlForNumber("riccardoStandEvent", 9, 902);
	WaitLoading(arionStandEvent);
	WaitLoading(nakataStandEvent);
	WaitLoading(riccardoStandEvent);

	StartBrightFade(SCREEN_AB, 0.0, 60);
	CMND_RESET_TALK_CHARA();
	StartStandEvent();
	SetHiMdlPosAndMotID(arionStandEvent, EV_CHARA_POS_DUO_LEFT, [
		11,
		2,
		2
	], "cp0008");
	SetHiMdlPosAndMotID(riccardoStandEvent, EV_CHARA_POS_DUO_LEFT2, [
		11,
		2,
		2
	], "cp0009");
	SetHiMdlPosAndMotID(nakataStandEvent, EV_CHARA_POS_RIGHT, [
		11,
		2,
		2
	], "cp2035");
	StandEventCharaFadeWait([arionStandEvent, riccardoStandEvent, nakataStandEvent], 1.0);
	CMND_MESWIN_LOCK();
	if (CMND_GET_TEMP_BIT_FLAG(lost)) {

		CreateSpeech("nakatalost", true);
		StandEventCharaFadeWait([arionStandEvent, riccardoStandEvent, nakataStandEvent], 0.0);
		CMND_SET_TEMP_BIT_FLAG(lost, false);
		CMND_SET_TEMP_BIT_FLAG(win_1, false);
		CMND_SET_TEMP_BIT_FLAG(win_2, false);
		CMND_SET_TEMP_BIT_FLAG(win_3, false);
		CMND_MESWIN_UNLOCK();
		EndStandEvent();
		CMND_DELETE_CHARA(arionStandEvent);
		CMND_DELETE_CHARA(riccardoStandEvent);
		CMND_DELETE_CHARA(nakataStandEvent);

	}
	if (CMND_GET_TEMP_BIT_FLAG(win_1) && !CMND_GET_TEMP_BIT_FLAG(win_2)) {

		CreateSpeech("nakatawin1", true);
		StandEventCharaFadeWait([arionStandEvent, riccardoStandEvent, nakataStandEvent], 0.0);
		CMND_MESWIN_UNLOCK();
		EndStandEvent();
		CMND_DELETE_CHARA(arionStandEvent);
		CMND_DELETE_CHARA(riccardoStandEvent);
		CMND_DELETE_CHARA(nakataStandEvent);
		EncountEffect();
		CMND_SOCCER_BATTLE("mf02b11", "btl0321", true);

	}
	if (CMND_GET_TEMP_BIT_FLAG(win_2) && !CMND_GET_TEMP_BIT_FLAG(win_3)) {

		CreateSpeech("nakatawin2", true);
		StandEventCharaFadeWait([arionStandEvent, riccardoStandEvent, nakataStandEvent], 0.0);
		CMND_MESWIN_UNLOCK();
		EndStandEvent();
		CMND_DELETE_CHARA(arionStandEvent);
		CMND_DELETE_CHARA(riccardoStandEvent);
		CMND_DELETE_CHARA(nakataStandEvent);
		EncountEffect();
		CMND_SOCCER_BATTLE("mf02b11", "btl0321", true);

	}
	if (CMND_GET_TEMP_BIT_FLAG(win_3)) {

		CreateSpeech("nakatawin3", true);

		if (!CMND_GET_PARTY_HANDLE("para_cp2035")) {

			CreateSpeech("nakata_not_recruited", true);

			CMND_MESWIN_UNLOCK();

			StartBrightFade(SCREEN_AB, -1.0, 30.0);
			StandEventCharaFadeWait([arionStandEvent, riccardoStandEvent, nakataStandEvent], 0.0);
			EndStandEvent();
			CMND_DELETE_CHARA(arionStandEvent);
			CMND_DELETE_CHARA(riccardoStandEvent);
			CMND_DELETE_CHARA(nakataStandEvent);

			local now_draw_off_bit = CMND_GET_DRAW_OFF_BIT();
			local now_pause_bit = CMND_GET_PAUSE_BIT();
			CMND_SET_DRAW_OFF_BIT(now_draw_off_bit | OFF_RPG_MINIMAP);
			CMND_SET_PAUSE_BIT(now_pause_bit | OFF_RPG_MINIMAP);

			CMND_MAKE_CHILD_MENU_SCENE("AddMember", CMND_GET_HASH("para_cp2035"));
			suspend();

			while (CMND_IS_RUN_CHILD_SCENE()) {
				suspend();
			}

			if (CMND_GET_GLOBAL_BIT_FLAG(1749)) {

				local nakataHandle = CMND_GET_PARTY_HANDLE("para_cp2035");
				SetPlayerLevelSameAsParty(nakataHandle);

			}

			CMND_SET_DRAW_OFF_BIT(now_draw_off_bit);
			CMND_SET_PAUSE_BIT(now_pause_bit);
			StartBrightFade(SCREEN_AB, 0.0, EV_FADE_SLOW);

		} else {

			CreateSpeech("nakata_recruited", true);

			CMND_MESWIN_UNLOCK();

			StartBrightFade(SCREEN_AB, -1.0, 30.0);
			StandEventCharaFadeWait([arionStandEvent, riccardoStandEvent, nakataStandEvent], 0.0);
			EndStandEvent();
			CMND_DELETE_CHARA(arionStandEvent);
			CMND_DELETE_CHARA(riccardoStandEvent);
			CMND_DELETE_CHARA(nakataStandEvent);

		}

		CMND_SET_TEMP_BIT_FLAG(win_1, false);
		CMND_SET_TEMP_BIT_FLAG(win_2, false);
		CMND_SET_TEMP_BIT_FLAG(win_3, false);
		CMND_SET_TEMP_BIT_FLAG(lost, false);

	}

	//CMND_SET_GLOBAL_BIT_FLAG(1760, true);

	//end event
	StartBrightFade(SCREEN_AB, -1.0, EV_FADE_SLOW);
	CMND_SET_ENABLE(firstPlayer, true);
	CMND_CHR_WARP_SET(arion, true);
	SetDrawAndPause(true);
	PlayerToTenmaEnd(arion);
	SetExitRpgCamera();
	CamCtrlExit();

}