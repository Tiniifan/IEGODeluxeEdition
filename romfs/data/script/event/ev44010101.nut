AddPartyNum_Message_Black <- function ( _add_num, _aParamID, _ptLock, _avatarEnable, _avatarLock, _aLv, _important = false )
{
	local off_bit = CMND_GET_DRAW_OFF_BIT();
	CMND_SET_DRAW_OFF_BIT(off_bit | OFF_RPG);
	local hImg1 = CMND_LOAD_IMAGE("\x0089\x00f1\x0091z\x0097p1", "data/img/bbg01.xi");
	WaitLoading(hImg1);
	CMND_SET_ENABLE(hImg1, true);
	StartBrightFade(SCREEN_A, 0.0, EV_FADE_SLOW);

	if (_important)
	{
		AddPartyNum_Important_Message(_add_num, _aParamID, _ptLock, _avatarEnable, _avatarLock, _aLv);
	}
	else
	{
		AddPartyNum_Message(_add_num, _aParamID, _ptLock, _avatarEnable, _avatarLock, _aLv);
	}

	StartBrightFade(SCREEN_A, -1.0, EV_FADE_SLOW);
	CMND_SET_ENABLE(hImg1, false);
	CMND_DELETE_IMAGE(hImg1);
	CMND_SET_DRAW_OFF_BIT(off_bit);
};
AddParty_Message_Black <- function ( _paramID, _ptLock, _avatarEnable, _avatarLock, _lv = -1, _important = false )
{
	RemovePartyNum_Message_Black(1, [
		_paramID
	], [
		_ptLock
	], [
		_avatarEnable
	], [
		_avatarLock
	], [
		_lv
	], _important);
};
RemovePartyNum_Message_Black <- function ( _rmv_num, _aParamID, _aStReset, _not_pt_lock = false )
{
	local off_bit = CMND_GET_DRAW_OFF_BIT();
	CMND_SET_DRAW_OFF_BIT(off_bit | OFF_RPG);
	local hImg1 = CMND_LOAD_IMAGE("\x0089\x00f1\x0091z\x0097p1", "data/img/bbg01.xi");
	WaitLoading(hImg1);
	CMND_SET_ENABLE(hImg1, true);
	StartBrightFade(SCREEN_A, 0.0, EV_FADE_SLOW);
	RemovePartyNum_Message(_rmv_num, _aParamID, _aStReset, _not_pt_lock);
	StartBrightFade(SCREEN_A, -1.0, EV_FADE_SLOW);
	CMND_SET_ENABLE(hImg1, false);
	CMND_DELETE_IMAGE(hImg1);
	CMND_SET_DRAW_OFF_BIT(off_bit);
};
RemoveParty_Message_Black <- function ( _chrID, _flag_reset, _not_pt_lock = false )
{
	RemovePartyNum_Message_Black(1, [
		_chrID
	], [
		_flag_reset
	], _not_pt_lock);
};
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
	local hEvSnd;
	hTenmaH = CreateEvHiMdlForMatch("\x0082\x00c4\x0082\x00f1\x0082\x00dcH", isEvUpperDisp, "para_cp0008");
	hTurugiH = CreateEvHiMdlForNumber("\x0082\x00c2\x0082\x00e9\x0082\x00acH", 10, 903);
	hKurokiH = CreateEvHiMdlForCharaNo_NPCOnly("\x0082\x00ad\x0082\x00eb\x0082\x00abH", 24);
	SetHiMdlPosAndMotID(hTenmaH, EV_CHARA_POS_LEFT, [
		73,
		1,
		1
	], "cp0008");
	SetHiMdlPosAndMotID(hTurugiH, EV_CHARA_POS_RIGHT, [
		91,
		1,
		1
	], "cp0010");
	SetHiMdlPosAndMotID(hKurokiH, EV_CHARA_POS_LEFT, [
		21,
		1,
		1
	], "cn0024");
	StandEventCharaFadeWait([
		hTurugiH,
		hKurokiH
	], 1.0, 0.0);
	StartBrightFade(SCREEN_A, 0.0, 30.0);
	StartStandEvent();
	CMND_MESWIN_LOCK();
	CreateSpeech("ev3100");
	CreateSpeech("ev3200");
	CreateSpeech("ev3300", 0, true);
	StandEventCharaFadeWait(hKurokiH, 0.0);
	CMND_DELETE_CHARA(hKurokiH);
	WaitFrame(60);
	StandEventCharaFadeWait(hTenmaH, 1.0);
	CreateSpeech("ev3400", 0, true);
	CreateSpeech("ev3500", 0, true);
	StartBrightFade(SCREEN_A, -1.0, 15);
	CMND_MESWIN_UNLOCK();
	CMND_DELETE_CHARA(hTenmaH);
	CMND_DELETE_CHARA(hTurugiH);
	EndStandEvent();
	local off_bit = CMND_GET_DRAW_OFF_BIT();
	CMND_SET_DRAW_OFF_BIT(off_bit | OFF_RPG);
	CMND_INIT_SKILL_SCRIPT();
	SetChrPrmDetailForSkillScript("DEF", 1, 10, 903, true, false, 903, 903, 0);
	SetChrPrmDetailForSkillScriptAtMatch("ATK", 1, "para_cp0008");
	RunSkillScript("vca0004", "mv01i21", 0, 0, false, false);
	CMND_SET_DRAW_OFF_BIT(off_bit);
	local hMapSnd = CMND_SND_GET_BGM_SNDID();
	CMND_SND_STOP(hMapSnd, 60);
	local off_bit = CMND_GET_DRAW_OFF_BIT();
	CMND_SET_DRAW_OFF_BIT(off_bit | OFF_RPG);

	while (CMND_SND_IS_PLAYING(hMapSnd))
	{
		suspend();
	}

	StartBlackFadeOut(SCREEN_AB, 0.0);
	StartBrightFade(SCREEN_AB, 0.0, EV_FADE_NORMAL);
	PlayMovie("scene10-a", "a4m10a", false, false, false);
	StartBrightFade(SCREEN_AB, -1.0, EV_FADE_NORMAL);
	StartBlackFadeIn(SCREEN_AB, 0.0);
	CMND_SET_DRAW_OFF_BIT(off_bit);
	local off_bit = CMND_GET_DRAW_OFF_BIT();
	CMND_SET_DRAW_OFF_BIT(off_bit | OFF_RPG);
	CMND_INIT_SKILL_SCRIPT();
	SetChrPrmDetailForSkillScriptAtMatch("ATK", 1, "para_cp0011");
	SetChrPrmDetailForSkillScriptAtMatch("DEF", 1, "para_cp0008");
	RunSkillScript("vke0005", "mv01i21", 0, 0, true, false);
	CMND_SET_DRAW_OFF_BIT(off_bit);
	hTenmaH = CreateEvHiMdlForMatch("\x0082\x00c4\x0082\x00f1\x0082\x00dcH", isEvUpperDisp, "para_cp0008");
	hTurugiH = CreateEvHiMdlForNumber("\x0082\x00c2\x0082\x00e9\x0082\x00acH", 10, 903);
	SetHiMdlPosAndMotID(hTurugiH, EV_CHARA_POS_RIGHT, [
		93,
		1,
		1
	], "cp0010");
	SetHiMdlPosAndMotID(hTenmaH, EV_CHARA_POS_LEFT, [
		76,
		8,
		8
	], "cp0008");
	hEvSnd = CMND_SND_OPEN_BGM("M_25");

	while (CMND_SND_IS_LOADING(hEvSnd))
	{
		suspend();
	}

	CMND_SND_PLAY(hEvSnd);
	StandEventCharaFadeWait([
		hTenmaH
	], 1.0, 0.0);
	StartBrightFade(SCREEN_A, 0.0, EV_FADE_SLOW);
	StartStandEvent();
	CMND_MESWIN_LOCK();
	CreateSpeech("ev3600");
	StandEventCharaFadeWait([
		hTurugiH
	], 1.0, 0.0);
	CreateSpeech("ev3700", 0, true);
	StartBrightFade(SCREEN_A, -1.0, 15);
	CMND_MESWIN_UNLOCK();
	CMND_DELETE_CHARA(hTenmaH);
	CMND_DELETE_CHARA(hTurugiH);
	hAoiH = CreateEvHiMdlForNumber("\x0082\x00a0\x0082\x00a8\x0082\x00a2H", 36, 904);
	hKirinoH = CreateEvHiMdlForMatch("\x0082\x00ab\x0082\x00e8\x0082\x00ccH", isEvUpperDisp, "para_cp0003");
	SetHiMdlPosAndMotID(hAoiH, EV_CHARA_POS_RIGHT, [
		23,
		4,
		4
	], "cp0036");
	SetHiMdlPosAndMotID(hKirinoH, EV_CHARA_POS_LEFT, [
		21,
		4,
		3
	], "cp0003");
	StandEventCharaFadeWait([
		hAoiH,
		hKirinoH
	], 1.0, 0.0);
	CamSettingBattlePosRef(0);
	StartBrightFade(SCREEN_A, 0.0, EV_FADE_SLOW);
	CMND_MESWIN_LOCK();
	CreateSpeech("ev3800", 0, true);
	CreateSpeech("ev3900");
	CMND_MESWIN_UNLOCK();
	StartBrightFade(SCREEN_A, -1.0, EV_FADE_SLOW);
	CMND_DELETE_CHARA(hAoiH);
	CMND_DELETE_CHARA(hKirinoH);
	hHarunaH = CreateEvHiMdlForCharaNo_NPCOnly("\x0082\x00cd\x0082\x00e9\x0082\x00c8H", 4);
	hKudouH = CreateEvHiMdlForCharaNo_NPCOnly("\x0082\x00ad\x0082\x00c7\x0082\x00a4H", 12);
	SetHiMdlPosAndMotID(hHarunaH, EV_CHARA_POS_LEFT, [
		13,
		4,
		4
	], "cn0004");
	SetHiMdlPosAndMotID(hKudouH, EV_CHARA_POS_RIGHT, [
		61,
		1,
		1
	], "cn0012");
	StandEventCharaFadeWait([
		hKudouH,
		hHarunaH
	], 1.0, 0.0);
	CamSettingBattlePosRef(3);
	StartBrightFade(SCREEN_A, 0.0, EV_FADE_SLOW);
	CMND_MESWIN_LOCK();
	CreateSpeech("ev3910");
	CreateSpeech("ev3920", 0, true);
	CreateSpeech("ev3930");
	hEvSnd = CMND_SND_GET_BGM_SNDID();
	CMND_SND_STOP(hEvSnd, 30);
	StartBrightFade(SCREEN_A, -1.0, EV_FADE_SLOW);
	CMND_MESWIN_UNLOCK();
	EndStandEvent();
	CMND_DELETE_CHARA(hHarunaH);
	CMND_DELETE_CHARA(hKudouH);
	local off_bit = CMND_GET_DRAW_OFF_BIT();
	CMND_SET_DRAW_OFF_BIT(off_bit | OFF_RPG);

	while (CMND_SND_IS_PLAYING(hEvSnd))
	{
		suspend();
	}

	StartBlackFadeOut(SCREEN_AB, 0.0);
	StartBrightFade(SCREEN_AB, 0.0, EV_FADE_NORMAL);
	PlayMovie("scene10-b", "a4m10b", false, false, false);
	StartBrightFade(SCREEN_AB, -1.0, EV_FADE_NORMAL);
	StartBlackFadeIn(SCREEN_AB, 0.0);
	CMND_SET_DRAW_OFF_BIT(off_bit);
	StartStandEvent();
	hTenmaH = CreateEvHiMdlForMatch("\x0082\x00c4\x0082\x00f1\x0082\x00dcH", isEvUpperDisp, "para_cp0008");
	hTurugiH = CreateEvHiMdlForNumber("\x0082\x00c2\x0082\x00e9\x0082\x00acH", 10, 903);
	hSindoH = CreateEvHiMdlForMatch("\x0082\x00b5\x0082\x00f1\x0082\x00c7\x0082\x00a4H", isEvUpperDisp, "para_cp0009");
	SetHiMdlPosAndMotID(hTenmaH, EV_CHARA_POS_LEFT, [
		71,
		3,
		3
	], "cp0008");
	SetHiMdlPosAndMotID(hTurugiH, EV_CHARA_POS_RIGHT, [
		92,
		3,
		3
	], "cp0010");
	SetHiMdlPosAndMotID(hSindoH, EV_CHARA_POS_RIGHT, [
		11,
		5,
		5
	], "cp0009");
	StandEventCharaFadeWait([
		hSindoH,
		hTenmaH
	], 1.0, 0.0);
	CamSettingBattlePosRef(0);
	CMND_SND_PLAY(hEvSnd, 1.0, 30);
	StartBrightFade(SCREEN_A, 0.0, 15.0);
	CMND_MESWIN_LOCK();
	CreateSpeech("ev4000", 0, true);
	StandEventCharaFadeWait(hSindoH, 0.0);
	StandEventCharaFadeWait(hTurugiH, 1.0);
	CreateSpeech("ev4100", 0, true);
	StartBrightFade(SCREEN_A, -1.0, EV_FADE_SLOW);
	CMND_MESWIN_UNLOCK();
	EndStandEvent();
	CMND_DELETE_CHARA(hSindoH);
	CMND_DELETE_CHARA(hTenmaH);
	CMND_DELETE_CHARA(hTurugiH);
	local off_bit = CMND_GET_DRAW_OFF_BIT();
	CMND_SET_DRAW_OFF_BIT(off_bit | OFF_RPG);
	CMND_INIT_SKILL_SCRIPT();
	SetChrPrmDetailForSkillScript("ATK", 1, 10, 903, true, false, 903, 903, 10);
	SetAvatarDetailForSkillScript("ATK", 2);
	RunSkillScript("wks0002", "mv01i21", 0, 0, true, false);
	CMND_INIT_SKILL_SCRIPT();
	SetChrPrmDetailForSkillScriptAtMatch("ATK", 1, "para_cp0011");
	SetChrPrmDetailForSkillScriptAtMatch("DEF", 1, "para_cp0008");
	RunSkillScript("vke0005", "mv01i21", 0, 0, true, false);
	CMND_SET_DRAW_OFF_BIT(off_bit);
	hTenmaH = CreateEvHiMdlForMatch("\x0082\x00c4\x0082\x00f1\x0082\x00dcH", isEvUpperDisp, "para_cp0008");
	hSindoH = CreateEvHiMdlForMatch("\x0082\x00b5\x0082\x00f1\x0082\x00c7\x0082\x00a4H", isEvUpperDisp, "para_cp0009");
	SetHiMdlPosAndMotID(hTenmaH, EV_CHARA_POS_LEFT, [
		76,
		8,
		8
	], "cp0008");
	SetHiMdlPosAndMotID(hSindoH, EV_CHARA_POS_RIGHT, [
		74,
		3,
		5
	], "cp0009");
	StandEventCharaFadeWait([
		hSindoH,
		hTenmaH
	], 1.0, 0.0);
	StartBrightFade(SCREEN_A, 0.0, EV_FADE_SLOW);
	StartStandEvent();
	CMND_MESWIN_LOCK();
	CreateSpeech("ev4200");
	CreateSpeech("ev4300", 0, true);
	CreateSpeech("ev4400");
	StartBrightFade(SCREEN_A, -1.0, 15);
	CMND_MESWIN_UNLOCK();
	EndStandEvent();
	CMND_DELETE_CHARA(hTenmaH);
	CMND_DELETE_CHARA(hTurugiH);
	hEvSnd = CMND_SND_GET_BGM_SNDID();
	CMND_SND_CLOSE(hEvSnd, 60);
	CMND_SET_GLOBAL_BIT_FLAG(1402, 0);
	local off_bit = CMND_GET_DRAW_OFF_BIT();
	CMND_SET_DRAW_OFF_BIT(off_bit | OFF_RPG);

	while (CMND_SND_IS_PLAYING(hEvSnd))
	{
		suspend();
	}

	StartBlackFadeOut(SCREEN_AB, 0.0);
	StartBrightFade(SCREEN_AB, 0.0, EV_FADE_NORMAL);
	PlayMovie("scene11", "a4m11a", false, false, false);
	StartBrightFade(SCREEN_AB, -1.0, EV_FADE_NORMAL);
	StartBlackFadeIn(SCREEN_AB, 0.0);
	CMND_SET_DRAW_OFF_BIT(off_bit);
	StartBrightFade(SCREEN_A, 0.0, 30.0);
	//ShowTutorial2("tt0000", 1);
	//ShowTutorial2("tt2102", 2);
	StartBrightFade(SCREEN_A, -1.0, 30);
	CamCtrlExit();
	EndScEvent(isEvUpperDisp, scEvHdl);
};

