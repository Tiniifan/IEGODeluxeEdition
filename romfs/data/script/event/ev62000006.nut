SPrint("Event Raimon vs Dark Emperors - Mark in goal -- ev62000006");

mark_keeper_flag <- 34;

STAND_MOTION <- "\x0097\x00a7\x0082\x00bf01"; // 立ち01
GUTS_MOTION <- "\x0083\x004b\x0083\x0062\x0083\x0063\x0097\x00a7\x0082\x00bf01"; // ガッツ立ち01
LYING_MOTION <- "\x0091\x00e5\x0082\x00cc\x008e\x009a01"; // 大の字01
LYING_MOTION_FILE <- "data/chr/motion/rpg/mot_42113100.xc";
SURPRISE_ICON <- "\x0083\x0072\x0083\x0062\x0083\x004e\x0083\x008a01"; // ビックリ01

RAIMON_UNIFORM <- 219;
DARK_UNIFORM <- 401;
skillMap <- "mv24b01c";

// Kits for the skill scenes: [character number, uniform, goalkeeper, shirt number]
markKeeperKit <- [1701, RAIMON_UNIFORM, true, 1];
nathanKit <- [2046, DARK_UNIFORM, false, 2];
samKit <- [2039, DARK_UNIFORM, false, 5];
todKit <- [2041, DARK_UNIFORM, false, 3];
maxKit <- [2044, DARK_UNIFORM, false, 8];
kevinKit <- [2047, DARK_UNIFORM, false, 11];

// Positions on mr24b01, in front of the top goal
DARREN_POS <- [-4, 0.4, -46, 0];
MARK_POS <- [4, 0.4, -46, 0];
MARK_GOAL_POS <- [0, 0.4, -52, 0];
MARK_TEAM_POS <- [0, 0.4, -46, 0];
NATHAN_POS <- [0, 0.4, -27, 180];
NATHAN_LEAVE_POS <- [0, 0.4, -18, 0];
MAX_POS <- [-9, 0.4, -24, 180];
KEVIN_POS <- [9, 0.4, -24, 180];
BALL_POS <- [92, 0.4, -36, 0];

CAM_MAIN <- [30, 40, 18, 0, 5, -38];
CAM_FIELD <- [30, 46, 72, 0, 3, 12];
CAM_MARK <- [22, 30, -8, 0, 4, -44];
CAM_TEAM <- [0, 52, -2, 0, 2, -40];

// Raimon players on the pitch: [name, number, position]
raimonFieldList <- [
	["axelRpg", 1710, [-6, 0.4, 22, 0]],
	["judeRpg", 1729, [26, 0.4, 18, 0]],
	["jackRpg", 1703, [12, 0.4, 0, 0]],
	["hurleyRpg", 1762, [-20, 0.4, 4, 0]],
	["shawnRpg", 1759, [-28, 0.4, 26, 0]]
];

// Former Raimon players back to normal, all in front of Mark: [name, number, position]
freedList <- [
	["nathanFreeRpg", 2048, [0, 0.4, -34, 180]],
	["kevinFreeRpg", 1711, [11, 0.4, -38, -126]],
	["samFreeRpg", 1708, [-11, 0.4, -38, 126]],
	["todFreeRpg", 1705, [-17, 0.4, -46, 90]],
	["timmyFreeRpg", 1707, [17, 0.4, -46, -90]],
	["maxFreeRpg", 1709, [-19, 0.4, -30, 130]],
	["steveFreeRpg", 1706, [26, 0.4, -45, -92]],
	["jimFreeRpg", 1704, [7, 0.4, -24, -162]]
];

// Nathan and Kevin kneel next to Mark
NATHAN_KNEEL_POS <- [-7, 0.4, -44, 139];
KEVIN_KNEEL_POS <- [8, 0.4, -45, -131];

hCam <- 0;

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

