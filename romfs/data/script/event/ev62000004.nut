SPrint("Event Raimon vs Dark Emperors - Second half 5:00 -- ev62000004");

// Raimon II
mark <- "para_cp1701";
hurley <- "para_cp1762";
scotty <- "para_cp1760";
tori <- "para_cp1758";
jude <- "para_cp1729";
axel <- "para_cp1710";
shawn <- "para_cp1759";

// Dark Emperors
feldt <- "para_cp2037";
nathan <- "para_cp2046";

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
	PlayBGM("M_113");

	// Mark stands in Nathan's way
	local markStandEvent = CreateStandModel("markStandEvent", mark, 0, EV_CHARA_POS_RIGHT, [74, 3, 3]);
	local nathanStandEvent = CreateStandModel("nathanStandEvent", nathan, 1, EV_CHARA_POS_LEFT, [73, 3, 3]);
	BeginStand([markStandEvent, nathanStandEvent]);
	CreateSpeech("ev100", 0, true); // Mark Talk
	CreateSpeech("ev200"); // Nathan Talk
	CreateSpeech("ev300", 0, true); // Mark Talk
	RemoveStandModel(markStandEvent);
	StandEventCharaFadeWait(nathanStandEvent, 0.0);
	SetHiMdlPosAndMotID(nathanStandEvent, EV_CHARA_POS_CENTER, [71, 3, 3], "cp2046");
	StandEventCharaFadeWait(nathanStandEvent, 1.0);
	CreateSpeech("ev400"); // Nathan Talk
	EndStand([nathanStandEvent]);

	// Nathan shoots straight at Mark
	PlayBGM("M_136");
	RunMatchSkill("vsj0001", 0, true, [nathan], [], 1);
	RunMatchSkill("vke0005", 0, true, [], [mark]);

	// Hurley and Tori run to Mark
	PlayBGM("M_120");
	local hurleyStandEvent = CreateStandModel("hurleyStandEvent", hurley, 0, EV_CHARA_POS_DUO_LEFT, [74, 5, 5]);
	local toriStandEvent = CreateStandModel("toriStandEvent", tori, 0, EV_CHARA_POS_DUO_LEFT2, [74, 4, 4]);
	markStandEvent = CreateStandModel("markStandEvent", mark, 0, EV_CHARA_POS_RIGHT, [76, 8, 8]);
	BeginStand([hurleyStandEvent, toriStandEvent, markStandEvent]);
	CreateSpeech("ev500"); // Hurley Talk
	CreateSpeech("ev600"); // Tori Talk
	CreateSpeech("ev700", 0, true); // Mark Talk
	StandEventCharaFadeWait([hurleyStandEvent, toriStandEvent, markStandEvent], 0.0);
	CMND_DELETE_CHARA(toriStandEvent);
	CMND_DELETE_CHARA(markStandEvent);

	// Raimon reminds Nathan of their friendship
	nathanStandEvent = CreateStandModel("nathanStandEvent", nathan, 1, EV_CHARA_POS_LEFT, [71, 3, 3]);
	SetHiMdlPosAndMotID(hurleyStandEvent, EV_CHARA_POS_RIGHT, [71, 3, 3], "cp1762");
	StandEventCharaFadeWait([nathanStandEvent, hurleyStandEvent], 1.0);
	CreateSpeech("ev800", 0, true); // Hurley Talk
	CreateSpeech("ev900"); // Nathan Talk
	RemoveStandModel(hurleyStandEvent);

	local shawnStandEvent = CreateStandModel("shawnStandEvent", shawn, 0, EV_CHARA_POS_RIGHT, [61, 3, 3]);
	StandEventCharaFadeWait(shawnStandEvent, 1.0);
	CreateSpeech("ev1000", 0, true); // Shawn Talk
	CreateSpeech("ev1100"); // Nathan Talk
	RemoveStandModel(shawnStandEvent);

	local scottyStandEvent = CreateStandModel("scottyStandEvent", scotty, 0, EV_CHARA_POS_RIGHT, [11, 3, 3]);
	StandEventCharaFadeWait(scottyStandEvent, 1.0);
	CreateSpeech("ev1200", 0, true); // Scotty Talk
	RemoveStandModel(scottyStandEvent);

	toriStandEvent = CreateStandModel("toriStandEvent", tori, 0, EV_CHARA_POS_RIGHT, [11, 1, 3]);
	StandEventCharaFadeWait(toriStandEvent, 1.0);
	CreateSpeech("ev1300", 0, true); // Tori Talk
	CreateSpeech("ev1400"); // Nathan Talk
	RemoveStandModel(toriStandEvent);

	shawnStandEvent = CreateStandModel("shawnStandEvent", shawn, 0, EV_CHARA_POS_RIGHT, [11, 4, 3]);
	StandEventCharaFadeWait(shawnStandEvent, 1.0);
	CreateSpeech("ev1500", 0, true); // Shawn Talk
	StandEventCharaFadeWait([shawnStandEvent, nathanStandEvent], 0.0);
	CMND_DELETE_CHARA(shawnStandEvent);

	SetHiMdlPosAndMotID(nathanStandEvent, EV_CHARA_POS_CENTER, [11, 4, 4], "cp2046");
	StandEventCharaFadeWait(nathanStandEvent, 1.0);
	CreateSpeech("ev1600"); // Nathan Talk
	EndStand([nathanStandEvent]);

	// Perfect Tower
	PlayBGM("M_132");
	RunMatchSkill("whd0074", 0, true, [nathan], [tori, scotty, hurley]);

	local judeStandEvent = CreateStandModel("judeStandEvent", jude, 0, EV_CHARA_POS_CENTER, [73, 3, 3]);
	BeginStand([judeStandEvent]);
	CreateSpeech("ev1700"); // Jude Talk
	RemoveStandModel(judeStandEvent);

	hurleyStandEvent = CreateStandModel("hurleyStandEvent", hurley, 0, EV_CHARA_POS_LEFT, [73, 5, 5]);
	toriStandEvent = CreateStandModel("toriStandEvent", tori, 0, EV_CHARA_POS_RIGHT, [71, 2, 2]);
	StandEventCharaFadeWait(hurleyStandEvent, 1.0);
	CreateSpeech("ev1800"); // Hurley Talk
	StandEventCharaFadeWait(toriStandEvent, 1.0);
	CreateSpeech("ev1900", 0, true); // Tori Talk
	EndStand([hurleyStandEvent, toriStandEvent]);

	// Tori passes to Hurley
	RunMatchSkill("vke0008", 0, true, [tori], []);
	RunMatchSkill("vke0009", 0, true, [hurley], []);

	// Tsunami Boost against Double Rocket
	RunMatchSkill("whs0145", 0, true, [hurley], []);
	RunMatchSkill("whk0071", 0, true, [], [feldt]);

	// Shawn gets the ball back
	RunMatchSkill("vke0009", 0, true, [shawn], []);
	shawnStandEvent = CreateStandModel("shawnStandEvent", shawn, 0, EV_CHARA_POS_CENTER, [73, 3, 3]);
	BeginStand([shawnStandEvent]);
	CreateSpeech("ev2000"); // Shawn Talk
	EndStand([shawnStandEvent]);

	// Legendary Wolf
	RunMatchSkill("whs0043", 0, true, [shawn], []);
	RunMatchSkill("vsk0005", 0, false, [], [feldt]);
	RunMatchSkill("vsl0007", 0, true, [], []);

	markStandEvent = CreateStandModel("markStandEvent", mark, 0, EV_CHARA_POS_LEFT, [71, 2, 2]);
	nathanStandEvent = CreateStandModel("nathanStandEvent", nathan, 1, EV_CHARA_POS_RIGHT, [74, 5, 5]);
	BeginStand([markStandEvent]);
	CreateSpeech("ev2100"); // Mark Talk
	StandEventCharaFadeWait(nathanStandEvent, 1.0);
	CreateSpeech("ev2200", 0, true); // Nathan Talk
	StandEventCharaFadeWait([markStandEvent, nathanStandEvent], 0.0);
	CMND_DELETE_CHARA(markStandEvent);
	CMND_DELETE_CHARA(nathanStandEvent);

	// Axel and Shawn
	shawnStandEvent = CreateStandModel("shawnStandEvent", shawn, 0, EV_CHARA_POS_LEFT, [74, 3, 3]);
	local axelStandEvent = CreateStandModel("axelStandEvent", axel, 0, EV_CHARA_POS_RIGHT, [71, 3, 3]);
	StandEventCharaFadeWait([shawnStandEvent, axelStandEvent], 1.0);
	CreateSpeech("ev2300", 0, true); // Axel Talk
	CreateSpeech("ev2400"); // Shawn Talk
	EndStand([shawnStandEvent, axelStandEvent]);

	// Back to the match music
	PlayBGM("M_136");
	CamCtrlExit();
	ScEventContinuousBGMAtMatch("M_136");
	EndScEvent(isEvUpperDisp, scEvHdl);
};
