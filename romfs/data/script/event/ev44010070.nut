Event <- function ()
{
	local isEvUpperDisp = 1;
	local scEvHdl = [
		0,
		0,
		0
	];
	StartScEvent(isEvUpperDisp, scEvHdl);
	CamSettingBattlePosRef(0);
	CMND_RESET_TALK_CHARA();
	local hTenmaH;
	local hTurugiH;
	local hSindoH;
	local hKudouH;
	local hHarunaH;
	local hKosakaH;
	local hKirinoH;
	local hMidoriH;
	local hAoiH;
	local hSangokuH;
	local hKurokiH;
	local off_bit = CMND_GET_DRAW_OFF_BIT();
	CMND_SET_DRAW_OFF_BIT(off_bit | OFF_RPG);
	CMND_INIT_SKILL_SCRIPT();
	SetChrPrmDetailForSkillScriptAtMatch("ATK", 1, "para_cp0008");
	SetChrPrmDetailForSkillScript("DEF", 1, 10, 903, true, false, 903, 903, 10);
	RunSkillScript("vca0004", "mv01i21", 0, 0, false, false);
	CMND_SET_DRAW_OFF_BIT(off_bit);
	hTenmaH = CreateEvHiMdlForMatch("\x0082\x00c4\x0082\x00f1\x0082\x00dcH", isEvUpperDisp, "para_cp0008");
	hTurugiH = CreateEvHiMdlForNumber("\x0082\x00c2\x0082\x00e9\x0082\x00acH", 10, 903);
	SetHiMdlPosAndMotID(hTurugiH, EV_CHARA_POS_RIGHT, [
		92,
		1,
		1
	], "cp0010");
	SetHiMdlPosAndMotID(hTenmaH, EV_CHARA_POS_LEFT, [
		73,
		4,
		3
	], "cp0008");
	StandEventCharaFadeWait(hTenmaH, 1.0);
	StartBrightFade(SCREEN_A, 0.0, EV_FADE_SLOW);
	StartStandEvent();
	CMND_MESWIN_LOCK();
	CreateSpeech("ev100");
	CMND_MESWIN_UNLOCK();
	StandEventCharaFadeWait(hTurugiH, 1.0);
	SetHiMdlPosAndMotID(hTenmaH, EV_CHARA_POS_LEFT, [
		76,
		4,
		4
	], "cp0008");
	WaitFrame(60);
	CMND_MESWIN_LOCK();
	CreateSpeech("ev200", 0, true);
	StartBrightFade(SCREEN_A, -1.0, EV_FADE_SLOW);
	CMND_MESWIN_UNLOCK();
	EndStandEvent();
	CMND_DELETE_CHARA(hTenmaH);
	CMND_DELETE_CHARA(hTurugiH);
	local off_bit = CMND_GET_DRAW_OFF_BIT();
	CMND_SET_DRAW_OFF_BIT(off_bit | OFF_RPG);
	CMND_INIT_SKILL_SCRIPT();
	SetChrPrmDetailForSkillScript("ATK", 1, 10, 903, true, false, 903, 903, 10);
	RunSkillScript("vsj0001", "mv01i21", 0, 0, true, false);
	CMND_INIT_SKILL_SCRIPT();
	SetChrPrmDetailForSkillScriptAtMatch("DEF", 1, "para_cp0001");
	RunSkillScript("vsk0001", "mv01i21", 0, 0, false, false);
	CMND_INIT_SKILL_SCRIPT();
	RunSkillScript("vsl0006", "mv01i21", 0, 0, true, false);
	CMND_SET_DRAW_OFF_BIT(off_bit);
	hTenmaH = CreateEvHiMdlForMatch("\x0082\x00c4\x0082\x00f1\x0082\x00dcH", isEvUpperDisp, "para_cp0008");
	hSindoH = CreateEvHiMdlForMatch("\x0082\x00b5\x0082\x00f1\x0082\x00c7\x0082\x00a4H", isEvUpperDisp, "para_cp0009");
	SetHiMdlPosAndMotID(hTenmaH, EV_CHARA_POS_LEFT, [
		71,
		4,
		4
	], "cp0008");
	SetHiMdlPosAndMotID(hSindoH, EV_CHARA_POS_RIGHT, [
		11,
		1,
		1
	], "cp0009");
	local hMapSnd = CMND_SND_GET_BGM_SNDID();
	CMND_SND_CLOSE(hMapSnd, 90);
	StandEventCharaFadeWait([
		hSindoH,
		hTenmaH
	], 1.0);

	while (CMND_SND_IS_PLAYING(hMapSnd))
	{
		suspend();
	}

	local hEvSe = CMND_SND_OPEN_EVENT("btl_011");

	while (CMND_SND_IS_LOADING(hEvSe))
	{
		suspend();
	}

	CMND_SND_PLAY(hEvSe);

	while (CMND_SND_IS_PLAYING(hEvSe))
	{
		suspend();
	}

	WaitFrame(60);
	local hEvSnd = CMND_SND_OPEN_BGM("M_28");

	while (CMND_SND_IS_LOADING(hEvSnd))
	{
		suspend();
	}

	CMND_SND_PLAY(hEvSnd);
	StartBrightFade(SCREEN_A, 0.0, EV_FADE_SLOW);
	StartStandEvent();
	CMND_MESWIN_LOCK();
	CreateSpeech("ev300");
	CreateSpeech("ev400", 0, true);
	CreateSpeech("ev500", 0, true);
	CreateSpeech("ev600");
	CreateSpeech("ev700", 0, true);
	CreateSpeech("ev800", 0, true);
	CreateSpeech("ev900", 0, true);
	CreateSpeech("ev1000", 0, true);
	CreateSpeech("ev1100");
	CreateSpeech("ev1200", 0, true);
	CreateSpeech("ev1300", 0, true);
	StartBrightFade(SCREEN_A, -1.0, EV_FADE_SLOW);
	CMND_MESWIN_UNLOCK();
	CMND_DELETE_CHARA(hTenmaH);
	CMND_DELETE_CHARA(hSindoH);
	hHarunaH = CreateEvHiMdlForCharaNo_NPCOnly("\x0082\x00cd\x0082\x00e9\x0082\x00c8H", 4);
	hKudouH = CreateEvHiMdlForCharaNo_NPCOnly("\x0082\x00ad\x0082\x00c7\x0082\x00a4H", 12);
	SetHiMdlPosAndMotID(hHarunaH, EV_CHARA_POS_LEFT, [
		41,
		4,
		4
	], "cn0004");
	SetHiMdlPosAndMotID(hKudouH, EV_CHARA_POS_RIGHT, [
		11,
		1,
		1
	], "cn0012");
	StandEventCharaFadeWait([
		hHarunaH,
		hKudouH
	], 1.0);
	CamSettingBattlePosRef(3);
	StartBrightFade(SCREEN_A, 0.0, EV_FADE_SLOW);
	CMND_MESWIN_LOCK();
	CreateSpeech("ev1400", 0, true);
	CreateSpeech("ev1500");
	CreateSpeech("ev1600");
	CreateSpeech("ev1700", 0, true);
	StartBrightFade(SCREEN_A, -1.0, 30.0);
	CMND_MESWIN_UNLOCK();
	hEvSnd = CMND_SND_GET_BGM_SNDID();
	CMND_SND_CLOSE(hEvSnd, 30);
	EndStandEvent();
	CMND_DELETE_CHARA(hHarunaH);
	CMND_DELETE_CHARA(hKudouH);
	CamCtrlExit();
	//CMND_BTL_NO_FADEIN();
	EndScEvent(isEvUpperDisp, scEvHdl);
};

