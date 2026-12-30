SPrint("Event Dark Emperors vs Raimon - Victory -- ev62000010");

meet_dark_flag <- 12;
dark_path_flag <- 13;
raimon_path_flag <- 14;
win_flag <- 15;
halftime_flag <- 30;
second_half_flag <- 31;
stone_vibration_flag <- 35;
stone_corrupted_flag <- 39;

// Global flags: 1402 = no fighting spirit, 1413 = no special tactics
SPIRIT_LOCK_FLAG <- 1402;
TACTICS_LOCK_FLAG <- 1413;

STAND_MOTION <- "\x0097\x00a7\x0082\x00bf01"; // 立ち01
GUTS_MOTION <- "\x0083\x004b\x0083\x0062\x0083\x0063\x0097\x00a7\x0082\x00bf01"; // ガッツ立ち01
LYING_MOTION <- "\x0091\x00e5\x0082\x00cc\x008e\x009a01"; // 大の字01
LYING_MOTION_FILE <- "data/chr/motion/rpg/mot_42113100.xc";

RAIMON_UNIFORM <- 219;
DARK_UNIFORM <- 401;

// Raimon players on the ground all over the pitch, as in ev62000006: [name, number, position]
raimonFieldList <- [
	["axelRpg", 1710, [-6, 0.4, 22, 0]],
	["judeRpg", 1729, [26, 0.4, 18, 0]],
	["jackRpg", 1703, [12, 0.4, 0, 0]],
	["hurleyRpg", 1762, [-20, 0.4, 4, 0]],
	["shawnRpg", 1759, [-28, 0.4, 26, 0]]
];

// Mark is the last one standing, in goal
MARK_POS <- [0, 0.4, -46, 0];
NATHAN_POS <- [0, 0.4, -27, 180];
NATHAN_LEAVE_POS <- [-34, 0.4, -4, -60];

// Shadow and Kevin, who leave first: [name, number, position, leave position]
darkList <- [
	["shadowRpg", 2045, [-9, 0.4, -24, 180], [-36, 0.4, -10, -60]],
	["kevinRpg", 2047, [9, 0.4, -24, 180], [-32, 0.4, 0, -60]]
];

CAM_MAIN <- [30, 40, 18, 0, 5, -38];
CAM_FIELD <- [30, 46, 72, 0, 3, 12];
CAM_MARK <- [22, 30, -8, 0, 4, -44];
CAM_NATHAN <- [14, 16, -8, 0, 5, -28];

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