DeleteMapNpcs <- function ()
{
	foreach (npc in ["npc_mark", "npc_nathan", "npc_kevin", "npc_sam", "npc_tim", "npc_tod", "npc_steve", "npc_max", "npc_jim"])
	{
		local hNpc = CMND_GET_CHARA_HANDLE(GET_HANDLE_TYPE_NPC, npc);

		if (hNpc != null && hNpc > 0)
			CMND_DELETE_CHARA(hNpc);
	}

	collectgarbage();
};

CreateRpgModel <- function ( _name, _id, _uniform, _pos, _motion = STAND_MOTION, _keeper = false )
{
	local hdl = CMND_CREATE_CHARA(4, _name, "dmmy", _id, _uniform, false, true, _keeper, (_uniform == 401 ? 402 : _uniform), (_keeper ? _uniform : 0), false, false, DEV_MEM_NAME_EVENT);
	WaitLoading(hdl);
	CMND_LOAD_MOTION(hdl, LYING_MOTION_FILE, 3);
	WaitLoading(hdl);
	SetCharaPosAndMotName(hdl, _pos, _motion);
	CMND_SET_CHARA_GROUND(hdl, true);
	CMND_SET_ENABLE(hdl, true);
	return hdl;
};

CreateSprite <- function ( _hdl, _name )
{
	local hImg = CreateBustup(_hdl, _name);
	WaitLoading(hImg);
	return hImg;
};

DeleteModels <- function ( _hdlList )
{
	foreach (hdl in _hdlList)
		CMND_DELETE_CHARA(hdl);

	collectgarbage();
};

DeleteSprites <- function ( _imgList )
{
	foreach (hImg in _imgList)
		CMND_DELETE_IMAGE(hImg);
};

SetModelsVisible <- function ( _hdlList, _visible )
{
	foreach (hdl in _hdlList)
		CMND_SET_ENABLE(hdl, _visible);
};

CreateStandModel <- function ( _name, _id, _uniform, _stdPos, _motion, _keeper = false )
{
	local hdl = CMND_CREATE_CHARA(4, _name, "Talk", _id, _uniform, true, true, _keeper, (_uniform == 401 ? 402 : _uniform), (_keeper ? _uniform : 0), false, false, DEV_MEM_NAME_EVENT, 0);
	WaitLoading(hdl);
	SetHiMdlPosAndMotID(hdl, _stdPos, _motion, format("cp%04d", _id));
	return hdl;
};

CenterTalk <- function ( _name, _id, _uniform, _motion, _textID, _keeper = false )
{
	local hdl = CreateStandModel(_name, _id, _uniform, EV_CHARA_POS_CENTER, _motion, _keeper);
	StandEventCharaFadeWait(hdl, 1.0);
	CreateSpeech(_textID);
	StandEventCharaFadeWait(hdl, 0.0);
	CMND_DELETE_CHARA(hdl);
	collectgarbage();
};

BeginStand <- function ()
{
	StartBrightFade(SCREEN_AB, 0.0, EV_FADE_SLOW);
	CMND_RESET_TALK_CHARA();
	StartStandEvent();
	CMND_MESWIN_LOCK();
};

EndStand <- function ( _hdlList )
{
	CMND_MESWIN_UNLOCK();
	StandEventCharaFadeWait(_hdlList, 0.0);
	EndStandEvent();
	DeleteModels(_hdlList);
};

RunRpgSkill <- function ( _skillID, _evolution, _success, _atk, _def, _hidden )
{
	StartBrightFade(SCREEN_A, -1.0, EV_FADE_SLOW);
	SetModelsVisible(_hidden, false);
	collectgarbage();
	local off_bit = CMND_GET_DRAW_OFF_BIT();
	CMND_SET_DRAW_OFF_BIT(off_bit | OFF_RPG_CHARA | OFF_RPG_MAP | OFF_RPG_CAMERA);
	CMND_INIT_SKILL_SCRIPT();

	for (local i = 0; i < _atk.len(); i++)
	{
		local kit = _atk[i];
		SetChrPrmDetailForSkillScript("ATK", i + 1, kit[0], kit[1], true, kit[2], (kit[1] == DARK_UNIFORM ? 402 : kit[1]), kit[2] ? kit[1] : 0, kit[3]);
	}

	for (local i = 0; i < _def.len(); i++)
	{
		local kit = _def[i];
		SetChrPrmDetailForSkillScript("DEF", i + 1, kit[0], kit[1], true, kit[2], (kit[1] == DARK_UNIFORM ? 402 : kit[1]), kit[2] ? kit[1] : 0, kit[3]);
	}

	RunSkillScript(_skillID, skillMap, _evolution, 0, _success, false, true, true, -1);
	CMND_SET_DRAW_OFF_BIT(off_bit);
	SetModelsVisible(_hidden, true);
};

