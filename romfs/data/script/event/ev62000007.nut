SPrint("Event Raimon vs Dark Emperors - Draw -- ev62000007");

meet_dark_flag <- 12;
dark_path_flag <- 13;
raimon_path_flag <- 14;
win_flag <- 15;
halftime_flag <- 30;
second_half_flag <- 31;
mark_keeper_flag <- 34;
stone_vibration_flag <- 35;
freed_flag <- 36;
freed_draw_flag <- 37;
stone_stable_flag <- 38;
resume_minute_flag <- 40; // 14 bits: 40 to 53 (minute, Raimon score, Dark score)

// Global flags: 1402 = no fighting spirit, 1413 = no special tactics
SPIRIT_LOCK_FLAG <- 1402;
TACTICS_LOCK_FLAG <- 1413;

STAND_MOTION <- "\x0097\x00a7\x0082\x00bf01"; // 立ち01
SURPRISE_ICON <- "\x0083\x0072\x0083\x0062\x0083\x004e\x0083\x008a01"; // ビックリ01

RAIMON_UNIFORM <- 219;
DARK_UNIFORM <- 401;

// Mark in the middle of the pitch, his friends around him (nobody between him and the camera)
MARK_POS <- [0, 0.4, 35, 0];
circlePosList <- [
	[9.0, 0.4, 41.3, -125],
	[-9.0, 0.4, 41.3, 125],
	[10.6, 0.4, 32.2, -75],
	[-10.6, 0.4, 32.2, 75],
	[4.6, 0.4, 25.0, -25],
	[-4.6, 0.4, 25.0, 25]
];

// Tori comes close to Mark to give him his reward
TORI_GIVE_POS <- [4.9, 0.4, 38.4, -125];

CAM_MARK <- [0, 22, 74, 0, 5, 34];
CAM_WIDE <- [0, 40, 92, 0, 3, 32];

SUE_NUMBER <- 1763;

// Always there: [number, uniform]
toriInfo <- [1758, RAIMON_UNIFORM];
todInfo <- [1705, DARK_UNIFORM];

// Drawn at random: freed Dark Emperors and Raimon players
randomPool <- [
	[2048, DARK_UNIFORM],
	[1711, DARK_UNIFORM],
	[1708, DARK_UNIFORM],
	[1707, DARK_UNIFORM],
	[1709, DARK_UNIFORM],
	[1706, DARK_UNIFORM],
	[1704, DARK_UNIFORM],
	[1730, DARK_UNIFORM],
	[1710, RAIMON_UNIFORM],
	[1729, RAIMON_UNIFORM],
	[1703, RAIMON_UNIFORM],
	[1762, RAIMON_UNIFORM],
	[1759, RAIMON_UNIFORM],
	[1760, RAIMON_UNIFORM],
	[1728, RAIMON_UNIFORM],
	[1727, RAIMON_UNIFORM],
	[1763, RAIMON_UNIFORM],
	[1712, RAIMON_UNIFORM]
];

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