SpeechWithBGM <- function ( _bgm, _textID )
{
	local bgmProc = function () : ( _bgm )
	{
		WaitFrame(1);
		PlayBGM(_bgm);
	};

	local textProc = function () : ( _textID )
	{
		WaitFrame(1);
		CreateSpeech(_textID);
	};

	InitChildThread(2);
	AddChildThread(bgmProc);
	AddChildThread(textProc);
	RunChildThread();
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

TurnTowards <- function ( _hdlList, _hTarget )
{
	foreach (hdl in _hdlList)
		CMND_CHR_TURN_AUTO_TRG(hdl, _hTarget, 0);

	WaitMoving(_hdlList);
};

CenterTalk <- function ( _name, _id, _motion, _textID, _keeper = false )
{
	local hdl = CMND_CREATE_CHARA(4, _name, "Talk", _id, DARK_UNIFORM, true, true, _keeper, 402, (_keeper ? DARK_UNIFORM : 0), false, false, DEV_MEM_NAME_EVENT, 0);
	WaitLoading(hdl);
	SetHiMdlPosAndMotID(hdl, EV_CHARA_POS_CENTER, _motion, format("cp%04d", _id));
	StandEventCharaFadeWait(hdl, 1.0);
	CreateSpeech(_textID);
	StandEventCharaFadeWait(hdl, 0.0);
	CMND_DELETE_CHARA(hdl);
	collectgarbage();
};

Event <- function ()
{
	StartBrightFade(SCREEN_AB, -1.0, 0);
	CMND_RESET_TALK_CHARA();

	local firstPlayer = CMND_GET_CHARA_HANDLE(GET_HANDLE_TYPE_CTRL_PC);
	CMND_SET_ENABLE(firstPlayer, false);
	DeleteMapNpcs();

	// Narrator on a black background
	local off_bit = CMND_GET_DRAW_OFF_BIT();
	CMND_SET_DRAW_OFF_BIT(off_bit | OFF_RPG);
	local blackBg = CMND_LOAD_IMAGE("blackBg", "data/img/bbg01.xi");
	WaitLoading(blackBg);
	CMND_SET_ENABLE(blackBg, true);

	PlayBGM("M_100");
	StartBrightFade(SCREEN_AB, 0.0, EV_FADE_SLOW);
	CreateSpeech("ev100"); // Narrator Talk
	StartBrightFade(SCREEN_AB, -1.0, EV_FADE_SLOW);
	CMND_SET_ENABLE(blackBg, false);
	CMND_DELETE_IMAGE(blackBg);
	CMND_SET_DRAW_OFF_BIT(off_bit);

	// Back at Raimon, Mark is the last one standing
	local markRpg = CreateRpgModel("markRpg", 1701, RAIMON_UNIFORM, MARK_POS, GUTS_MOTION, true);
	local raimonField = [];

	foreach (info in raimonFieldList)
		raimonField.append(CreateRpgModel(info[0], info[1], RAIMON_UNIFORM, info[2], LYING_MOTION));

	local nathanRpg = CreateRpgModel("nathanRpg", 2046, DARK_UNIFORM, NATHAN_POS);
	local darkRpg = [];

	foreach (info in darkList)
		darkRpg.append(CreateRpgModel(info[0], info[1], DARK_UNIFORM, info[2]));

	local markSprite = CreateSprite(markRpg, "markSprite");
	local nathanSprite = CreateSprite(nathanRpg, "nathanSprite");
	local shadowSprite = CreateSprite(darkRpg[0], "shadowSprite");

	hCam = CMND_GET_ACT_CAMERA();
	CamCtrlInit(hCam);
	CamCtrlSetPosRef(hCam, CAM_MAIN);
	SetDrawAndPause(false);

	PlayBGM("M_120");
	StartBrightFade(SCREEN_AB, 0.0, EV_FADE_SLOW);
	WaitFrame(30);

	CMND_MESWIN_LOCK();
	CreateSpeech("ev200"); // Nathan Talk
	CreateSpeech("ev300"); // Mark Talk
	CreateSpeech("ev400"); // Nathan Talk
	CMND_MESWIN_UNLOCK();

	// Nathan, Shadow and Kevin look at the Raimon players on the ground
	local lookers = [nathanRpg, darkRpg[0], darkRpg[1]];
	TurnToAngle(lookers, 0);
	CamCtrlMoveTo(hCam, 120, CAM_FIELD);
	WaitCamCtrlMoving(hCam);
	WaitFrame(60);
	CamCtrlMoveTo(hCam, 90, CAM_MAIN);
	WaitCamCtrlMoving(hCam);
	DeleteModels(raimonField);
	TurnTowards(lookers, markRpg);

	// Back on Mark: no answer, he collapses
	CamCtrlMoveTo(hCam, 90, CAM_MARK);
	WaitCamCtrlMoving(hCam);
	WaitFrame(60);
	StartWhiteFadeOut(SCREEN_A, EV_FADE_NORMAL);
	SetCharaPosAndMotName(markRpg, MARK_POS, LYING_MOTION);
	StartWhiteFadeIn(SCREEN_A, 30);
	WaitFrame(30);
	CreateSpeech("ev500"); // Shadow Talk
	DeleteSprites([markSprite, nathanSprite, shadowSprite]);

	// The Dark Emperors look for new opponents
	PlayBGM("M_136");
	StartBrightFade(SCREEN_AB, 0.0, EV_FADE_SLOW);
	CMND_RESET_TALK_CHARA();
	StartStandEvent();
	CMND_MESWIN_LOCK();
	CenterTalk("nathanStandEvent", 2046, [11, 4, 4], "ev600"); // Nathan Talk
	CenterTalk("steveStandEvent", 2042, [71, 3, 3], "ev700"); // Steve Talk
	CenterTalk("feldtStandEvent", 2037, [71, 3, 3], "ev800", true); // Feldt Talk
	CenterTalk("maxStandEvent", 2044, [11, 5, 5], "ev900"); // Max Talk
	CenterTalk("malcolmStandEvent", 2038, [11, 3, 3], "ev1000"); // Malcolm Talk
	CreateSpeech("ev1100"); // Godric Wyles Talk
	CenterTalk("jimStandEvent", 2040, [71, 3, 3], "ev1200"); // Jim Talk
	CenterTalk("samStandEvent", 2039, [71, 3, 3], "ev1300"); // Sam Talk
	CenterTalk("kevinStandEvent", 2047, [71, 3, 3], "ev1400"); // Kevin Talk
	CMND_MESWIN_UNLOCK();
	EndStandEvent();

	// The Dark Emperors leave, except Nathan
	for (local i = 0; i < darkRpg.len(); i++)
		CMND_CHR_POS_VAL_TRG(darkRpg[i], darkList[i][3], 999, 0, EV_MINI_CHARA_MOVE_SPEED_WALK);

	WaitMoving(darkRpg);
	DeleteModels(darkRpg);

	nathanSprite = CreateSprite(nathanRpg, "nathanSprite");
	CamCtrlMoveTo(hCam, 90, CAM_NATHAN);
	WaitCamCtrlMoving(hCam);

	CMND_MESWIN_LOCK();
	CreateSpeech("ev1500"); // Nathan Talk
	CreateSpeech("ev1600"); // Tim Talk
	CreateSpeech("ev1700"); // Nathan Talk
	CMND_MESWIN_UNLOCK();

	// Nathan does not move for a few seconds
	WaitFrame(90);
	CMND_MESWIN_LOCK();
	SpeechWithBGM("M_111", "ev1800"); // Nathan Talk
	CMND_MESWIN_UNLOCK();

	TurnToAngle([nathanRpg], NATHAN_LEAVE_POS[3]);
	CreateSpeech("ev1900"); // Nathan Talk

	// He leaves to join his team-mates
	CMND_CHR_POS_VAL_TRG(nathanRpg, NATHAN_LEAVE_POS, 999, 0, EV_MINI_CHARA_MOVE_SPEED_WALK);
	WaitFrame(60);
	StartBrightFade(SCREEN_AB, -1.0, EV_FADE_SLOW);
	WaitMoving([nathanRpg]);
	StopBGM();
	CamCtrlExit();

	CMND_DELETE_IMAGE(nathanSprite);
	CMND_DELETE_CHARA(nathanRpg);
	CMND_DELETE_CHARA(markRpg);
	collectgarbage();

	foreach (flag in [meet_dark_flag, dark_path_flag, raimon_path_flag, win_flag, halftime_flag, second_half_flag])
		CMND_SET_TEMP_BIT_FLAG(flag, false);

	CMND_SET_GLOBAL_BIT_FLAG(SPIRIT_LOCK_FLAG, 0);
	CMND_SET_GLOBAL_BIT_FLAG(TACTICS_LOCK_FLAG, 0);
	CMND_SET_TEMP_BIT_FLAG(stone_vibration_flag, true);
	CMND_SET_TEMP_BIT_FLAG(stone_corrupted_flag, true);

	// Back in front of the time stone
	ReserveMapJump("mr01b01", [
		0,
		0,
		40,
		180
	]);
};
