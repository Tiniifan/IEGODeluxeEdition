SPrint("Event Raimon vs Dark Emperors - Dark Phoenix -- ev62000005");

// Raimon II
darren <- "para_cp1761";
mark <- "para_cp1701";

// Dark Emperors
steve <- "para_cp2042";
max <- "para_cp2044";
nathan <- "para_cp2046";
kevin <- "para_cp2047";

// Skill levels (number of the level icon wlvNNNN)
EVOLUTION_N4 <- 2003;

skillMap <- "mv24b01c";
isEvUpperDisp <- 1;

PlayBGM <- function ( _bgm )
{
	local hOldSnd = CMND_SND_GET_BGM_SNDID();
	CMND_SND_CLOSE(hOldSnd, 30);

	while (CMND_SND_IS_PLAYING(hOldSnd))
	{
		suspend();
	}

	local hNewSnd = CMND_SND_OPEN_BGM(_bgm);

	while (CMND_SND_IS_LOADING(hNewSnd))
	{
		suspend();
	}

	CMND_SND_PLAY(hNewSnd);
};

StopBGM <- function ()
{
	local hSnd = CMND_SND_GET_BGM_SNDID();
	CMND_SND_CLOSE(hSnd, 30);

	while (CMND_SND_IS_PLAYING(hSnd))
	{
		suspend();
	}
};

RunMatchSkill <- function ( _skillID, _evolution, _success, _atk, _def )
{
	collectgarbage();
	local off_bit = CMND_GET_DRAW_OFF_BIT();
	CMND_SET_DRAW_OFF_BIT(off_bit | OFF_RPG);
	CMND_INIT_SKILL_SCRIPT();

	for (local i = 0; i < _atk.len(); i++)
		SetChrPrmDetailForSkillScriptAtMatch("ATK", i + 1, _atk[i], 2);

	for (local i = 0; i < _def.len(); i++)
		SetChrPrmDetailForSkillScriptAtMatch("DEF", i + 1, _def[i], 2);

	RunSkillScript(_skillID, skillMap, _evolution, 0, _success, false);
	CMND_SET_DRAW_OFF_BIT(off_bit);
};

CreateStandModel <- function ( _name, _paramID, _team, _stdPos, _motion )
{
	local hdl = CreateEvHiMdlForMatch(_name, isEvUpperDisp, _paramID, _team);
	WaitLoading(hdl);
	SetHiMdlPosAndMotID(hdl, _stdPos, _motion, _paramID.slice(5));
	return hdl;
};

BeginStand <- function ( _hdlList )
{
	StandEventCharaFadeWait(_hdlList, 1.0);
	StartBrightFade(SCREEN_A, 0.0, EV_FADE_SLOW);
	StartStandEvent();
	CMND_MESWIN_LOCK();
};

EndStand <- function ( _hdlList )
{
	CMND_MESWIN_UNLOCK();
	StartBrightFade(SCREEN_A, -1.0, EV_FADE_SLOW);
	StandEventCharaFadeWait(_hdlList, 0.0);
	EndStandEvent();

	foreach (hdl in _hdlList)
		CMND_DELETE_CHARA(hdl);

	collectgarbage();
};

