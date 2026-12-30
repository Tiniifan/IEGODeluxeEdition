SPrint("Event Raimon vs Dark Emperors - 25:00 -- ev62000002");

// Raimon II
darren <- "para_cp1761";
hurley <- "para_cp1762";
scotty <- "para_cp1760";
shawn <- "para_cp1759";

// Dark Emperors
shadow <- "para_cp2045";
nathan <- "para_cp2046";
kevin <- "para_cp2047";

// Skill levels (number of the level icon wlvNNNN)
EVOLUTION_V2 <- 1001;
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

RunMatchSkill <- function ( _skillID, _evolution, _success, _atk, _def, _cut = -1 )
{
	collectgarbage();
	local off_bit = CMND_GET_DRAW_OFF_BIT();
	CMND_SET_DRAW_OFF_BIT(off_bit | OFF_RPG);
	CMND_INIT_SKILL_SCRIPT();

	for (local i = 0; i < _atk.len(); i++)
		SetChrPrmDetailForSkillScriptAtMatch("ATK", i + 1, _atk[i], 2);

	for (local i = 0; i < _def.len(); i++)
		SetChrPrmDetailForSkillScriptAtMatch("DEF", i + 1, _def[i], 2);

	if (_cut < 0)
		RunSkillScript(_skillID, skillMap, _evolution, 0, _success, false);
	else
		RunSkillScript(_skillID, skillMap, _evolution, 0, _success, false, true, false, _cut);

	CMND_SET_DRAW_OFF_BIT(off_bit);
};

CreateStandModel <- function ( _name, _paramID, _team, _stdPos, _motion )
{
	local hdl = CreateEvHiMdlForMatch(_name, isEvUpperDisp, _paramID, _team);
	WaitLoading(hdl);
	SetHiMdlPosAndMotID(hdl, _stdPos, _motion, _paramID.slice(5));
	return hdl;
};

RemoveStandModel <- function ( _hdl )
{
	StandEventCharaFadeWait(_hdl, 0.0);
	CMND_DELETE_CHARA(_hdl);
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
	PlayBGM("M_136");

	// Nathan calls Shadow
	local nathanStandEvent = CreateStandModel("nathanStandEvent", nathan, 1, EV_CHARA_POS_CENTER, [73, 3, 3]);
	BeginStand([nathanStandEvent]);
	CreateSpeech("ev100"); // Nathan Talk
	EndStand([nathanStandEvent]);

	// Nathan passes to Shadow
	RunMatchSkill("vke0008", 0, true, [nathan], []);
	RunMatchSkill("vke0009", 0, true, [shadow], []);

	// Dark Tornado
	RunMatchSkill("whs0099", 0, true, [shadow], []);

	// Shadow, then Hurley and Scotty
	local shadowStandEvent = CreateStandModel("shadowStandEvent", shadow, 1, EV_CHARA_POS_RIGHT, [71, 3, 3]);
	BeginStand([shadowStandEvent]);
	CreateSpeech("ev200", 0, true); // Shadow Talk
	RemoveStandModel(shadowStandEvent);

	local hurleyStandEvent = CreateStandModel("hurleyStandEvent", hurley, 0, EV_CHARA_POS_DUO_LEFT, [74, 3, 3]);
	local scottyStandEvent = CreateStandModel("scottyStandEvent", scotty, 0, EV_CHARA_POS_DUO_LEFT2, [74, 3, 3]);
	StandEventCharaFadeWait([hurleyStandEvent, scottyStandEvent], 1.0);
	CreateSpeech("ev300"); // Hurley Talk
	CreateSpeech("ev400"); // Scotty Talk
	EndStand([hurleyStandEvent, scottyStandEvent]);

	// Hurley then Scotty are hit, Darren cannot stop the ball
	RunMatchSkill("vke0005", 0, true, [], [hurley]);
	RunMatchSkill("vke0005", 0, true, [], [scotty]);
	RunMatchSkill("vsl0002", 0, true, [], [darren]);
	RunMatchSkill("vsl0009", 0, true, [], []);

	// Shawn runs after Kevin
	local shawnStandEvent = CreateStandModel("shawnStandEvent", shawn, 0, EV_CHARA_POS_CENTER, [73, 3, 3]);
	BeginStand([shawnStandEvent]);
	CreateSpeech("ev500"); // Shawn Talk
	RemoveStandModel(shawnStandEvent);

	local kevinStandEvent = CreateStandModel("kevinStandEvent", kevin, 1, EV_CHARA_POS_CENTER, [71, 2, 3]);
	StandEventCharaFadeWait(kevinStandEvent, 1.0);
	CreateSpeech("ev600"); // Kevin Talk
	EndStand([kevinStandEvent]);

	// Wyvern Crash V2
	RunMatchSkill("whs0134", EVOLUTION_V2, true, [kevin], []);

	// Kevin on the right, Shawn on the left
	kevinStandEvent = CreateStandModel("kevinStandEvent", kevin, 1, EV_CHARA_POS_RIGHT, [61, 3, 3]);
	shawnStandEvent = CreateStandModel("shawnStandEvent", shawn, 0, EV_CHARA_POS_LEFT, [11, 4, 4]);
	BeginStand([kevinStandEvent, shawnStandEvent]);
	CreateSpeech("ev700", 0, true); // Kevin Talk
	CreateSpeech("ev800"); // Shawn Talk
	StandEventCharaFadeWait([kevinStandEvent, shawnStandEvent], 0.0);
	CMND_DELETE_CHARA(shawnStandEvent);

	// Kevin alone with the Alius aura
	PlayBGM("M_100");
	local auraAliusEffect = CMND_CREATE_CHARA(3, "auraAliusEffect", "data/effect/ega0055.xc", "Talk");
	WaitLoading(auraAliusEffect);
	SetHiMdlPosAndMotID(kevinStandEvent, EV_CHARA_POS_CENTER, [71, 3, 3], "cp2047");
	SetCharaPosAndMotName(auraAliusEffect, [
		0,
		-10.5,
		-16.0,
		0
	], "loop");
	CMND_SET_CHARA_SCALE(auraAliusEffect, 0.50);
	StandEventCharaFadeWait(kevinStandEvent, 1.0);
	StandEventCharaFadeWait(auraAliusEffect, 0.50);
	CreateSpeech("ev900"); // Kevin Talk
	StandEventCharaFadeWait([kevinStandEvent, auraAliusEffect], 0.0);
	CMND_DELETE_CHARA(auraAliusEffect);
	CMND_DELETE_CHARA(kevinStandEvent);

	// Shawn is heartbroken
	shawnStandEvent = CreateStandModel("shawnStandEvent", shawn, 0, EV_CHARA_POS_CENTER, [81, 4, 4]);
	StandEventCharaFadeWait(shawnStandEvent, 1.0);
	CreateSpeech("ev1000"); // Shawn Talk
	EndStand([shawnStandEvent]);

	// Kevin shoots, Mugen The Hand N4 is not enough
	PlayBGM("M_136");
	RunMatchSkill("vsj0001", 0, true, [kevin], []);
	RunMatchSkill("whk0028", EVOLUTION_N4, false, [], [darren]);
	RunMatchSkill("vsl0009", 0, true, [], []);

	StartBrightFade(SCREEN_A, -1.0, EV_FADE_SLOW);
	StopBGM();
	CamCtrlExit();
	EndScEvent(isEvUpperDisp, scEvHdl);
};