WaitMoving <- function ( _hdlList, _motion = STAND_MOTION )
{
	foreach (hdl in _hdlList)
	{
		while (CMND_CHR_POS_VAL_IS_MOVING(hdl))
		{
			suspend();
		}

		CMND_SET_MOTION(hdl, _motion);
	}
};

TurnToAngle <- function ( _hdlList, _angle )
{
	foreach (hdl in _hdlList)
		CMND_CHR_TURN_AUTO_TRG(hdl, 0, _angle);

	WaitMoving(_hdlList);
};

TurnTowards <- function ( _hdlList, _hTarget, _motion = STAND_MOTION )
{
	foreach (hdl in _hdlList)
		CMND_CHR_TURN_AUTO_TRG(hdl, _hTarget, 0);

	WaitMoving(_hdlList, _motion);
};

WalkTo <- function ( _hdl, _pos )
{
	CMND_CHR_POS_VAL_TRG(_hdl, _pos, 999, 0, EV_MINI_CHARA_MOVE_SPEED_WALK);
	WaitMoving([_hdl]);
};

WalkWhileTalking <- function ( _hdl, _pos, _talkProc )
{
	local walkProc = function () : ( _hdl, _pos )
	{
		WaitFrame(1);
		WalkTo(_hdl, _pos);
	};

	local textProc = function () : ( _talkProc )
	{
		WaitFrame(1);
		_talkProc();
	};

	CMND_MESWIN_LOCK();
	InitChildThread(2);
	AddChildThread(walkProc);
	AddChildThread(textProc);
	RunChildThread();
	CMND_MESWIN_UNLOCK();
};

SpeechWithBGM <- function ( _bgm, _textID, _isRight = false )
{
	local bgmProc = function () : ( _bgm )
	{
		WaitFrame(1);
		PlayBGM(_bgm);
	};

	local textProc = function () : ( _textID, _isRight )
	{
		WaitFrame(1);
		CreateSpeech(_textID, 0, _isRight);
	};

	InitChildThread(2);
	AddChildThread(bgmProc);
	AddChildThread(textProc);
	RunChildThread();
};

CreateRaimonField <- function ( _motion )
{
	local field = [];

	foreach (info in raimonFieldList)
		field.append(CreateRpgModel(info[0], info[1], RAIMON_UNIFORM, info[2], _motion));

	return field;
};