Event <- function ()
{
	local scEvHdl = [
		0,
		0,
		0
	];
	StartBrightFade(SCREEN_A, -1.0, EV_FADE_QUICK);
	StartScEvent(isEvUpperDisp, scEvHdl);
	CamSettingBattlePosRef(0);
	CMND_RESET_TALK_CHARA();

	// Nathan cannot believe it, Godric Wyles calls him to order
	local nathanStandEvent = CreateStandModel("nathanStandEvent", nathan, 1, EV_CHARA_POS_CENTER, [74, 5, 5]);
	BeginStand([nathanStandEvent]);
	CreateSpeech("ev100"); // Nathan Talk
	PlayBGM("M_100");
	CreateSpeech("ev200"); // Godric Wyles Talk

	local auraAliusEffect = CMND_CREATE_CHARA(3, "auraAliusEffect", "data/effect/ega0055.xc", "Talk");
	WaitLoading(auraAliusEffect);
	SetCharaPosAndMotName(auraAliusEffect, [
		0,
		-10.5,
		-16.0,
		0
	], "loop");
	CMND_SET_CHARA_SCALE(auraAliusEffect, 0.50);
	StandEventCharaFadeWait(auraAliusEffect, 0.50);
	CreateSpeech("ev300"); // Nathan Talk
	StandEventCharaFadeWait(auraAliusEffect, 0.0);
	CMND_DELETE_CHARA(auraAliusEffect);
	EndStand([nathanStandEvent]);

	// Nathan tackles Mark
	PlayBGM("M_136");
	RunMatchSkill("vca0004", 0, false, [mark], [nathan]);

	nathanStandEvent = CreateStandModel("nathanStandEvent", nathan, 1, EV_CHARA_POS_RIGHT, [71, 3, 3]);
	local markStandEvent = CreateStandModel("markStandEvent", mark, 0, EV_CHARA_POS_LEFT, [76, 8, 8]);
	BeginStand([nathanStandEvent, markStandEvent]);
	CreateSpeech("ev400", 0, true); // Nathan Talk
	StandEventCharaFadeWait([nathanStandEvent, markStandEvent], 0.0);
	CMND_DELETE_CHARA(markStandEvent);

	local kevinStandEvent = CreateStandModel("kevinStandEvent", kevin, 1, EV_CHARA_POS_DUO_RIGHT, [74, 3, 3]);
	local maxStandEvent = CreateStandModel("maxStandEvent", max, 1, EV_CHARA_POS_DUO_RIGHT2, [74, 3, 3]);
	SetHiMdlPosAndMotID(nathanStandEvent, EV_CHARA_POS_LEFT, [71, 3, 3], "cp2046");
	StandEventCharaFadeWait([nathanStandEvent, kevinStandEvent, maxStandEvent], 1.0);
	CreateSpeech("ev500"); // Nathan Talk
	CreateSpeech("ev600", 0, true); // Kevin Talk
	CreateSpeech("ev700", 0, true); // Max Talk
	EndStand([nathanStandEvent, kevinStandEvent, maxStandEvent]);

	// Dark Phoenix against Mugen The Hand N4
	RunMatchSkill("whs0138", 0, true, [nathan, max, kevin], []);
	RunMatchSkill("whk0028", EVOLUTION_N4, false, [], [darren]);
	RunMatchSkill("vsl0009", 0, true, [], []);

	// Narrator
	PlayBGM("M_111");
	local blackBg = CMND_LOAD_IMAGE("blackBg", "data/img/bbg01.xi");
	WaitLoading(blackBg);
	CMND_SET_ENABLE(blackBg, true);
	StartBrightFade(SCREEN_A, 0.0, 30.0);
	CreateMonologue("ev800", SCREEN_A); // Narrator Talk
	StartBrightFade(SCREEN_A, -1.0, EV_FADE_SLOW);
	CMND_SET_ENABLE(blackBg, false);
	CMND_DELETE_IMAGE(blackBg);

	// Revolution V, Mark sends it back with Megaton Head
	PlayBGM("M_113");
	RunMatchSkill("whs0136", 0, true, [steve, max], []);
	RunMatchSkill("whs0146", 0, true, [mark], []);

	nathanStandEvent = CreateStandModel("nathanStandEvent", nathan, 1, EV_CHARA_POS_CENTER, [71, 3, 3]);
	BeginStand([nathanStandEvent]);
	CreateSpeech("ev900"); // Nathan Talk
	EndStand([nathanStandEvent]);

	// Dark Phoenix
	RunMatchSkill("whs0138", 0, true, [nathan, max, kevin], []);

	// Darren calls Mark for help
	PlayBGM("M_120");
	local darrenStandEvent = CreateEvHiMdlForNumber("darrenStandEvent", 1761, 219, true, true);
	WaitLoading(darrenStandEvent);
	SetHiMdlPosAndMotID(darrenStandEvent, EV_CHARA_POS_CENTER, [78, 3, 3], "cp1761");
	markStandEvent = CreateStandModel("markStandEvent", mark, 0, EV_CHARA_POS_DUO_RIGHT2, [71, 3, 3]);
	BeginStand([darrenStandEvent]);
	CreateSpeech("ev1000"); // Darren Talk
	StandEventCharaFadeWait(markStandEvent, 1.0);
	CreateSpeech("ev1050"); // Darren Talk
	EndStand([darrenStandEvent, markStandEvent]);

	// Mugen The Hand N4: the ball does not go in
	RunMatchSkill("whk0028", EVOLUTION_N4, false, [], [darren]);

	StartBrightFade(SCREEN_A, -1.0, EV_FADE_SLOW);
	StopBGM();
	CamCtrlExit();
	EndScEvent(isEvUpperDisp, scEvHdl);
};