CreateRpgModel <- function ( _name, _id, _uniform, _pos, _keeper = false )
{
	local hdl = CMND_CREATE_CHARA(4, _name, "dmmy", _id, _uniform, false, true, _keeper, (_uniform == 401 ? 402 : _uniform), (_keeper ? _uniform : 0), false, false, DEV_MEM_NAME_EVENT);
	WaitLoading(hdl);
	SetCharaPosAndMotName(hdl, _pos, STAND_MOTION);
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

WalkTo <- function ( _hdl, _pos )
{
	CMND_CHR_POS_VAL_TRG(_hdl, _pos, 999, 0, EV_MINI_CHARA_MOVE_SPEED_WALK);
	WaitMoving([_hdl]);
};

PickRandomPlayers <- function ( _count )
{
	local pool = clone randomPool;
	local picked = [];

	for (local i = 0; i < _count; i++)
	{
		local index = CMND_RANDOM(pool.len());
		picked.append(pool[index]);
		pool.remove(index);
	}

	return picked;
};

Event <- function ()
{
	StartBrightFade(SCREEN_AB, -1.0, 0);
	CMND_RESET_TALK_CHARA();

	local firstPlayer = CMND_GET_CHARA_HANDLE(GET_HANDLE_TYPE_CTRL_PC);
	CMND_SET_ENABLE(firstPlayer, false);
	DeleteMapNpcs();

	// Mark and his six friends
	local markRpg = CreateRpgModel("markRpg", 1701, RAIMON_UNIFORM, MARK_POS, true);
	local markSprite = CreateSprite(markRpg, "markSprite");

	local friendInfoList = [toriInfo, todInfo];
	friendInfoList.extend(PickRandomPlayers(4));

	local friends = [];
	local friendSprites = [];

	for (local i = 0; i < friendInfoList.len(); i++)
	{
		local info = friendInfoList[i];
		local hdl = CreateRpgModel(format("friendRpg%d", i), info[0], info[1], circlePosList[i]);
		friends.append(hdl);
		friendSprites.append(CreateSprite(hdl, format("friendSprite%d", i)));
	}

	hCam = CMND_GET_ACT_CAMERA();
	CamCtrlInit(hCam);
	CamCtrlSetPosRef(hCam, CAM_MARK);
	SetDrawAndPause(false);

	PlayBGM("M_121");
	StartBrightFade(SCREEN_AB, 0.0, EV_FADE_SLOW);
	WaitFrame(30);

	// Tori gives Mark his reward
	local tori = friends[0];
	TurnTowards([markRpg], tori);
	TurnTowards([tori], markRpg);
	WalkTo(tori, TORI_GIVE_POS);

	CMND_MESWIN_LOCK();
	CreateSpeech("ev100"); // Tori Talk
	CMND_MESWIN_UNLOCK();

	// She steps back, Mark looks straight ahead again
	CMND_CHR_POS_VAL_TRG(tori, circlePosList[0], 20, 0);
	WaitMoving([tori]);
	TurnToAngle([markRpg], MARK_POS[3]);

	CMND_SET_ICON_TO_CHARA(markRpg, SURPRISE_ICON);
	WaitFrame(40);

	foreach (hdl in friends)
		if (hdl != tori)
			CMND_SET_ICON_TO_CHARA(hdl, SURPRISE_ICON);

	WaitFrame(40);

	// The adults watch from afar
	CamCtrlMoveTo(hCam, 90, CAM_WIDE);
	WaitCamCtrlMoving(hCam);

	CMND_MESWIN_LOCK();
	CreateSpeech("ev200"); // Stewart Vanguard Talk
	CreateSpeech("ev300"); // Sonny Raimon Talk
	CreateSpeech("ev400"); // Stewart Vanguard Talk
	CreateSpeech("ev500"); // Hillman Talk
	CMND_MESWIN_UNLOCK();

	CamCtrlMoveTo(hCam, 90, CAM_MARK);
	WaitCamCtrlMoving(hCam);

	// One of the four random friends answers (never Tori or Tod)
	local answerer = friendInfoList[2 + CMND_RANDOM(friendInfoList.len() - 2)];
	local answererParam = CMND_GET_HASH(format("para_cp%04d", answerer[0]));
	local isGirl = answerer[0] == SUE_NUMBER;

	CMND_MESWIN_LOCK();
	CreateSpeech("ev600"); // Tod Talk
	CreateSpeech(isGirl ? "ev810" : "ev800", answererParam); // Random friend Talk
	CreateSpeech("ev700"); // Mark Talk
	CreateSpeech(isGirl ? "ev910" : "ev900", answererParam); // Random friend Talk
	CMND_MESWIN_UNLOCK();
	WaitFrame(30);

	// Back in front of the time stone
	StartWhiteFadeOut(SCREEN_A, EV_FADE_NORMAL);
	StartWhiteFadeIn(SCREEN_A, 30);
	WaitFrame(20);
	StartBrightFade(SCREEN_AB, -1.0, EV_FADE_SLOW);
	CamCtrlExit();

	foreach (hImg in friendSprites)
		CMND_DELETE_IMAGE(hImg);

	CMND_DELETE_IMAGE(markSprite);

	foreach (hdl in friends)
		CMND_DELETE_CHARA(hdl);

	CMND_DELETE_CHARA(markRpg);
	collectgarbage();

	foreach (flag in [meet_dark_flag, dark_path_flag, raimon_path_flag, win_flag, halftime_flag, second_half_flag, mark_keeper_flag, freed_flag, freed_draw_flag])
		CMND_SET_TEMP_BIT_FLAG(flag, false);

	for (local i = 0; i < 14; i++)
		CMND_SET_TEMP_BIT_FLAG(resume_minute_flag + i, false);

	CMND_SET_GLOBAL_BIT_FLAG(SPIRIT_LOCK_FLAG, 0);
	CMND_SET_GLOBAL_BIT_FLAG(TACTICS_LOCK_FLAG, 0);
	CMND_SET_TEMP_BIT_FLAG(stone_vibration_flag, true);
	CMND_SET_TEMP_BIT_FLAG(stone_stable_flag, true);

	ReserveMapJump("mr01b01", [
		0,
		0,
		40,
		180
	]);
};