Event <- function ()
{
	StartBrightFade(SCREEN_AB, -1.0, 0);
	CMND_RESET_TALK_CHARA();

	local firstPlayer = CMND_GET_CHARA_HANDLE(GET_HANDLE_TYPE_CTRL_PC);
	CMND_SET_ENABLE(firstPlayer, false);
	DeleteMapNpcs();

	// Darren is hurt
	local darrenRpg = CreateRpgModel("darrenRpg", 1761, RAIMON_UNIFORM, DARREN_POS, LYING_MOTION, true);
	local markRpg = CreateRpgModel("markRpg", 1701, RAIMON_UNIFORM, MARK_POS);
	local nathanRpg = CreateRpgModel("nathanRpg", 2046, DARK_UNIFORM, NATHAN_POS);
	local maxRpg = CreateRpgModel("maxRpg", 2044, DARK_UNIFORM, MAX_POS);
	local kevinRpg = CreateRpgModel("kevinRpg", 2047, DARK_UNIFORM, KEVIN_POS);
	local ballRpg = CreateEvLowMdlBall("ballRpg", true);
	WaitLoading(ballRpg);
	CMND_SET_POSRY(ballRpg, BALL_POS[0], BALL_POS[1], BALL_POS[2], BALL_POS[3]);
	CMND_SET_ENABLE(ballRpg, true);
	local raimonField = CreateRaimonField(LYING_MOTION);

	local markSprite = CreateSprite(markRpg, "markSprite");
	local darrenSprite = CreateSprite(darrenRpg, "darrenSprite");
	local nathanSprite = CreateSprite(nathanRpg, "nathanSprite");

	hCam = CMND_GET_ACT_CAMERA();
	CamCtrlInit(hCam);
	CamCtrlSetPosRef(hCam, CAM_MAIN);
	SetDrawAndPause(false);
	CMND_CHR_TURN_AUTO_TRG(markRpg, darrenRpg, 0);

	PlayBGM("M_120");
	StartBrightFade(SCREEN_AB, 0.0, EV_FADE_SLOW);
	WaitFrame(30);

	CMND_MESWIN_LOCK();
	CreateSpeech("ev100"); // Mark Talk
	CreateSpeech("ev200"); // Darren Talk
	CreateSpeech("ev300"); // Mark Talk
	CMND_SET_ICON_TO_CHARA(markRpg, SURPRISE_ICON);
	CreateSpeech("ev400"); // Mark Talk
	CreateSpeech("ev500"); // Darren Talk
	SpeechWithBGM("M_136", "ev600"); // Nathan Talk
	CMND_MESWIN_UNLOCK();

	// The Raimon players on the ground
	TurnToAngle([nathanRpg, maxRpg, kevinRpg], 0);
	CamCtrlMoveTo(hCam, 120, CAM_FIELD);
	WaitCamCtrlMoving(hCam);
	WaitFrame(60);
	CamCtrlMoveTo(hCam, 90, CAM_MAIN);
	WaitCamCtrlMoving(hCam);
	DeleteModels(raimonField);
	TurnTowards([nathanRpg, maxRpg, kevinRpg], markRpg);

	CMND_MESWIN_LOCK();
	CreateSpeech("ev700"); // Nathan Talk
	CreateSpeech("ev800"); // Mark Talk
	CMND_MESWIN_UNLOCK();

	// Mark takes the goalkeeper's shirt
	StartWhiteFadeOut(SCREEN_A, EV_FADE_NORMAL);
	DeleteSprites([markSprite, darrenSprite, nathanSprite]);
	DeleteModels([markRpg, darrenRpg, maxRpg, kevinRpg]);
	markRpg = CreateRpgModel("markRpg", 1701, RAIMON_UNIFORM, MARK_GOAL_POS, GUTS_MOTION, true);
	StartWhiteFadeIn(SCREEN_A, 30);
	CreateSpeech("ev900"); // Narrator Talk

	local duelModels = [markRpg, nathanRpg, ballRpg];

	// Nathan against Mark
	BeginStand();
	CenterTalk("nathanStandEvent", 2046, DARK_UNIFORM, [71, 3, 3], "ev1000"); // Nathan Talk
	CenterTalk("markStandEvent", 1701, RAIMON_UNIFORM, [71, 2, 3], "ev1100", true); // Mark Talk
	CenterTalk("nathanStandEvent", 2046, DARK_UNIFORM, [73, 3, 3], "ev1200"); // Nathan Talk
	CMND_MESWIN_UNLOCK();
	EndStandEvent();

	RunRpgSkill("vsj0001", 0, true, [nathanKit], [], duelModels);
	RunRpgSkill("vsk0001", 0, true, [], [markKeeperKit], duelModels);

	BeginStand();
	CenterTalk("nathanStandEvent", 2046, DARK_UNIFORM, [74, 8, 3], "ev1300"); // Nathan Talk
	CMND_MESWIN_UNLOCK();
	EndStandEvent();

	// Flashback
	local blackBg = CMND_LOAD_IMAGE("blackBg", "data/img/bbg01.xi");
	WaitLoading(blackBg);
	markSprite = CreateSprite(markRpg, "markSprite");
	StartWhiteFadeOut(SCREEN_A, EV_FADE_NORMAL);
	CMND_SET_ENABLE(blackBg, true);
	StartWhiteFadeIn(SCREEN_A, 30);
	CreateSpeech("ev1400"); // Mark Talk
	StartWhiteFadeOut(SCREEN_A, EV_FADE_NORMAL);
	CMND_SET_ENABLE(blackBg, false);
	CMND_DELETE_IMAGE(blackBg);
	CMND_DELETE_IMAGE(markSprite);
	StartWhiteFadeIn(SCREEN_A, 30);

	BeginStand();
	CenterTalk("nathanStandEvent", 2046, DARK_UNIFORM, [11, 4, 4], "ev1500"); // Nathan Talk

	// Why the Alius stone?
	PlayBGM("M_100");
	local nathanStandEvent = CreateStandModel("nathanStandEvent", 2046, DARK_UNIFORM, EV_CHARA_POS_LEFT, [11, 4, 4]);
	local markStandEvent = CreateStandModel("markStandEvent", 1701, RAIMON_UNIFORM, EV_CHARA_POS_RIGHT, [11, 4, 4], true);
	StandEventCharaFadeWait([nathanStandEvent, markStandEvent], 1.0);
	CreateSpeech("ev1600", 0, true); // Mark Talk
	CreateSpeech("ev1700"); // Nathan Talk
	SpeechWithBGM("M_111", "ev1800", true); // Mark Talk
	CreateSpeech("ev1900"); // Nathan Talk
	CreateSpeech("ev2000", 0, true); // Mark Talk
	EndStand([nathanStandEvent, markStandEvent]);

	// God Hand
	PlayBGM("M_132");
	RunRpgSkill("vsj0001", 0, true, [nathanKit], [], duelModels);
	RunRpgSkill("whk0012", 0, true, [], [markKeeperKit], duelModels);

	nathanStandEvent = CreateStandModel("nathanStandEvent", 2046, DARK_UNIFORM, EV_CHARA_POS_LEFT, [74, 8, 8]);
	markStandEvent = CreateStandModel("markStandEvent", 1701, RAIMON_UNIFORM, EV_CHARA_POS_RIGHT, [71, 3, 3], true);
	BeginStand();
	StandEventCharaFadeWait(markStandEvent, 1.0);
	CreateSpeech("ev2100", 0, true); // Mark Talk
	StandEventCharaFadeWait(nathanStandEvent, 1.0);
	CreateSpeech("ev2200"); // Nathan Talk
	EndStand([nathanStandEvent, markStandEvent]);

	// Triple boost against God Hand
	RunRpgSkill("whs0137", 0, true, [nathanKit, samKit, todKit], [], duelModels);
	RunRpgSkill("whk0012", 0, true, [], [markKeeperKit], duelModels);

	BeginStand();
	CenterTalk("markStandEvent", 1701, RAIMON_UNIFORM, [76, 8, 3], "ev2300", true); // Mark Talk
	CMND_MESWIN_UNLOCK();
	EndStandEvent();

	// Mark is on the ground
	StartBrightFade(SCREEN_A, -1.0, EV_FADE_SLOW);
	SetCharaPosAndMotName(markRpg, MARK_GOAL_POS, LYING_MOTION);
	raimonField = CreateRaimonField(LYING_MOTION);
	nathanSprite = CreateSprite(nathanRpg, "nathanSprite");
	local axelSprite = CreateSprite(raimonField[0], "axelSprite");
	local judeSprite = CreateSprite(raimonField[1], "judeSprite");
	local jackSprite = CreateSprite(raimonField[2], "jackSprite");
	CamCtrlSetPosRef(hCam, CAM_MARK);
	PlayBGM("M_120");
	StartBrightFade(SCREEN_A, 0.0, EV_FADE_SLOW);
	WaitFrame(20);

	CMND_MESWIN_LOCK();
	CreateSpeech("ev2400"); // Silvia Talk
	CreateSpeech("ev2500"); // Nathan Talk
	CMND_MESWIN_UNLOCK();

	// Nathan turns his back on Mark and starts to leave
	TurnToAngle([nathanRpg], 0);
	WalkWhileTalking(nathanRpg, NATHAN_LEAVE_POS, function ()
	{
		CreateSpeech("ev2600"); // Jude Talk

		// The crowd cheers for Raimon
		PlayBGM("M_137");
		CreateSpeech("ev2700"); // Nelly Talk
		CreateSpeech("ev2800"); // Silvia Talk
		CreateSpeech("ev2900"); // Crowd
		CreateSpeech("ev3000"); // Godric Wyles Talk
	});

	// The Raimon players on the ground
	StartBrightFade(SCREEN_A, -1.0, EV_FADE_SLOW);
	CamCtrlSetPosRef(hCam, CAM_FIELD);
	StartBrightFade(SCREEN_A, 0.0, EV_FADE_SLOW);
	WaitFrame(40);

	// They stand up and turn towards Mark
	StartWhiteFadeOut(SCREEN_A, EV_FADE_NORMAL);

	foreach (hdl in raimonField)
		CMND_SET_MOTION(hdl, GUTS_MOTION);

	StartWhiteFadeIn(SCREEN_A, 30);
	PlayBGM("M_132");
	TurnTowards(raimonField, markRpg, GUTS_MOTION);
	WaitFrame(20);
	CamCtrlMoveTo(hCam, 150, CAM_MARK);
	WaitCamCtrlMoving(hCam);

	CMND_MESWIN_LOCK();
	CreateSpeech("ev3100"); // Axel Talk
	CreateSpeech("ev3200"); // Jude Talk
	CreateSpeech("ev3300"); // Jack Talk
	CMND_MESWIN_UNLOCK();
	DeleteSprites([axelSprite, judeSprite, jackSprite, nathanSprite]);
	DeleteModels(raimonField);

	// Mark stands up, Nathan comes back
	StartWhiteFadeOut(SCREEN_A, EV_FADE_NORMAL);
	SetCharaPosAndMotName(markRpg, MARK_GOAL_POS, GUTS_MOTION);
	StartWhiteFadeIn(SCREEN_A, 30);
	CMND_SET_ICON_TO_CHARA(nathanRpg, SURPRISE_ICON);
	WaitFrame(30);
	TurnTowards([nathanRpg], markRpg);
	WalkTo(nathanRpg, NATHAN_POS);
	WaitFrame(20);

	BeginStand();
	CenterTalk("markStandEvent", 1701, RAIMON_UNIFORM, [71, 3, 3], "ev3400", true); // Mark Talk
	CenterTalk("nathanStandEvent", 2046, DARK_UNIFORM, [73, 3, 8], "ev3500"); // Nathan Talk
	CMND_MESWIN_UNLOCK();
	EndStandEvent();

	// Dark Phoenix against God Hand
	RunRpgSkill("whs0138", 0, true, [nathanKit, maxKit, kevinKit], [], duelModels);
	RunRpgSkill("whk0012", 2, true, [], [markKeeperKit], duelModels);

	// Remember!
	PlayBGM("M_128");
	BeginStand();
	CenterTalk("markStandEvent", 1701, RAIMON_UNIFORM, [71, 3, 3], "ev3600", true); // Mark Talk
	CenterTalk("nathanStandEvent", 2046, DARK_UNIFORM, [11, 5, 5], "ev3700"); // Nathan Talk
	CenterTalk("kevinStandEvent", 2047, DARK_UNIFORM, [11, 5, 5], "ev3800"); // Kevin Talk
	CenterTalk("maxStandEvent", 2044, DARK_UNIFORM, [11, 5, 5], "ev3900"); // Max Talk
	CenterTalk("steveStandEvent", 2042, DARK_UNIFORM, [11, 5, 5], "ev4000"); // Steve Talk
	CenterTalk("samStandEvent", 2039, DARK_UNIFORM, [11, 5, 5], "ev4100"); // Sam Talk
	CenterTalk("todStandEvent", 2041, DARK_UNIFORM, [11, 5, 5], "ev4200"); // Tod Talk
	CenterTalk("timmyStandEvent", 2043, DARK_UNIFORM, [11, 5, 5], "ev4300"); // Timmy Talk
	CenterTalk("jimStandEvent", 2040, DARK_UNIFORM, [11, 5, 5], "ev4400"); // Jim Talk
	CenterTalk("nathanStandEvent", 2046, DARK_UNIFORM, [11, 4, 4], "ev4600"); // Nathan Talk
	CMND_MESWIN_UNLOCK();
	EndStandEvent();

	// Nathan and Kevin are back
	StartWhiteFadeOut(SCREEN_A, EV_FADE_NORMAL);
	DeleteModels([nathanRpg, ballRpg]);
	SetCharaPosAndMotName(markRpg, MARK_GOAL_POS, LYING_MOTION);
	local nathanFreeRpg = CreateRpgModel(freedList[0][0], freedList[0][1], DARK_UNIFORM, NATHAN_KNEEL_POS);
	local kevinFreeRpg = CreateRpgModel(freedList[1][0], freedList[1][1], DARK_UNIFORM, KEVIN_KNEEL_POS);
	local nathanFreeSprite = CreateSprite(nathanFreeRpg, "nathanFreeSprite");
	local kevinFreeSprite = CreateSprite(kevinFreeRpg, "kevinFreeSprite");
	markSprite = CreateSprite(markRpg, "markSprite");
	CamCtrlSetPosRef(hCam, CAM_MARK);
	StopBGM();
	StartWhiteFadeIn(SCREEN_A, 30);
	WaitFrame(30);

	CMND_MESWIN_LOCK();
	CreateSpeech("ev4700"); // Nathan Talk
	CreateSpeech("ev4800"); // Kevin Talk
	CreateSpeech("ev4900"); // Mark Talk
	CMND_MESWIN_UNLOCK();
	CMND_DELETE_IMAGE(kevinFreeSprite);

	// Every former Raimon player is back in front of Mark
	StartWhiteFadeOut(SCREEN_A, EV_FADE_NORMAL);
	SetCharaPosAndMotName(nathanFreeRpg, freedList[0][2], STAND_MOTION);
	SetCharaPosAndMotName(kevinFreeRpg, freedList[1][2], STAND_MOTION);
	local freed = [nathanFreeRpg, kevinFreeRpg];

	for (local i = 2; i < freedList.len(); i++)
	{
		local info = freedList[i];
		freed.append(CreateRpgModel(info[0], info[1], DARK_UNIFORM, info[2]));
	}

	SetCharaPosAndMotName(markRpg, MARK_GOAL_POS, STAND_MOTION);
	CamCtrlSetPosRef(hCam, CAM_TEAM);
	PlayBGM("M_121");
	StartWhiteFadeIn(SCREEN_A, 30);
	CMND_SET_ICON_TO_CHARA(markRpg, SURPRISE_ICON);
	WaitFrame(30);

	// Mark walks towards his friends
	WalkWhileTalking(markRpg, MARK_TEAM_POS, function ()
	{
		CreateSpeech("ev5000"); // Mark Talk
	});

	CMND_MESWIN_LOCK();
	CreateSpeech("ev5100"); // Nathan Talk
	SpeechWithBGM("M_94", "ev5200"); // Mark Talk
	CMND_MESWIN_UNLOCK();
	WaitFrame(30);

	// The match goes on: btl0320
	StartBrightFade(SCREEN_AB, -1.0, EV_FADE_SLOW);
	CamCtrlExit();
	DeleteSprites([markSprite, nathanFreeSprite]);
	DeleteModels(freed);
	CMND_DELETE_CHARA(markRpg);

	CMND_SET_TEMP_BIT_FLAG(mark_keeper_flag, false);
	CMND_TEAM_GP_RECV_ALL();
	CMND_TEAM_TP_RECV_ALL();
	EncountEffect();
	CMND_SOCCER_BATTLE("mf24b01c", "btl0320", {});
};
