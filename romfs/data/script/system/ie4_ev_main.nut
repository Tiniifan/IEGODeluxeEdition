EV_CHARA_POS_LEFT <- 0;
EV_CHARA_POS_RIGHT <- 1;
EV_CHARA_POS_DUO_LEFT <- 2;
EV_CHARA_POS_DUO_LEFT2 <- 3;
EV_CHARA_POS_DUO_RIGHT <- 4;
EV_CHARA_POS_DUO_RIGHT2 <- 5;
EV_CHARA_POS_CENTER <- 6;
EV_CHARA_MTN_DEF <- [
	11,
	1,
	1
];
EV_CHARA_MTN_KOSHI <- [
	51,
	1,
	1
];
S_RUN_01 <- [
	1.0,
	"\x0091\x0096\x0082\x00e8\x0091O01"
];
S_RUN_07 <- [
	1.0,
	"\x0091\x0096\x0082\x00e8\x0091O07"
];
S_WALK_01 <- [
	0.30000001,
	"\x0095\x00e0\x0082\x00ab\x0091O01"
];
S_WALK_07 <- [
	0.30000001,
	"\x0095\x00e0\x0082\x00ab\x0091O07"
];
EV_CHARA_SIL_WIDTH <- 0.0040000002;
EV_CHARA_SIL_COLOR <- 0.44999999;
EV_BALL_SIL_WIDTH <- 0.003;
EV_BALL_SIL_COLOR <- 0.0;
EV_MINI_CHARA_MOVE_SPEED_RUN <- 1.0;
EV_MINI_CHARA_MOVE_SPEED_WALK <- 0.30000001;
GET_HANDLE_TYPE_CTRL_PC <- 1;
GET_HANDLE_TYPE_NPC <- 3;
SCREEN_A <- 0;
SCREEN_B <- 1;
SCREEN_AB <- 2;
EV_FADE_QUICK <- 5;
EV_FADE_NORMAL <- 10;
EV_FADE_SLOW <- 15;
EV_MOVIE_FADE_IN <- 15;
OFF_RPG_CHARA <- 1;
OFF_RPG_MAP <- 2;
OFF_RPG_CAMERA <- 4;
OFF_EVENT_CHARA <- 8;
OFF_EVENT_MAP <- 16;
OFF_MENU_CHARA <- 32;
OFF_MENU_MAP <- 64;
OFF_RPG_MINIMAP <- 128;
OFF_EVENT_CHIBI <- 512;
OFF_RPG <- OFF_RPG_CHARA | OFF_RPG_MAP | OFF_RPG_CAMERA | OFF_RPG_MINIMAP;
OFF_EVENT <- OFF_EVENT_CHARA | OFF_EVENT_MAP | OFF_EVENT_CHIBI;
OFF_MENU <- OFF_MENU_CHARA | OFF_MENU_MAP;
ON_ALL <- 0;
OFF_ALL <- 4294967295;
CHARA_TYPE_PC <- 1;
CHARA_TYPE_KESHIN <- 2;
CHARA_TYPE_NPC <- 3;
CNT_FLAG_STORY <- 0;
EV_TALK_DP_LVL <- 10.0;
EV_TALK_DP_LVL_TMP <- 0.0;
eventGoalMouseHdl <- 0;
GAME_VER_DR <- 0;
GAME_VER_SH <- 1;
DEV_MEM_NAME_EVENT <- "Union";
DEV_MEM_NAME_CHARA <- "Union";
DEV_MEM_NAME_MAP <- "Map";
subev_ctx <- {};
history_bgm_name <- null;
history_bgm_pos <- 0;
PURPOSE_NONE <- 0;
PURPOSE_MARK_CHR <- 1;
PURPOSE_MARK_POS <- 2;
PURPOSE_LINE <- 3;
PURPOSE_TIMER <- 4;
PURPOSE_GOAL_CIRCLE_OFF <- -0.75;
PURPOSE_GOAL_CIRCLE_DFF <- 0.75;
PURPOSE_LINE_OFF <- -0.5;
PURPOSE_LINE_DFF <- 0.5;
LOCK_TYPE_FIELDER <- 0;
LOCK_TYPE_KEEPER <- 1;
LOCK_TYPE_BENCH <- 2;
RS_NONE <- 0;
RS_THROWING <- 1;
RS_CORNERKICK <- 2;
RS_GOALKICK <- 3;
RS_DFREEKICK <- 4;
RS_OFREEKICK <- 5;
RS_PENALTYKICK <- 6;
CAMERA_CENTER <- 0;
CAMERA_MY_GOAL <- 1;
CAMERA_OTHER_GOAL <- 2;
CAMERA_MY_BENCH <- 3;
CAMERA_OTHER_BENCH <- 4;
TL_TYPE_A <- 1;
TL_TYPE_B <- 2;
TORNADO_GENERATE_ENABLE <- 1;
TORNADO_GENERATE_INTERVAL <- 40;
PITCHDOWN_GENERATE_ENABLE <- 1;
StandEventFlg <- [
	0,
	false
];
NOT_HERE_SANGOKU <- 1961;
NOT_HERE_KURUMADA <- 1962;
NOT_HERE_KIRINO <- 1963;
NOT_HERE_AMAGI <- 1964;
NOT_HERE_SHINSUKE <- 1965;
NOT_HERE_HAMANO <- 1966;
NOT_HERE_HAYAMI <- 1967;
NOT_HERE_TENMA <- 1968;
NOT_HERE_SHINDO <- 1969;
NOT_HERE_THURUGI <- 1970;
NOT_HERE_KURAMA <- 1971;
NOT_HERE_MIZUMORI <- 1972;
NOT_HERE_MINAMISAWA <- 1973;
NOT_HERE_KOSAKA <- 1974;
NOT_HERE_KARIYA <- 1975;
NOT_HERE_NISHIKI <- 1976;
NOT_HERE_KAGEYAMA <- 1977;
NOT_HERE_ICHINO <- 1978;
NOT_HERE_AOYAMA <- 1979;
Vecter2 <- class
{
	constructor( _x = 0, _y = 0 )
	{
		x = _x;
		y = _y;
	}

	x = 0;
	y = 0;
};
CCamMoveInfo <- class
{
	type = 0;
	pos = [
		0,
		0,
		0
	];
	ref = [
		0,
		0,
		0
	];
	param = {};
	frame = 0;
	init = false;
	follow = {};
};
CCamCtrlData <- class
{
	hcam = 0;
	frame = 0.0;
	end = false;
	now_pos = [
		0,
		0,
		0
	];
	now_ref = [
		0,
		0,
		0
	];
	prev_pos = [
		0,
		0,
		0
	];
	prev_ref = [
		0,
		0,
		0
	];
	follow = {};
	move = [];
};
sysWorkData <- {
	dbg_flag = 0
};
SPrint <- function ( _str )
{
	print("--- " + _str + "\n");
};
InitEvent <- function ( _arg_tbl )
{
	SPrint("InitEvent");
};
InitChildThread <- function ( _num )
{
	subev_ctx.c_coro_num <- 0;
	subev_ctx.c_coros <- array(_num, 0);
};
AddChildThread <- function ( _func )
{
	local tid = subev_ctx.c_coro_num;
	subev_ctx.c_coros[tid] = ::newthread(_func.bindenv(this));
	subev_ctx.c_coros[tid].call();
	subev_ctx.c_coro_num += 1;
	return tid;
};
RunChildThread <- function ()
{
	local run = false;
	local coros = subev_ctx.c_coros;

	do
	{
		run = false;

		for( local i = 0; i < subev_ctx.c_coro_num; ++i )
		{

			if (coros[i] != null)
			{
				coros[i].wakeup();

				if (coros[i].getstatus() == "suspended")
				{
					run = true;
				}
				else
				{
					coros[i] = null;
				}
			}
		}

		suspend();
	}
	while (run);

};
CallEvent <- function ( _evid )
{
	subev_ctx = {};
	subev_ctx.coros <- [
		0,
		0,
		0,
		0
	];
	subev_ctx.coro_num <- 0;
	subev_ctx.cam_ctrl <- CCamCtrlData();
	local path = "data/script/event/ev" + _evid + ".nutb";
	local script = CMND_LOAD_SCRIPT(path, "subev_ctx");

	while (CMND_WAIT_LDS(script))
	{
		suspend();
	}

	delegate this : subev_ctx;
	local coros = subev_ctx.coros;
	coros[0] = ::newthread(subev_ctx.Event.bindenv(subev_ctx));
	coros[0].call();
	subev_ctx.coro_num = 1;
	suspend();
	local run = true;
	local str_sus = "suspended";

	do
	{
		run = false;

		for( local i = 0; i < subev_ctx.coro_num; ++i )
		{

			if (coros[i])
			{
				coros[i].wakeup();

				if (coros[i].getstatus() != str_sus)
				{
					coros[i] = null;
				}
				else
				{
					run = true;
				}
			}
		}

		SYS_EVENT_STEP();
		sysCamCtrlStep(subev_ctx.cam_ctrl);
		suspend();
	}
	while (run);

	subev_ctx = {};
};
CallKiznaxEvent <- function ( _id, _hdl )
{
	subev_ctx = {};
	subev_ctx.coros <- [
		0,
		0,
		0,
		0
	];
	subev_ctx.coro_num <- 0;
	subev_ctx.id <- _id;
	subev_ctx.npc_hdl <- _hdl;
	local script = CMND_LOAD_SCRIPT("data/script/event/ev43010000.nutb", "subev_ctx");

	while (CMND_WAIT_LDS(script))
	{
		suspend();
	}

	delegate this : subev_ctx;
	local coros = subev_ctx.coros;
	coros[0] = ::newthread(subev_ctx.Event.bindenv(subev_ctx));
	coros[0].call();
	subev_ctx.coro_num = 1;
	suspend();
	local run = true;
	local str_sus = "suspended";

	do
	{
		run = false;

		for( local i = 0; i < subev_ctx.coro_num; ++i )
		{

			if (coros[i])
			{
				coros[i].wakeup();

				if (coros[i].getstatus() != str_sus)
				{
					coros[i] = null;
				}
				else
				{
					run = true;
				}
			}
		}

		suspend();
	}
	while (run);

	subev_ctx = {};
};
CallShopEvent <- function ( _id, _hdl )
{
	subev_ctx = {};
	subev_ctx.coros <- [
		0,
		0,
		0,
		0
	];
	subev_ctx.coro_num <- 0;
	subev_ctx.id <- _id;
	subev_ctx.npc_hdl <- _hdl;
	local script = CMND_LOAD_SCRIPT("data/script/event/ev43020000.nutb", "subev_ctx");

	while (CMND_WAIT_LDS(script))
	{
		suspend();
	}

	delegate this : subev_ctx;
	local coros = subev_ctx.coros;
	coros[0] = ::newthread(subev_ctx.Event.bindenv(subev_ctx));
	coros[0].call();
	subev_ctx.coro_num = 1;
	suspend();
	local run = true;
	local str_sus = "suspended";

	do
	{
		run = false;

		for( local i = 0; i < subev_ctx.coro_num; ++i )
		{

			if (coros[i])
			{
				coros[i].wakeup();

				if (coros[i].getstatus() != str_sus)
				{
					coros[i] = null;
				}
				else
				{
					run = true;
				}
			}
		}

		suspend();
	}
	while (run);

	subev_ctx = {};
};
CallMasterAvatar <- function ( _id, _hdl )
{
	subev_ctx = {};
	subev_ctx.coros <- [
		0,
		0,
		0,
		0
	];
	subev_ctx.coro_num <- 0;
	subev_ctx.id <- _id;
	subev_ctx.npc_hdl <- _hdl;
	local script = CMND_LOAD_SCRIPT("data/script/event/ev42132000.nutb", "subev_ctx");

	while (CMND_WAIT_LDS(script))
	{
		suspend();
	}

	delegate this : subev_ctx;
	local coros = subev_ctx.coros;
	coros[0] = ::newthread(subev_ctx.Event.bindenv(subev_ctx));
	coros[0].call();
	subev_ctx.coro_num = 1;
	suspend();
	local run = true;
	local str_sus = "suspended";

	do
	{
		run = false;

		for( local i = 0; i < subev_ctx.coro_num; ++i )
		{

			if (coros[i])
			{
				coros[i].wakeup();

				if (coros[i].getstatus() != str_sus)
				{
					coros[i] = null;
				}
				else
				{
					run = true;
				}
			}
		}

		suspend();
	}
	while (run);

	subev_ctx = {};
};
RunSkillScript <- function ( _wazaID, _mapID, _evolution, _production, _success, _mapReverse, _endAutoFade = true, _noTelop = false, _cmrCut = -1 )
{
	local stp_bit = CMND_GET_PAUSE_BIT();
	CMND_SET_PAUSE_BIT(stp_bit & ~OFF_RPG_CAMERA);
	CMND_SET_ENABLE(eventGoalMouseHdl, false);
	CMND_RUN_SKILL_SCRIPT(_wazaID, _mapID, _evolution, _production, _success, _mapReverse, _endAutoFade, _noTelop, _cmrCut);
	suspend();
	local hMapMV = CMND_GET_WAZA_MAP_HANDLE();

	if (hMapMV != 0)
	{
		CMND_SET_ENABLE(hMapMV, true);
	}

	CMND_SET_ENABLE(eventGoalMouseHdl, true);
	CMND_SET_PAUSE_BIT(stp_bit);
};
SetChrPrmDetailForSkillScript <- function ( _side, _index, _face, _body, _home, _keeper, _shoes_no, _glove_no, _number )
{
	CMND_SETUP_SKL_SQ_CHARA(_side, _index, 1, _face, _body, _home, _keeper, _shoes_no, _glove_no, _number);
};
SetChrPrmDetailForSkillScriptAtMatch <- function ( _side, _index, _paramID, _team = 2 )
{
	CMND_SETUP_SKL_SQ_CHARAM(_side, _index, _paramID, _team);
};
SetChrPrmDetailForSkillScriptAtMatchByIdx <- function ( _side, _index, _team, _pos_idx )
{
	CMND_SETUP_SKL_SQ_CHARAM_BY_IDX(_side, _index, _team, _pos_idx);
};
SetAvatarDetailForSkillScript <- function ( _side, _avatarID )
{
	CMND_SETUP_SKL_SQ_AVATAR(_side, 1, _avatarID);
};
RunTactics <- function ( _tacID, _aAtk, _aDef, _mapID = "" )
{
	local stp_bit = CMND_GET_PAUSE_BIT();
	CMND_SET_PAUSE_BIT(stp_bit & ~OFF_RPG_CAMERA);
	local IFLAG_END_AUTO_FADEIN_OFF = 6;
	CMND_SET_SYS_IFLAG(IFLAG_END_AUTO_FADEIN_OFF, 1);
	CMND_SETUP_RUN_TAC(_tacID, _aAtk, _aDef, 0, _mapID);
	suspend();
	CMND_SET_SYS_IFLAG(IFLAG_END_AUTO_FADEIN_OFF, 0);
	CMND_SET_PAUSE_BIT(stp_bit);
};
RunHQEvent <- function ( _sndID, _cutNum, _endWhiteFade = false )
{
	local snd = _sndID + "_<LG>";
	CMND_MAKE_CHILD_HQ_EVENT_SCENE(snd, _cutNum, _endWhiteFade);
	suspend();

	while (CMND_IS_RUN_CHILD_SCENE())
	{
		suspend();
	}

};
RadToDeg <- function ( _r )
{
	return _r * 180.0 / 3.1415927;
};
DegToRad <- function ( _r )
{
	return _r * 3.1415927 / 180.0;
};
GetRyLookAtPos <- function ( _hchr, _pos )
{
	local chpos = [
		0,
		0,
		0,
		0
	];
	CMND_GET_POSRY(_hchr, chpos);
	return RadToDeg(atan2(_pos[0] - chpos[0], _pos[2] - chpos[2]));
};
GetRyLookAtChara <- function ( _hchr, _hlook )
{
	local look = [
		0,
		0,
		0
	];
	CMND_GET_POSRY(_hlook, look);
	return GetRyLookAtPos(_hchr, look);
};
GetRpgCameraPos <- function ( ... )
{
	local hchr = CMND_GET_CHARA_HANDLE(1, true);
	local pos = array(3, 0.0);
	local ref = array(3, 0.0);
	CMND_GET_RPG_CAMERA_POS(hchr, pos, ref);
	return [
		pos[0],
		pos[1],
		pos[2],
		ref[0],
		ref[1],
		ref[2]
	];
};
CreateBustup <- function ( _mdlHdl, _name, _right = true )
{
	local hdl = CMND_CREATE_BUSTUP(_mdlHdl, _name);

	if (_right)
	{
		CMND_SET_POSRY(hdl, [
			5,
			66,
			0
		]);
	}
	else
	{
		CMND_SET_POSRY(hdl, [
			323,
			66,
			0
		]);
	}

	return hdl;
};
GetStartCameraPos <- function ()
{
	local pos = array(3, 0.0);
	local ref = array(3, 0.0);
	CMND_GET_START_CAMERA_POS(pos, ref);
	return [
		pos[0],
		pos[1],
		pos[2],
		ref[0],
		ref[1],
		ref[2]
	];
};
GetDistRotCameraPos <- function ( _ref, _dhv )
{
	local posref = [
		0,
		0,
		0,
		_ref[0],
		_ref[1],
		_ref[2]
	];
	local dist = _dhv[0];
	local rh = DegToRad(_dhv[1]);
	local rv = DegToRad(_dhv[2]);
	local hs = sin(rh);
	local hc = cos(rh);
	local vs = sin(rv);
	local vc = cos(rv);
	posref[0] = _ref[0] + dist * vc * hs;
	posref[1] = _ref[1] + dist * vs;
	posref[2] = _ref[2] + dist * vc * hc;
	return posref;
};
GetCharaDistRotCameraPos <- function ( _hchara, _dhv, _ofsy )
{
	local ref = [
		0,
		0,
		0
	];
	CMND_GET_POSRY(_hchara, ref);
	ref[1] += _ofsy;
	return GetDistRotCameraPos(ref, _dhv);
};
CalcPosRefToDistRot <- function ( _pos, _ref )
{
	local dir = [
		_pos[0] - _ref[0],
		_pos[1] - _ref[1],
		_pos[2] - _ref[2]
	];
	local dist = sqrt(dir[0] * dir[0] + dir[1] * dir[1] + dir[2] * dir[2]);

	if (dist < 99999999999999.0)
	{
		return [
			100.0,
			0.0,
			0.0
		];
	}

	dir[0] /= dist;
	dir[1] /= dist;
	dir[2] /= dist;
	local dist_xz = sqrt(dir[0] * dir[0] + dir[2] * dir[2]);
	return [
		dist,
		RadToDeg(atan2(dir[0], dir[2])),
		RadToDeg(atan2(dir[1], dist_xz))
	];
};
SetExitRpgCamera <- function ()
{
	local pos = array(3, 0.0);
	local ref = array(3, 0.0);
	local hchr = CMND_GET_CHARA_HANDLE(1, true);
	CMND_GET_RPG_CAMERA_POS(hchr, pos, ref);
	local hcam = CMND_GET_ACT_CAMERA();
	CMND_SET_CAMERA_POS(hcam, pos);
	CMND_SET_CAMERA_REF(hcam, ref);
	CMND_COPY_EXIT_CAMERA(1);
};
CamCtrlInit <- function ( _hcam )
{
	subev_ctx.cam_ctrl = CCamCtrlData();
	CamCtrlReset(_hcam);
	CamCtrlLookAtChara(_hcam, 0, 0);
};
CamCtrlReset <- function ( _hcam )
{
	local cam_ctrl = subev_ctx.cam_ctrl;
	cam_ctrl.hcam = _hcam;
	cam_ctrl.frame = 0.0;
	cam_ctrl.end = false;
	cam_ctrl.move = [];
	CMND_GET_CAMERA_POSREF(_hcam, cam_ctrl.now_pos, cam_ctrl.now_ref);
	CMND_GET_CAMERA_POSREF(_hcam, cam_ctrl.prev_pos, cam_ctrl.prev_ref);
};
CamCtrlExit <- function ()
{
	subev_ctx.cam_ctrl = CCamCtrlData();
};
IsCamCtrlMove <- function ()
{
	return !subev_ctx.cam_ctrl.end;
};
CamCtrlLookAtChara <- function ( _hcam, _hchara, _ofsy )
{
	local cam_ctrl = subev_ctx.cam_ctrl;
	cam_ctrl.follow = {
		hdl = _hchara,
		oy = _ofsy
	};
};
CamCtrlSetPosRef <- function ( _hcam, _posref )
{
	local pos = [
		_posref[0],
		_posref[1],
		_posref[2]
	];
	local ref = _posref.slice(3, 6);
	CMND_SET_CAMERA_POS(_hcam, pos);
	CMND_SET_CAMERA_REF(_hcam, ref);
	local cam_ctrl = subev_ctx.cam_ctrl;
	cam_ctrl.now_pos = clone pos;
	cam_ctrl.now_ref = clone ref;
	cam_ctrl.prev_pos = clone pos;
	cam_ctrl.prev_ref = clone ref;
};
CamCtrlMoveTo <- function ( _hcam, _mv_frame, _posref, _mv_type = 0 )
{
	CamCtrlReset(_hcam);
	local cam_ctrl = subev_ctx.cam_ctrl;
	cam_ctrl.end = false;
	local move = CCamMoveInfo();
	move.type = 0;
	move.frame = _mv_frame;
	move.init = false;
	move.follow = clone cam_ctrl.follow;
	move.pos = _posref.slice(0, 3);
	move.ref = _posref.slice(3, 6);
	move.param = {};
	cam_ctrl.move.append(move);

	if (_mv_type >= 0)
	{
		CMND_SET_MOVE_INFO_CAMERA(_hcam, move.pos, move.ref, _mv_frame, _mv_type);
	}

};
CamSettingBattlePosRef <- function ( _pos_id, _waza_scale = false )
{
	local hCam = CMND_GET_ACT_CAMERA();
	CamCtrlInit(hCam);

	if (_pos_id == CAMERA_CENTER)
	{

		if (_waza_scale == true)
		{
			CamCtrlSetPosRef(hCam, [
				ToScaleWazaMap(122.3),
				ToScaleWazaMap(29.9),
				ToScaleWazaMap(64.599998),
				ToScaleWazaMap(-19.0),
				ToScaleWazaMap(17.299999),
				ToScaleWazaMap(-35.700001)
			]);
		}
		else
		{
			CamCtrlSetPosRef(hCam, [
				122.3,
				29.9,
				64.599998,
				-19.0,
				17.299999,
				-35.700001
			]);
		}
	}
	else
	{

		if (_pos_id == CAMERA_MY_GOAL)
		{

			if (_waza_scale == true)
			{
				CamCtrlSetPosRef(hCam, [
					ToScaleWazaMap(-98.5),
					ToScaleWazaMap(151.89999),
					ToScaleWazaMap(-46.099998),
					ToScaleWazaMap(-63.5),
					ToScaleWazaMap(95.099998),
					ToScaleWazaMap(-176.0)
				]);
			}
			else
			{
				CamCtrlSetPosRef(hCam, [
					-98.5,
					151.89999,
					-46.099998,
					-63.5,
					95.099998,
					-176.0
				]);
			}
		}
		else
		{

			if (_pos_id == CAMERA_OTHER_GOAL)
			{

				if (_waza_scale == true)
				{
					CamCtrlSetPosRef(hCam, [
						ToScaleWazaMap(-98.5),
						ToScaleWazaMap(151.89999),
						ToScaleWazaMap(46.099998),
						ToScaleWazaMap(-63.5),
						ToScaleWazaMap(95.099998),
						ToScaleWazaMap(176.0)
					]);
				}
				else
				{
					CamCtrlSetPosRef(hCam, [
						-98.5,
						151.89999,
						46.099998,
						-63.5,
						95.099998,
						176.0
					]);
				}
			}
			else
			{

				if (_pos_id == CAMERA_MY_BENCH)
				{

					if (_waza_scale == true)
					{
						CamCtrlSetPosRef(hCam, [
							ToScaleWazaMap(-79.099998),
							ToScaleWazaMap(145.7),
							ToScaleWazaMap(56.700001),
							ToScaleWazaMap(32.400002),
							ToScaleWazaMap(109.9),
							ToScaleWazaMap(0.30000001)
						]);
					}
					else
					{
						CamCtrlSetPosRef(hCam, [
							-79.099998,
							145.7,
							56.700001,
							32.400002,
							109.9,
							0.30000001
						]);
					}
				}
				else
				{

					if (_pos_id == CAMERA_OTHER_BENCH)
					{

						if (_waza_scale == true)
						{
							CamCtrlSetPosRef(hCam, [
								ToScaleWazaMap(-79.099998),
								ToScaleWazaMap(145.7),
								ToScaleWazaMap(-56.700001),
								ToScaleWazaMap(32.400002),
								ToScaleWazaMap(109.9),
								ToScaleWazaMap(-0.30000001)
							]);
						}
						else
						{
							CamCtrlSetPosRef(hCam, [
								-79.099998,
								145.7,
								-56.700001,
								32.400002,
								109.9,
								-0.30000001
							]);
						}
					}
				}
			}
		}
	}

};
StartUseGoalModel <- function ( _shadow = false )
{
	local hGoal = CMND_CREATE_CHARA(3, "\x0083S\x0081[\x0083\x008b", "data/chr/option/goal01.xc", "dmy", _shadow);
	WaitLoading(hGoal);
	CMND_SET_ENABLE(hGoal, true);
	return hGoal;
};
StartUseGoalModel_Shadow <- function ()
{
	return StartUseGoalModel(true);
};
EndUseGoalModel <- function ( _goal_hdl )
{
	CMND_DELETE_CHARA(_goal_hdl);
};
sysCamCtrlStep <- function ( cam_ctrl )
{

	if (cam_ctrl.hcam == 0)
	{
		return;
	}

	local eframe = CMND_GET_ELASPED_FRAME();

	if (cam_ctrl.move.len() <= 0)
	{

		if (cam_ctrl.follow.hdl)
		{
			local chpos = [
				0,
				0,
				0
			];
			CMND_GET_POSRY(cam_ctrl.follow.hdl, chpos);
			cam_ctrl.now_ref[0] = chpos[0];
			cam_ctrl.now_ref[1] = chpos[1] + cam_ctrl.follow.oy;
			cam_ctrl.now_ref[2] = chpos[2];
		}

		CMND_SET_CAMERA_REF(cam_ctrl.hcam, cam_ctrl.now_ref);
		cam_ctrl.end = true;
		return;
	}

	local move_to = cam_ctrl.move[0];
	cam_ctrl.frame += eframe;
	local t = cam_ctrl.frame / move_to.frame;
	local follow_ref;

	if (move_to.follow.hdl)
	{
		local chpos = [
			0,
			0,
			0
		];
		CMND_GET_POSRY(move_to.follow.hdl, chpos);
		follow_ref = chpos;
		follow_ref[1] += move_to.follow.oy;
	}


	if (t > 0.99900001)
	{
		t = 1.0;
	}

	local t_1 = 1.0 - t;

	if (move_to.type == 0)
	{

		for( local i = 0; i < 3; ++i )
		{
			cam_ctrl.now_pos[i] = move_to.pos[i] * t + cam_ctrl.prev_pos[i] * t_1;

			if (follow_ref)
			{
				cam_ctrl.now_ref = clone follow_ref;
			}
			else
			{
				cam_ctrl.now_ref[i] = move_to.ref[i] * t + cam_ctrl.prev_ref[i] * t_1;
			}
		}
	}
	else
	{

		if (move_to.type == 1)
		{
			local param = move_to.param;

			if (follow_ref)
			{
				cam_ctrl.now_ref = clone follow_ref;
			}


			if (!move_to.init)
			{
				param.dhv_0 = CalcPosRefToDistRot(cam_ctrl.now_pos, cam_ctrl.now_ref);
				param.dhv_1[0] += param.dhv_0[0];
				param.dhv_1[1] += param.dhv_0[1];
				param.dhv_1[2] += param.dhv_0[2];
				move_to.init = true;
			}

			local dhv = [
				param.dhv_1[0] * t + param.dhv_0[0] * t_1,
				param.dhv_1[1] * t + param.dhv_0[1] * t_1,
				param.dhv_1[2] * t + param.dhv_0[2] * t_1
			];
			local posref = GetDistRotCameraPos(cam_ctrl.now_ref, dhv);
			cam_ctrl.now_pos[0] = posref[0];
			cam_ctrl.now_pos[1] = posref[1];
			cam_ctrl.now_pos[2] = posref[2];
		}
	}

	local posref = [
		0.0,
		0.0,
		0.0,
		0.0,
		0.0,
		0.0
	];
	CMND_GET_MOVE_INFO_CAMERA(cam_ctrl.hcam, posref);
	CMND_SET_CAMERA_POS(cam_ctrl.hcam, posref.slice(0, 3));
	CMND_SET_CAMERA_REF(cam_ctrl.hcam, posref.slice(3, 6));
	local is_mv_cmr = CMND_CHECK_MOVE_CAMERA();

	if (t > 0.99998999)
	{
		cam_ctrl.frame = 0.0;
		cam_ctrl.prev_pos = clone cam_ctrl.now_pos;
		cam_ctrl.prev_ref = clone cam_ctrl.now_ref;
		cam_ctrl.move.remove(0);

		if (cam_ctrl.move.len() <= 0)
		{

			if (!is_mv_cmr)
			{
				cam_ctrl.end = true;
			}
		}
	}

};
StopEventRun <- function ( _txt_id, _pos = [
		0,
		0,
		0
	] )
{
	local hTenmaL = CMND_GET_CHARA_HANDLE(GET_HANDLE_TYPE_CTRL_PC, true);
	local hCam = CMND_GET_ACT_CAMERA();
	CamCtrlInit(hCam);
	local TenmaProc = function () : ( hTenmaL, _pos )
	{
		WaitFrame(1);
		EvLowMdlSetLookAtPos(hTenmaL, _pos, 20);
		WaitEvLowMdlMoving(hTenmaL);
		CMND_SET_MOTION(hTenmaL, "\x0095\x00e0\x0082\x00ab\x0091O01");
		EvLowMdlMove(hTenmaL, _pos, 30);
		WaitEvLowMdlMoving(hTenmaL);
		CMND_SET_MOTION(hTenmaL, "\x0097\x00a7\x0082\x00bf01");
	};
	local CameraProc = function () : ( hCam, _pos )
	{
		local cam_pos = array(3, 0.0);
		local cam_ref = array(3, 0.0);
		CMND_GET_RPG_CAMERA_POS(hCam, cam_pos, cam_ref);
		cam_pos[0] += _pos[0];
		cam_pos[1] += _pos[1];
		cam_pos[2] += _pos[2];
		CamCtrlMoveTo(hCam, 40, [
			cam_pos[0],
			cam_pos[1],
			cam_pos[2],
			_pos[0],
			_pos[1] + 3.5,
			_pos[2]
		]);
		WaitCamCtrlMoving(hCam);
	};
	local TextProc = function () : ( _txt_id )
	{
		WaitFrame(1);
		CreateSpeech(_txt_id);
	};
	InitChildThread(3);
	AddChildThread(TenmaProc);
	AddChildThread(CameraProc);
	AddChildThread(TextProc);
	RunChildThread();
	CMND_CHR_WARP_SET(hTenmaL, true);
	CamCtrlExit();
	SetExitRpgCamera();
};
StopWarpEventRun <- function ( _txt_id, _pos = [
		0,
		0,
		0
	], _roty = 0 )
{
	local hTenmaL = CMND_GET_CHARA_HANDLE(GET_HANDLE_TYPE_CTRL_PC, true);
	local hCam = CMND_GET_ACT_CAMERA();
	CamCtrlInit(hCam);
	local TenmaProc = function () : ( hTenmaL, _roty )
	{
		WaitFrame(1);
		EvLowMdlSetRotY(hTenmaL, _roty, 30);
		WaitEvLowMdlMoving(hTenmaL);
		CMND_SET_MOTION(hTenmaL, "\x0097\x00a7\x0082\x00bf01");
	};
	local TextProc = function () : ( _txt_id )
	{
		WaitFrame(1);
		CreateSpeech(_txt_id);
	};
	InitChildThread(2);
	AddChildThread(TenmaProc);
	AddChildThread(TextProc);
	RunChildThread();
	StartBrightFade(SCREEN_A, -1.0, 30.0);
	SetCharaPosAndMotName(hTenmaL, [
		_pos[0],
		_pos[1],
		_pos[2],
		_roty
	], "\x0097\x00a7\x0082\x00bf01");
	CMND_CHR_WARP_SET(hTenmaL, true);
	CamCtrlExit();
};
WaitFrame <- function ( _frm )
{

	while (_frm > 0)
	{
		suspend();
		_frm -= CMND_GET_ELASPED_FRAME();
	}

};
WaitLoading <- function ( _hdl )
{

	while (CMND_IS_LOADING(_hdl))
	{
		suspend();
	}

};
WaitLoadingArray <- function ( _hdl_ary )
{

	foreach( i, var in _hdl_ary )
	{
		WaitLoading(var);
	}

};
WaitEvLowMdlMoving <- function ( _hdl )
{

	while (CMND_CHR_POS_VAL_IS_MOVING(_hdl))
	{
		suspend();
	}

};
WaitCamCtrlMoving <- function ( _hcam )
{

	while (IsCamCtrlMove())
	{
		suspend();
	}

};
StartTalkLock <- function ( ... )
{
	CMND_SET_GLOBAL_BIT_FLAG(1403);
	CMND_CREATE_TALK_ICON_FOR_TL();

	if (vargc > 0)
	{
		local w = array(vargc);

		for( local n = 0; n < vargc; ++n )
		{
			w[n] = vargv[n];
		}

		CMND_SET_TALK_LOCK_CHARA(w);
	}

};
EndTalkLock <- function ()
{
	CMND_SET_GLOBAL_BIT_FLAG(1403, false);
	CMND_SET_TALK_LOCK_STATE(false);
	CMND_DELETE_TALK_ICON_FOR_TL();
};
IsTalkLock <- function ()
{

	if (CMND_GET_GLOBAL_BIT_FLAG(1403) == 1)
	{
		return true;
	}

	return false;
};
StartSetupHQEventChara <- function ()
{
	CMND_SET_BASE_MOT_NO_LOAD_FLAG(true);
};
EndSetupHQEventChara <- function ()
{
	CMND_SET_BASE_MOT_NO_LOAD_FLAG(false);
};
SetDrawAndPause <- function ( _flg, _offBit = OFF_RPG_CHARA | OFF_RPG_CAMERA )
{
	local now_bit_draw = CMND_GET_DRAW_OFF_BIT();
	local now_bit_pause = CMND_GET_PAUSE_BIT();

	if (_flg)
	{
		CMND_SET_DRAW_OFF_BIT(now_bit_draw & ~_offBit);
		CMND_SET_PAUSE_BIT(now_bit_pause & ~_offBit);
	}
	else
	{
		CMND_SET_DRAW_OFF_BIT(now_bit_draw | _offBit);
		CMND_SET_PAUSE_BIT(now_bit_pause | _offBit);
	}

	suspend();
};
GetGameVersion <- function ()
{
	return CMND_GET_GAME_VERSION();
};
SetCharaPosAndMotName <- function ( _hdl, _stdPos, _motion )
{
	CMND_SET_POSRY(_hdl, _stdPos[0], _stdPos[1], _stdPos[2], _stdPos[3]);
	CMND_CHR_POS_VAL_TRG(_hdl, [
		_stdPos[0],
		_stdPos[1],
		_stdPos[2],
		_stdPos[3]
	], 1, 0);
	CMND_SET_MOTION(_hdl, _motion, 0, 0);
};
CreateCustomStandEvent <- function ( _hdl, _stdPos, _motion) {
	CMND_SET_POSRY(_hdl, _stdPos[0], _stdPos[1], _stdPos[2], _stdPos[3]);
	CMND_CHR_POS_VAL_TRG(_hdl, [
		_stdPos[0],
		_stdPos[1],
		_stdPos[2],
		_stdPos[3]
	], 1, 0);
	CMND_SET_MOTION_ID(_hdl, _motion[0], _motion[1], _motion[2], 0, 0);
};
SetHiMdlPosAndMotID <- function ( _hdl, _stdPos, _motion, _baseID = "", _ubaseID = 0 )
{
	local pos = [
		0,
		0,
		0,
		0
	];

	local pos2 = [
		0,
		0,
		0,
		0
	];

	local pos3 = [
		0,
		0,
		0,
		0
	];
	local figure = 0;
	WaitLoading(_hdl);

	if (_baseID != "")
	{
		CMND_ADD_TALK_CHARA(_hdl, format("pname_%s", _baseID));
	}


	switch(_baseID)
	{
	case "":

		if (_ubaseID != 0)
		{
			figure = CMND_GET_CHARA_FIGURE(_ubaseID);
		}
		else
		{
			figure = 4;
		}

		break;

	case "cn0013":
		CMND_SET_CHARA_SCALE(_hdl, 1.0);
		pos = [
			-5.5,
			-12.3,
			-17.0,
			30
		];
		break;

	case "cn0015":
		CMND_SET_CHARA_SCALE(_hdl, 1.0);
		pos = [
			-5.5,
			-14.0,
			-17.0,
			30
		];
		break;

	case "cn0019":
		CMND_SET_CHARA_SCALE(_hdl, 1.0);
		pos = [
			-5.5,
			-12.3,
			-17.0,
			30
		];
		break;

	case "cn0045":
		CMND_SET_CHARA_SCALE(_hdl, 1.0);
		pos = [
			-5.5,
			-12.3,
			-17.0,
			30
		];
		break;

	default:
		figure = CMND_GET_CHARA_FIGURE(_baseID);
		break;
	}


	switch(figure)
	{
	case 1:
	case 4:
	case 7:
		CMND_SET_CHARA_SCALE(_hdl, 0.89999998); //gabarits moyens
		pos = [
			-6.0,
			-11.0,
			-17.0,
			30
		];

		pos2 = [
			-6.5,
			-11.0,
			-17.0,
			30
		];

		pos3 = [
			-3.0,
			-11.0,
			-21.0,
			30
		];

		break;

	case 2:
	case 3:
		CMND_SET_CHARA_SCALE(_hdl, 0.64999998); //gros gabarits
		pos = [
			-5.0,
			-10.0,
			-17.0,
			30
		];

		pos2 = [
			-6.0,
			-10.0,
			-17.0,
			30
		];

		pos3 = [
			-3.0,
			-10.0,
			-21.0,
			30
		];

		break;

	case 5:
	case 8:
		CMND_SET_CHARA_SCALE(_hdl, 0.80000001); //gabarits petits
		pos = [
			-6.0,
			-8.0,
			-17.0,
			30
		];

		pos2 = [
			-6.5,
			-8.0,
			-17.0,
			30
		];

		pos3 = [
			-3.0,
			-9.0,
			-21.0,
			30
		];
		break;

	case 6:
		CMND_SET_CHARA_SCALE(_hdl, 0.98000002); //grands gabarits
		pos = [
			-5.5,
			-13.5,
			-17.0,
			30
		];

		pos2 = [
			-6.5,
			-13.5,
			-17.0,
			30
		];

		pos3 = [
			-3.0,
			-13.5,
			-21.0,
			30
		];
		break;
	}

	if (_stdPos == EV_CHARA_POS_RIGHT) {
		pos[0] = pos[0] * -1;
		pos[3] = pos[3] * -1;
	} else if (_stdPos == EV_CHARA_POS_DUO_LEFT) {
		pos[0] = pos2[0]; //* 0.5;
		pos[1] = pos2[1]; //* 0.9;
		pos[2] = pos2[2]; //- 4;
		pos[3] = pos2[3]; //* 0.5;
	} else if (_stdPos == EV_CHARA_POS_DUO_LEFT2) {
		pos[0] = pos3[0];
		pos[1] = pos3[1];
		pos[2] = pos3[2];
		pos[3] = pos3[3];
	} else if (_stdPos == EV_CHARA_POS_DUO_RIGHT) {
		pos[0] = pos2[0] * -1;
		pos[1] = pos2[1];
		pos[2] = pos2[2];
		pos[3] = pos2[3] * -1;
	} else if (_stdPos == EV_CHARA_POS_DUO_RIGHT2) {
		pos[0] = pos3[0] * -1;
		pos[1] = pos3[1];
		pos[2] = pos3[2];
		pos[3] = pos3[3] * -1;
	} else if (_stdPos == EV_CHARA_POS_CENTER) {
		pos[0] = 0;
		pos[3] = 0;
	}

	CMND_SET_POSRY(_hdl, pos[0], pos[1], pos[2], pos[3]);
	CMND_SET_MOTION_ID(_hdl, _motion[0], _motion[1], _motion[2], 0, 0);
};
CreateEvLowMdlForNumber <- function ( _charaName, _face, _body, _home = true, _keeper = false, _ev = false, _mem = DEV_MEM_NAME_EVENT, _no_bustup = false )
{
	local shoes_no = _body;
	local glove_no = 0;

	if (_keeper)
	{
		glove_no = _body;
	}

	local evc_hdl = CMND_CREATE_CHARA(4, _charaName, "dmmy", _face, _body, false, _home, _keeper, shoes_no, glove_no, _ev, false, _mem);

	if (!_no_bustup)
	{
		CreateBustup(evc_hdl, _charaName + "\x008a\x00e7");
	}

	return evc_hdl;
};
CreateEvLowMdlForNumberNoBustup <- function ( _charaName, _face, _body, _home = true, _keeper = false, _ev = false, _mem = DEV_MEM_NAME_EVENT )
{
	return CreateEvLowMdlForNumber(_charaName, _face, _body, _home, _keeper, _ev, _mem, true);
};
CreateEvLowMdlForCharaNo_NPCOnly <- function ( _charaName, _npc_no, _no_bustup = false )
{
	local evc_hdl = CMND_CREATE_CHARA(5, _charaName, "dmmy", _npc_no, false, false, false, DEV_MEM_NAME_EVENT);

	if (!_no_bustup)
	{
		CreateBustup(evc_hdl, _charaName + "\x008a\x00e7");
	}

	return evc_hdl;
};
CreateEvLowMdlForCharaNo_NPCOnlyNoBustup <- function ( _charaName, _npc_no )
{
	return CreateEvLowMdlForCharaNo_NPCOnly(_charaName, _npc_no, true);
};
ResetEvLowMdlForCharaPlayer <- function ( _body )
{
	local hPly = CMND_GET_CHARA_HANDLE(GET_HANDLE_TYPE_CTRL_PC, true);
	CMND_DELETE_CHARA(hPly);
	CMND_CREATE_MANIP_CHARA(0, _body);
	return CMND_GET_CHARA_HANDLE(GET_HANDLE_TYPE_CTRL_PC);
};
CreateEvLowMdlForCharaNo_Animal <- function ( _charaName, _npc_no, _no_bustup = false, _shadow = false )
{
	local evc_hdl = CMND_CREATE_CHARA(3, _charaName, format("data/chr/model/rpg/npc/ca%04dm.xc", _npc_no), "dmy", _shadow);

	if (!_no_bustup)
	{
		CMND_CREATE_BUSTUP(evc_hdl, _charaName + "\x008a\x00e7", true, _npc_no);
	}

	return evc_hdl;
};
CreateEvLowMdlForCharaNo_AnimalNoBustup <- function ( _charaName, _npc_no )
{
	return CreateEvLowMdlForCharaNo_Animal(_charaName, _npc_no, true);
};
CreateEvLowMdlForCharaNo_Animal_Shadow <- function ( _charaName, _npc_no, _no_bustup = false )
{
	return CreateEvLowMdlForCharaNo_Animal(_charaName, _npc_no, _no_bustup, true);
};
CreateEvLowMdlForCharaNo_AnimalNoBustup_Shadow <- function ( _charaName, _npc_no )
{
	return CreateEvLowMdlForCharaNo_Animal(_charaName, _npc_no, true, true);
};
CreateEvLowMdlBall <- function ( _ballName, _shadow = false )
{
	local hBall = CMND_CREATE_CHARA(3, _ballName, "data/chr/model/itm/ev_bal01.xc", "dmy", _shadow);
	return hBall;
};
CreateEvLowMdlBall_Shadow <- function ( _ballName )
{
	return CreateEvLowMdlBall(_ballName, true);
};
CreateEvLowMdlForEventChrID <- function ( _charaName, _id, _base = false, _mem = DEV_MEM_NAME_EVENT )
{
	local evc_hdl = CMND_CREATE_CHARA(8, _charaName, _id, "dmy", false, _base, _mem);
	return evc_hdl;
};
CreateEvHiMdlForNumber <- function ( _charaName, _face, _body, _home = true, _keeper = false, _talk = true, _no_base = false, _mem = DEV_MEM_NAME_EVENT, _uniform_no = 0 )
{
	local str = "dmy";

	if (_talk)
	{
		str = "Talk";
	}

	local shoes_no = _body;
	local glove_no = 0;
	local uniform_no = _uniform_no;

	if (_keeper)
	{
		glove_no = _body;
	}

	local evc_hdl = CMND_CREATE_CHARA(4, _charaName, str, _face, _body, true, _home, _keeper, shoes_no, glove_no, false, _no_base, _mem, _uniform_no);
	return evc_hdl;
};
CreateEvHiMdlForCharaNo_NPCOnly <- function ( _charaName, _npc_no, _talk = true, _no_base = false, _mem = DEV_MEM_NAME_EVENT )
{
	local str = "dmy";

	if (_talk)
	{
		str = "Talk";
	}

	local evc_hdl = CMND_CREATE_CHARA(5, _charaName, str, _npc_no, true, false, _no_base, _mem);
	return evc_hdl;
};
CreateEvHiMdlForManipChara <- function ( _charaName )
{
	local evc_hdl = CMND_CREATE_CHARA(0, _charaName, "Talk", true, false);
	return evc_hdl;
};
CreateEvHiMdlForNPCID <- function ( _charaName, _npc_id, _talk = true, _no_base = false, _mem = DEV_MEM_NAME_EVENT )
{
	local str = "dmy";

	if (_talk)
	{
		str = "Talk";
	}

	local evc_hdl = CMND_CREATE_CHARA(1, _charaName, str, _npc_id, true, false, _no_base, _mem);
	return evc_hdl;
};
CreateEvHiMdlForNPCID_Animal <- function ( _charaName, _npc_id, _talk = true )
{
	local str = "dmy";

	if (_talk)
	{
		str = "Talk";
	}

	local evc_hdl = CMND_CREATE_CHARA(1, _charaName, str, _npc_id, true, false, false, DEV_MEM_NAME_EVENT);
	return evc_hdl;
};
CreateImage <- function ( _imgName, _fileName, _pos = [
		200,
		120,
		0,
		0
	] )
{
	local hImg = CMND_LOAD_IMAGE(_imgName, "data/tutorial/" + _fileName + ".xa", 1, _fileName);
	CMND_SET_POSRY(hImg, _pos);
	return hImg;
};
CreateImageEx <- function ( _imgName, _fileName, _anmName, _pos = [
		200,
		120,
		0,
		0
	] )
{
	local hImg = CMND_LOAD_IMAGE(_imgName, "data/tutorial/" + _fileName + ".xa", 1, _anmName);
	CMND_SET_POSRY(hImg, _pos);
	return hImg;
};
QuickTurn <- function ( _main_hdl, _npc_hdl, _main_rot_flg = true, _npc_rot_flg = true, _ev_step = false )
{
	local mot_name = CMND_GET_MOTION_NAME(_npc_hdl);

	if (_main_rot_flg)
	{
		CMND_CHR_TURN_NORMAL_TALK(_main_hdl, _npc_hdl, 0.0, 15.0, true);
	}


	if (_npc_rot_flg)
	{
		CMND_CHR_TURN_NORMAL_TALK(_npc_hdl, _main_hdl, 0.0, 15.0, true);
	}


	if (CMND_CHR_POS_VAL_IS_MOVING(_main_hdl) || CMND_CHR_POS_VAL_IS_MOVING(_npc_hdl))
	{

		while (true)
		{
			local loop_ctrl = CMND_CHR_POS_VAL_IS_MOVING(_main_hdl);
			local loop_npc = CMND_CHR_POS_VAL_IS_MOVING(_npc_hdl);

			if (!loop_ctrl)
			{
				if (_main_rot_flg)
				{
					CMND_SET_MOTION(_main_hdl, "\x0097\x00a7\x0082\x00bf01");
				}
			}


			if (!loop_npc)
			{
				if (_npc_rot_flg)
				{
					CMND_SET_MOTION(_npc_hdl, mot_name);
				}
			}


			if (!loop_ctrl && !loop_npc)
			{
				break;
			}


			if (_ev_step)
			{
				SYS_EVENT_STEP();
			}

			suspend();
		}

		WaitFrame(30);
	}
	else
	{

		if (_main_rot_flg)
		{
			CMND_SET_MOTION(_main_hdl, "\x0097\x00a7\x0082\x00bf01");
		}


		if (_npc_rot_flg)
		{
			CMND_SET_MOTION(_npc_hdl, mot_name);
		}
	}

};
StandEventRun <- function ( _talk_id, _main_hdlL, _main_hdl, _main_pos, _main_mot, _main_base_id, _npc_hdlL, _npc_hdl, _npc_pos, _npc_mot, _npc_base_id, _main_rot = -1, _npc_rot = -1 )
{

	if (_npc_hdlL > 0)
	{

		if (_main_rot >= 0 && _npc_rot >= 0)
		{
			CMND_CHR_TURN_AUTO_TRG(_main_hdlL, _npc_hdlL, 0, _main_rot);
			CMND_CHR_TURN_AUTO_TRG(_npc_hdlL, _main_hdlL, 0, _npc_rot);
			suspend();

			while (CMND_CHR_POS_VAL_IS_MOVING(_main_hdlL))
			{
				suspend();
			}


			while (CMND_CHR_POS_VAL_IS_MOVING(_npc_hdlL))
			{
				suspend();
			}
		}
		else
		{
			local is_turn = CMND_TALK_START(_npc_hdlL);
			QuickTurn(_main_hdlL, _npc_hdlL, true, is_turn);
		}
	}

	StartStandEvent();
	SetHiMdlPosAndMotID(_main_hdl, _main_pos, _main_mot, _main_base_id);
	SetHiMdlPosAndMotID(_npc_hdl, _npc_pos, _npc_mot, _npc_base_id);
	StandEventCharaFadeWait([
		_main_hdl,
		_npc_hdl
	], 1.0);
	CreateSpeech(_talk_id);
	StandEventCharaFadeWait([
		_main_hdl,
		_npc_hdl
	], 0.0);
	EndStandEvent();
};
StartStandEvent <- function ( _frame = 10 )
{

	if (StandEventFlg[1])
	{
		print("\x0082\x00b7\x0082\x00c5\x0082\x00c9\x0097\x00a7\x0082\x00bf\x008aG\x008c\x0080\x0082\x00aa\x008aJ\x008en\x0082\x00b3\x0082\x00ea\x0082\x00c4\x0082\x00a2\x0082\x00dc\x0082\x00b7\x0081B\n");
		return;
	}

	local hCam = CMND_GET_ACT_CAMERA();
	EV_TALK_DP_LVL_TMP = CMND_GET_CAMERA_PARAM(hCam, "DepthLevel");
	CMND_DEPTHLEVEL_FADE(hCam, EV_TALK_DP_LVL, _frame);
	CMND_DEPTHRANGE_FADE(hCam, 1.0, 1.5, _frame);
	CMND_BOKE_CREATE(0.89999998, 7.0);
	WaitFrame(_frame);
	StandEventFlg[0] = CMND_GET_PAUSE_BIT();
	local off_bit = OFF_RPG_CHARA | OFF_RPG_MAP | OFF_RPG_CAMERA;
	CMND_SET_PAUSE_BIT(StandEventFlg[0] | off_bit);
	StandEventFlg[1] = true;
};
StandEventCharaFade <- function ( _hdl, _alpha, _frm = 10 )
{

	if (_alpha > 0.0)
	{
		CMND_SET_ALPHA(_hdl, 0.0);
		CMND_SET_ENABLE(_hdl, true);
		CMND_SET_ALPHA(_hdl, 0.0, _alpha, _frm);
	}
	else
	{
		CMND_SET_ALPHA(_hdl, 1.0, _alpha, _frm);
		CMND_SET_ENABLE(_hdl, false);
	}

};
StandEventCharaFadeWait <- function ( _hdl_ary, _alpha, _frm = 10 )
{

	if (_alpha > 0.0)
	{
		CMND_SET_ALPHA(_hdl_ary, 0.0);
		CMND_SET_ENABLE(_hdl_ary, true);
		CMND_SET_ALPHA(_hdl_ary, 0.0, _alpha, _frm);
		WaitFrame(_frm);
	}
	else
	{
		CMND_SET_ALPHA(_hdl_ary, 1.0, _alpha, _frm);
		WaitFrame(_frm);
		CMND_SET_ENABLE(_hdl_ary, false);
	}

};
EndStandEvent <- function ( _frm = 10 )
{

	if (!StandEventFlg[1])
	{
		print("\x0097\x00a7\x0082\x00bf\x008aG\x008c\x0080\x0082\x00aa\x0082\x00cd\x0082\x00b6\x0082\x00dc\x0082\x00c1\x0082\x00c4\x0082\x00a2\x0082\x00dc\x0082\x00b9\x0082\x00f1\n");
		return;
	}

	local hCam = CMND_GET_ACT_CAMERA();
	CMND_DEPTHLEVEL_FADE(hCam, EV_TALK_DP_LVL_TMP, _frm);
	CMND_DEPTHRANGE_FADE(hCam, 1.5, 1.0, _frm);
	CMND_BOKE_DELETE(0.0, 7.0);
	WaitFrame(_frm);
	CMND_SET_PAUSE_BIT(StandEventFlg[0]);
	StandEventFlg[1] = false;
	CMND_RESET_TALK_CHARA();
};
EvLowMdlMove <- function ( _hdl, _mvPos, _frame )
{
	CMND_CHR_POS_VAL_TRG(_hdl, [
		_mvPos[0],
		_mvPos[1],
		_mvPos[2]
	], _frame, 0);
};
EvLowMdlRunWalk <- function ( _hdl, _mvPos, _speed )
{
	CMND_SET_MOTION(_hdl, _speed[1]);
	CMND_CHR_POS_VAL_TRG(_hdl, [
		_mvPos[0],
		_mvPos[1],
		_mvPos[2]
	], 999, 0, _speed[0]);
};
EvLowMdlSetRotY <- function ( _hdl, _rotY, _frame )
{
	CMND_CHR_TURN_TRG(_hdl, 0, _rotY, _frame, 1);
};
EvLowMdlSetPath3 <- function ( _hdl, _spd, _trg, _pnt1, _pnt2, _pnt3 )
{
	CMND_CHR_PATH_SETUP(_hdl, _spd, _trg, _pnt1, _pnt2, _pnt3);
};
EvLowMdlSetPath4 <- function ( _hdl, _spd, _trg, _pnt1, _pnt2, _pnt3, _pnt4 )
{
	CMND_CHR_PATH_SETUP(_hdl, _spd, _trg, _pnt1, _pnt2, _pnt3, _pnt4);
};
EvLowMdlSetPath5 <- function ( _hdl, _spd, _trg, _pnt1, _pnt2, _pnt3, _pnt4, _pnt5 )
{
	CMND_CHR_PATH_SETUP(_hdl, _spd, _trg, _pnt1, _pnt2, _pnt3, _pnt4, _pnt5);
};
EvLowMdlSetPath6 <- function ( _hdl, _spd, _trg, _pnt1, _pnt2, _pnt3, _pnt4, _pnt5, _pnt6 )
{
	CMND_CHR_PATH_SETUP(_hdl, _spd, _trg, _pnt1, _pnt2, _pnt3, _pnt4, _pnt5, _pnt6);
};
EvLowMdlSetPath7 <- function ( _hdl, _spd, _trg, _pnt1, _pnt2, _pnt3, _pnt4, _pnt5, _pnt6, _pnt7 )
{
	CMND_CHR_PATH_SETUP(_hdl, _spd, _trg, _pnt1, _pnt2, _pnt3, _pnt4, _pnt5, _pnt6, _pnt7);
};
EvLowMdlSetPath8 <- function ( _hdl, _spd, _trg, _pnt1, _pnt2, _pnt3, _pnt4, _pnt5, _pnt6, _pnt7, _pnt8 )
{
	CMND_CHR_PATH_SETUP(_hdl, _spd, _trg, _pnt1, _pnt2, _pnt3, _pnt4, _pnt5, _pnt6, _pnt7, _pnt8);
};
EvLowMdlSetLookAtPos <- function ( _hdl, _pos, _frame )
{
	CMND_CHR_TURN_TRG(_hdl, 0, GetRyLookAtPos(_hdl, [
		_pos[0],
		_pos[1],
		_pos[2]
	]), _frame, 1);
};
EvLowMdlSetLookAtChara <- function ( _hdl, _targetHdl, _frame )
{
	CMND_CHR_TURN_TRG(_hdl, _targetHdl, 0, _frame, 1);
};
EvLowMdlSetLookAtChara_Head <- function ( _hdl, _tHdl )
{
	local pos = [
		0,
		0,
		0,
		0
	];
	CMND_GET_POSRY(_tHdl, pos);
	CMND_SET_LOOK_AT(_hdl, 2, pos[0], pos[1], pos[2]);
};
AddParty <- function ( _paramID, _ptLock, _avatarEnable, _avatarLock, _lv = -1 )
{
	local hdl = CMND_ADD_PARTY(_paramID);

	if (hdl > 0)
	{
		CMND_SET_PT_LOCK_FLAG(hdl, _ptLock);
		CMND_SET_AVATAR_ENABLE(hdl, _avatarEnable);
		CMND_SET_AVATAR_LOCK_FLAG(hdl, _avatarLock);

		if (_lv > 0)
		{
			CMND_SET_LV(hdl, _lv);
		}
	}

};
AddParty_MessageEx <- function ( _add_num, _aParamID, _aPtLock, _aAvatarEnable, _aAvatarLock, _aLv, _fade, _wait, _jingle, _index, _event )
{
	local hBGM = CMND_SND_GET_BGM_SNDID();

	if (0 <= _fade)
	{
		CMND_SND_STOP(hBGM, _fade);
	}


	if (0 <= _fade)
	{
		while (CMND_SND_IS_PLAYING(hBGM))
		{
			suspend();
		}
	}

	WaitFrame(_wait);

	for( local idx = 0; idx < _add_num; ++idx )
	{
		local hJingle = CMND_SND_OPEN_EVENT(_jingle);

		while (CMND_SND_IS_LOADING(hJingle))
		{
			suspend();
		}

		CMND_SND_PLAY(hJingle);
		CMND_MESSAGE_REPLACE_CHARA(0, CMND_GET_HASH(_aParamID[idx]), true);
		CreateSpeech(_event);
		AddParty(_aParamID[idx], _aPtLock[idx], _aAvatarEnable[idx], _aAvatarLock[idx], _aLv[idx]);

		while (CMND_SND_IS_PLAYING(hJingle))
		{
			suspend();
		}
	}


	if (0 <= _fade)
	{
		CMND_SND_PLAY(hBGM, 1.0, _fade);
	}

};
AddParty_Message <- function ( _paramID, _ptLock, _avatarEnable, _avatarLock, _lv = -1 )
{
	AddParty_MessageEx(1, [
		_paramID
	], [
		_ptLock
	], [
		_avatarEnable
	], [
		_avatarLock
	], [
		_lv
	], 30, 30, "J_08", 0, "sysmes-add_party");
};
AddParty_Message_Back <- function ( _paramID, _ptLock, _avatarEnable, _avatarLock, _lv = -1 )
{
	AddParty_MessageEx(1, [
		_paramID
	], [
		_ptLock
	], [
		_avatarEnable
	], [
		_avatarLock
	], [
		_lv
	], 30, 30, "J_08", 0, "sysmes-back_party");
};
AddParty_Message_NoFadeBGM <- function ( _paramID, _ptLock, _avatarEnable, _avatarLock, _lv = -1 )
{
	AddParty_MessageEx(1, [
		_paramID
	], [
		_ptLock
	], [
		_avatarEnable
	], [
		_avatarLock
	], [
		_lv
	], -1, -1, "J_08", 0, "sysmes-add_party");
};
AddParty_Message_NoFadeBGM_Back <- function ( _paramID, _ptLock, _avatarEnable, _avatarLock, _lv = -1 )
{
	AddParty_MessageEx(1, [
		_paramID
	], [
		_ptLock
	], [
		_avatarEnable
	], [
		_avatarLock
	], [
		_lv
	], -1, -1, "J_08", 0, "sysmes-back_party");
};
AddParty_Important_Message <- function ( _paramID, _ptLock, _avatarEnable, _avatarLock, _lv = -1 )
{
	AddParty_MessageEx(1, [
		_paramID
	], [
		_ptLock
	], [
		_avatarEnable
	], [
		_avatarLock
	], [
		_lv
	], 30, 30, "J_07", 0, "sysmes-add_party");
};
AddParty_Important_Message_Back <- function ( _paramID, _ptLock, _avatarEnable, _avatarLock, _lv = -1 )
{
	AddParty_MessageEx(1, [
		_paramID
	], [
		_ptLock
	], [
		_avatarEnable
	], [
		_avatarLock
	], [
		_lv
	], 30, 30, "J_07", 0, "sysmes-back_party");
};
AddParty_Important_Message_NoFadeBGM <- function ( _paramID, _ptLock, _avatarEnable, _avatarLock, _lv = -1 )
{
	AddParty_MessageEx(1, [
		_paramID
	], [
		_ptLock
	], [
		_avatarEnable
	], [
		_avatarLock
	], [
		_lv
	], -1, -1, "J_07", 0, "sysmes-add_party");
};
AddParty_Important_Message_NoFadeBGM_Back <- function ( _paramID, _ptLock, _avatarEnable, _avatarLock, _lv = -1 )
{
	AddParty_MessageEx(1, [
		_paramID
	], [
		_ptLock
	], [
		_avatarEnable
	], [
		_avatarLock
	], [
		_lv
	], -1, -1, "J_07", 0, "sysmes-back_party");
};
AddPartyNum_Message <- function ( _add_num, _aParamID, _aPtLock, _aAvatarEnable, _aAvatarLock, _aLv )
{
	AddParty_MessageEx(_add_num, _aParamID, _aPtLock, _aAvatarEnable, _aAvatarLock, _aLv, 30, 30, "J_08", 0, "sysmes-add_party");
};
AddPartyNum_Message_Back <- function ( _add_num, _aParamID, _aPtLock, _aAvatarEnable, _aAvatarLock, _aLv )
{
	AddParty_MessageEx(_add_num, _aParamID, _aPtLock, _aAvatarEnable, _aAvatarLock, _aLv, 30, 30, "J_08", 0, "sysmes-back_party");
};
AddPartyNum_Message_NoFadeBGM <- function ( _add_num, _aParamID, _aPtLock, _aAvatarEnable, _aAvatarLock, _aLv )
{
	AddParty_MessageEx(_add_num, _aParamID, _aPtLock, _aAvatarEnable, _aAvatarLock, _aLv, -1, -1, "J_08", 0, "sysmes-add_party");
};
AddPartyNum_Message_NoFadeBGM_Back <- function ( _add_num, _aParamID, _aPtLock, _aAvatarEnable, _aAvatarLock, _aLv )
{
	AddParty_MessageEx(_add_num, _aParamID, _aPtLock, _aAvatarEnable, _aAvatarLock, _aLv, -1, -1, "J_08", 0, "sysmes-back_party");
};
AddPartyNum_Important_Message <- function ( _add_num, _aParamID, _aPtLock, _aAvatarEnable, _aAvatarLock, _aLv )
{
	AddParty_MessageEx(_add_num, _aParamID, _aPtLock, _aAvatarEnable, _aAvatarLock, _aLv, 30, 30, "J_07", 0, "sysmes-add_party");
};
AddPartyNum_Important_Message_Back <- function ( _add_num, _aParamID, _aPtLock, _aAvatarEnable, _aAvatarLock, _aLv )
{
	AddParty_MessageEx(_add_num, _aParamID, _aPtLock, _aAvatarEnable, _aAvatarLock, _aLv, 30, 30, "J_07", 0, "sysmes-back_party");
};
AddPartyNum_Important_Message_NoFadeBGM <- function ( _add_num, _aParamID, _aPtLock, _aAvatarEnable, _aAvatarLock, _aLv )
{
	AddParty_MessageEx(_add_num, _aParamID, _aPtLock, _aAvatarEnable, _aAvatarLock, _aLv, -1, -1, "J_07", 0, "sysmes-add_party");
};
AddPartyNum_Important_Message_NoFadeBGM_Back <- function ( _add_num, _aParamID, _aPtLock, _aAvatarEnable, _aAvatarLock, _aLv )
{
	AddParty_MessageEx(_add_num, _aParamID, _aPtLock, _aAvatarEnable, _aAvatarLock, _aLv, -1, -1, "J_07", 0, "sysmes-back_party");
};
RemovePartyCmnd <- function ( _paramID, _flg_st_reset, _flg_pt_lock )
{
	CMND_REMOVE_PARTY(_paramID, _flg_st_reset, _flg_pt_lock);
};
RemoveParty <- function ( _paramID, _flg_st_reset )
{
	RemovePartyCmnd(_paramID, _flg_st_reset, !_flg_st_reset);
};
RemoveParty_MessageEx <- function ( _rmv_num, _aParamID, _aStReset, _fade, _wait, _jingle, _index, _event, _not_pt_lock = false )
{
	local hBGM = CMND_SND_GET_BGM_SNDID();

	if (0 <= _fade)
	{
		CMND_SND_STOP(hBGM, _fade);
	}


	if (0 <= _fade)
	{
		while (CMND_SND_IS_PLAYING(hBGM))
		{
			suspend();
		}
	}

	WaitFrame(_wait);

	for( local idx = 0; idx < _rmv_num; ++idx )
	{
		local hJingle = CMND_SND_OPEN_SYS_SE(_jingle);

		if (hJingle != 0)
		{
			while (CMND_SND_IS_LOADING(hJingle))
			{
				suspend();
			}
		}


		if (hJingle != 0)
		{
			CMND_SND_PLAY(hJingle);
		}

		CMND_MESSAGE_REPLACE_CHARA(0, CMND_GET_HASH(_aParamID[idx]), true);
		CreateSpeech(_event);

		if (_not_pt_lock)
		{
			RemovePartyCmnd(_aParamID[idx], _aStReset[idx], false);
		}
		else
		{
			RemoveParty(_aParamID[idx], _aStReset[idx]);
		}


		if (hJingle != 0)
		{
			while (CMND_SND_IS_PLAYING(hJingle))
			{
				suspend();
			}
		}
	}


	if (0 <= _fade)
	{
		CMND_SND_PLAY(hBGM, 1.0, _fade);
		WaitFrame(_fade);
	}

};
RemoveParty_Message <- function ( _paramID, _flg_st_reset, _not_pt_lock = false )
{
	RemoveParty_MessageEx(1, [
		_paramID
	], [
		_flg_st_reset
	], 30, 45, 21, 0, "sysmes-remove_party", _not_pt_lock);
};
RemoveParty_Message_NoFadeBGM <- function ( _paramID, _flg_st_reset, _not_pt_lock = false )
{
	RemoveParty_MessageEx(1, [
		_paramID
	], [
		_flg_st_reset
	], 0, 0, 21, 0, "sysmes-remove_party", _not_pt_lock);
};
RemovePartyNum_Message <- function ( _rmv_num, _aParamID, _aStReset, _not_pt_lock = false )
{
	RemoveParty_MessageEx(_rmv_num, _aParamID, _aStReset, 30, 45, 21, 0, "sysmes-remove_party", _not_pt_lock);
};
RemovePartyNum_Message_NoFadeBGM <- function ( _rmv_num, _aParamID, _aStReset, _not_pt_lock = false )
{
	RemoveParty_MessageEx(_rmv_num, _aParamID, _aStReset, 0, 0, 21, 0, "sysmes-remove_party", _not_pt_lock);
};
MoveTalkChara <- function ( _hdl, _start, _end, _frame )
{
	local x = (_end[0] - _start[0]) / _frame;
	local y = (_end[1] - _start[1]) / _frame;
	local z = (_end[2] - _start[2]) / _frame;
	local r = (_end[3] - _start[3]) / _frame;
	local gx = _start[0] + x;
	local gy = _start[1] + y;
	local gz = _start[2] + z;
	local gr = _start[3] + r;

	for( local n = 1; n <= _frame; n++ )
	{

		if (x < 0)
		{
			if (gx < _end[0])
			{
				gx = _end[0];
			}
		}
		else
		{

			if (gx > _end[0])
			{
				gx = _end[0];
			}
		}


		if (y < 0)
		{
			if (gy < _end[1])
			{
				gy = _end[1];
			}
		}
		else
		{

			if (gy > _end[1])
			{
				gy = _end[1];
			}
		}


		if (z < 0)
		{
			if (gz < _end[2])
			{
				gz = _end[2];
			}
		}
		else
		{

			if (gz > _end[2])
			{
				gz = _end[2];
			}
		}


		if (r < 0)
		{
			if (gr < _end[3])
			{
				gz = _end[3];
			}
		}
		else
		{

			if (gr > _end[3])
			{
				gz = _end[3];
			}
		}

		CMND_SET_POSRY(_hdl, gx, gy, gz, gr);
		gx += x;
		gy += y;
		gz += z;
		gr += r;
		suspend();
	}

};
ReserveMapJump <- function ( mapID, pos, bgmOff = false )
{
	CMND_RESERVE_MAP_JUMP(mapID, pos, bgmOff);
};
ReserveEvent <- function ( eventID, overwrite = false )
{
	CMND_RESERVE_EVENT("STD", eventID, overwrite);
};
OutlineEffect <- function ( _subPhase, _isMapJump = true, _bgm_fade_off = false )
{
	local bright = CMND_BRIGHT_GET(SCREEN_A);

	if (bright > -1.0)
	{
		StartBrightFade(SCREEN_AB, -1.0, EV_FADE_SLOW);
	}

	SetGameSubPhase(_subPhase, false);
	ShowStoryChart();
	CMND_BRIGHT_SWAP(SCREEN_A, true, true);
	PurposeEffect("J_10", _bgm_fade_off);

	if (!_isMapJump && bright == 0.0)
	{
		StartBrightFade(SCREEN_AB, 0.0, EV_FADE_SLOW);
	}

};
PurposeEffect <- function ( _jng = "J_10", _bgm_fade_off = false )
{
	local mapSndID = CMND_SND_GET_BGM_SNDID();
	CMND_SND_STOP(mapSndID, 10);
	local hSndJng = CMND_SND_OPEN_EVENT(_jng);

	while (CMND_SND_IS_LOADING(hSndJng))
	{
		suspend();
	}

	CMND_SND_PLAY(hSndJng);
	CMND_SET_PURPOSE_STATE(true);
	WaitFrame(20);
	CMND_SET_PURPOSE_STATE(false);
	WaitFrame(20);
	CMND_SET_PURPOSE_STATE(true);
	WaitFrame(20);
	CMND_SET_PURPOSE_STATE(false);
	WaitFrame(20);
	CMND_SET_PURPOSE_STATE(true);

	while (CMND_SND_IS_PLAYING(hSndJng))
	{
		suspend();
	}

	CMND_SND_CLOSE(hSndJng);

	if (!_bgm_fade_off)
	{
		CMND_SND_PLAY(mapSndID, 1.0, 10);
	}

};
SetGameSubPhase <- function ( _subPhase, _ppsEffFlag, _fade_out = 15.0, _fade_in = 15.0, _scr = SCREEN_AB, _jng = "J_10", _bgm_fade_off = false )
{

	if (_ppsEffFlag)
	{
		CMND_BRIGHT_SWAP(SCREEN_A, true, true);
	}

	local bright = CMND_BRIGHT_GET(SCREEN_A);

	if (bright > -1.0)
	{

		if (_ppsEffFlag)
		{
			CMND_MAP_EFFECT_FADE(0.0, _fade_out);
		}

		StartBrightFade(_scr, -1.0, _fade_out);
	}
	else
	{
		CMND_MAP_EFFECT_FADE(0.0, 0.0);
	}

	CMND_NPC_REPLACE();
	CMND_SET_GAME_SUB_PHASE(_subPhase);
	local hdlPpsMes = CMND_UPDATE_PURPOSE();

	while (CMND_IS_LOADING(hdlPpsMes))
	{
		suspend();
	}


	if (_ppsEffFlag)
	{
		PurposeEffect(_jng, _bgm_fade_off);
	}

	Inatter_Check();

	while (CMND_IS_NPC_REPLACING())
	{
		suspend();
	}


	if (bright == 0.0 && _fade_in >= 0.0)
	{

		if (_ppsEffFlag)
		{
			CMND_MAP_EFFECT_FADE(1.0, _fade_in);
		}

		StartBrightFade(_scr, 0.0, _fade_in);
	}

};
SetGameSubPhase_Serious <- function ( _subPhase, _ppsEffFlag, _fade_out = 15.0, _fade_in = 15.0, _scr = SCREEN_AB )
{
	SetGameSubPhase(_subPhase, _ppsEffFlag, _fade_out, _fade_in, _scr, "J_18");
};
Inatter_Check <- function ()
{
	CMND_INATTER_BGLOADING();

	while (CMND_INATTER_IS_LOADING())
	{
		suspend();
	}

	CMND_INATTER_CHECK_ADD();
};
EncountEffect <- function ()
{
	local hSnd = CMND_SND_OPEN_EVENT("str_004");
	local hEffMdl = CMND_CREATE_CHARA(7, "EncountEffectMdl", "data/effect/ega0012.xc", "Effect");
	local mapSndID = CMND_SND_GET_BGM_SNDID();

	while (CMND_IS_LOADING(hEffMdl))
	{
		suspend();
	}


	while (CMND_SND_IS_LOADING(hSnd))
	{
		suspend();
	}

	CMND_SET_ENABLE(hEffMdl, 1);
	CMND_SND_CLOSE(mapSndID, 10);
	CMND_SND_PLAY(hSnd);
	CMND_SET_MOTION(hEffMdl, "01", 3, 0);

	while (!CMND_CHR_MTN_IS_END(hEffMdl))
	{
		suspend();
	}

	StartWhiteFadeOut(SCREEN_A, 0.0);
	StartBrightFade(SCREEN_AB, -1.0, 15.0);
	StartWhiteFadeIn(SCREEN_A, 0.0);
	CMND_DELETE_CHARA(hEffMdl);
};
BtnImageNext <- function ()
{

	while (true)
	{
		suspend();

		if (CMND_KEY_INPUT("A", "Down") || CMND_KEY_INPUT("B", "Down") || CMND_KEY_INPUT("TOUCH", "TouchS"))
		{
			return true;
			break;
		}
	}

};
ShowTutorialEx <- function ( _imgFileName, _strm, _decide )
{
	local file_path = "data/tutorial/" + _imgFileName + "_<LG>.xa";
	local hAnm = CMND_LOAD_IMAGE("nextAnm", "data/win_<LG>.xa", 1, 1);
	local imgTTHdl = CMND_LOAD_IMAGE("imgTT", file_path, 1, _imgFileName);

	while (CMND_IS_LOADING(imgTTHdl))
	{
		suspend();
	}

	CMND_SET_POSRY(imgTTHdl, [
		416,
		0,
		0,
		0
	]);
	CMND_SET_ENABLE(imgTTHdl, true);
	local hSnd = CMND_SND_OPEN_EVENT(_strm);

	while (CMND_SND_IS_LOADING(hSnd))
	{
		suspend();
	}

	CMND_SND_PLAY(hSnd);

	for( local j = 0; j <= 8; j++ )
	{
		CMND_SET_POSRY(imgTTHdl, [
			416 - j * 52,
			0,
			0,
			0
		]);
		suspend();
	}


	while (CMND_IS_LOADING(hAnm))
	{
		suspend();
	}

	WaitFrame(60);
	CMND_SET_IMAGE_ANM(hAnm, "next1");
	CMND_SET_ENABLE(hAnm, true);

	while (!BtnImageNext())
	{
		suspend();
	}


	if (_decide)
	{
		local hSnd = CMND_SND_OPEN_SYS_SE(1);

		while (CMND_SND_IS_LOADING(hSnd))
		{
			suspend();
		}

		CMND_SND_PLAY(hSnd);
	}

	CMND_DELETE_IMAGE(hAnm);

	for( local j = 0; j <= 8; j++ )
	{
		CMND_SET_POSRY(imgTTHdl, [
			-(j * 52),
			0,
			0,
			0
		]);
		suspend();
	}

	CMND_DELETE_IMAGE(imgTTHdl);
};
ShowTutorial2 <- function ( _imgFileName, _strm )
{
	ShowTutorialEx(_imgFileName, "str_005", true);
};
ChapterTitleCall <- function ( _chapID )
{
	CMND_BRIGHT_FADE(0, -1.0, 30.0);

	while (CMND_IS_BRIGHT_FADE(0))
	{
		suspend();
	}

	local imgHdl = CMND_LOAD_IMAGE("\x0083^\x0083C\x0083g\x0083\x008bBG", "data/ep_bg.xa", 1, "ep_bg");
	local imgHdl2 = CMND_LOAD_IMAGE("\x0083^\x0083C\x0083g\x0083\x008b\x0083p\x0081[\x0083c", "data/img/ep" + _chapID + "_<LG>.xi");
	local sndHdl = CMND_SND_OPEN_EVENT("ep" + _chapID + "_<LG>");

	while (CMND_IS_LOADING(imgHdl))
	{
		suspend();
	}


	while (CMND_IS_LOADING(imgHdl2))
	{
		suspend();
	}


	while (CMND_SND_IS_LOADING(sndHdl))
	{
		suspend();
	}

	CMND_SET_ENABLE(imgHdl, true);
	CMND_SET_ENABLE(imgHdl2, true);
	CMND_SET_ALPHA(imgHdl2, 0);
	CMND_BRIGHT_FADE(0, 0.0, 60.0);

	while (CMND_IS_BRIGHT_FADE(0))
	{
		suspend();
	}

	WaitFrame(30);
	CMND_SND_PLAY(sndHdl);

	for( local i = 0; i <= 20; i++ )
	{
		CMND_SET_ALPHA(imgHdl2, 0.050000001 * i);
		suspend();
	}


	while (CMND_SND_IS_PLAYING(sndHdl))
	{
		suspend();
	}

	CMND_BRIGHT_FADE(0, -1.0, 60.0);

	while (CMND_IS_BRIGHT_FADE(0))
	{
		suspend();
	}

	CMND_DELETE_IMAGE(imgHdl);
	CMND_DELETE_IMAGE(imgHdl2);
	CMND_SND_STOP(sndHdl);
	CMND_SND_CLOSE(sndHdl);
};
ShowStoryChart <- function ()
{
	StartBrightFade(SCREEN_AB, -1.0, 30.0);
	CMND_MAKE_CHILD_MENU_SCENE("PlotMenu");
	suspend();

	while (CMND_IS_RUN_CHILD_SCENE())
	{
		suspend();
	}

};
CreateMessage <- function ( _id, _center_x, _center_y, _window )
{

	if (CMND_MESSAGE_OPEN(_id, _center_x, _center_y, _window))
	{
		suspend();

		while (CMND_IS_RUN_CHILD_SCENE())
		{
			suspend();
		}
	}

};
CreateSpeech <- function ( _id, _chara = 0, _bRight = false )
{

	if (CMND_MESSAGE_OPEN(_id, false, false, true, _chara, _bRight))
	{
		suspend();

		while (CMND_IS_RUN_CHILD_SCENE())
		{
			suspend();
		}
	}

};
CreateSpeechHide <- function ( _id, _chara = 0, _bRight = false )
{

	if (CMND_MESSAGE_OPEN(_id, false, false, true, _chara, _bRight))
	{
		CMND_WASHA_NAME_HIDE();
		suspend();

		while (CMND_IS_RUN_CHILD_SCENE())
		{
			suspend();
		}
	}

};
CreateSpeech_MatchStart <- function ( _id, _chara = 0, _bRight = false )
{

	if (CMND_MESSAGE_OPEN(_id, false, false, true, _chara, _bRight, SCREEN_A, true))
	{
		suspend();

		while (CMND_IS_RUN_CHILD_SCENE())
		{
			suspend();
		}
	}

};
CreateMonologue <- function ( _id, _drawScreen )
{

	if (CMND_MESSAGE_OPEN(_id, true, true, false, 0, false, _drawScreen))
	{
		suspend();

		while (CMND_IS_RUN_CHILD_SCENE())
		{
			suspend();
		}
	}

};
CreateMakikaeshi <- function ( _id, _drawScreen )
{
	local f_point = CMND_BTL_GET_POINT(0);
	local e_point = CMND_BTL_GET_POINT(1);
	CMND_MESSAGE_REPLACE_VAL(1, f_point - e_point + 1);

	if (CMND_MESSAGE_OPEN(_id, true, true, false, 0, false, _drawScreen))
	{
		suspend();

		while (CMND_IS_RUN_CHILD_SCENE())
		{
			suspend();
		}
	}

};
PlayMovie <- function ( _movie, _sound, _scrA_fade, _scrB_fade, _bgm_fade, _frm_bgn_fade = 15.0, _frm_end_fade = 15.0 )
{
	local snd = _sound + "_<LG>";
	CMND_MAKE_CHILD_MOVIE_SCENE(_movie, snd, _scrA_fade, _scrB_fade, _bgm_fade, _frm_bgn_fade, _frm_end_fade);
	suspend();

	while (CMND_IS_RUN_CHILD_SCENE())
	{
		suspend();
	}

};
StartBrightFade <- function ( _screen, _bright, _frame )
{

	if (_screen == SCREEN_AB)
	{
		CMND_BRIGHT_FADE_ALL(_bright, _frame);

		while (CMND_IS_BRIGHT_FADE_ALL())
		{
			suspend();
		}
	}
	else
	{
		CMND_BRIGHT_FADE(_screen, _bright, _frame);

		while (CMND_IS_BRIGHT_FADE(_screen))
		{
			suspend();
		}
	}

};
StartBlackFadeOut <- function ( _screen, _frame )
{
	CMND_BLACK_FADE_OUT(_screen, _frame);

	while (CMND_IS_BLACK_FADE(_screen))
	{
		suspend();
	}

};
StartBlackFadeIn <- function ( _screen, _frame )
{
	CMND_BLACK_FADE_IN(_screen, _frame);

	while (CMND_IS_BLACK_FADE(_screen))
	{
		suspend();
	}

};
StartWhiteFadeOut <- function ( _screen, _frame )
{
	CMND_WHITE_FADE_OUT(_screen, _frame);

	while (CMND_IS_WHITE_FADE(_screen))
	{
		suspend();
	}

};
StartWhiteFadeIn <- function ( _screen, _frame )
{
	CMND_WHITE_FADE_IN(_screen, _frame);

	while (CMND_IS_WHITE_FADE(_screen))
	{
		suspend();
	}

};
CreateEvLowMdlForMatch <- function ( _charaname, _is_upper, _paramID, _teamID = 2, _no_bustup = false )
{
	local hdl = 0;

	if (!hdl)
	{
		hdl = CMND_CREATE_CHARA(6, _charaname, "dmmy", _paramID, _is_upper, false, false, _teamID);
	}


	if (!_no_bustup)
	{
		CreateBustup(hdl, _charaname + "ev\x008a\x00e7");
	}

	return hdl;
};
CreateEvLowMdlForMatchNoBustup <- function ( _charaname, _is_upper, _paramID, _teamID = 2 )
{
	return CreateEvLowMdlForMatch(_charaname, _is_upper, _paramID, _teamID, true);
};
CreateEvHiMdlForMatch <- function ( _charaname, _is_upper, _id, _teamID = 2 )
{
	local hdl = 0;
	hdl = CMND_CREATE_CHARA(6, _charaname, "dmmy", _id, _is_upper, true, false, _teamID);
	return hdl;
};
StartScEvent <- function ( _is_upper, aHdl, _shadow = false )
{
	local isActive = CMND_IS_SOCCER_ACTIVE();

	if (!isActive)
	{
		return;
	}

	CMND_BTL_SET_ACTIVE_EVENT(1, _is_upper);

	while (!CMND_BTL_IS_FINISH_ACTEV())
	{
		suspend();
	}


	if (_is_upper != 0)
	{
		aHdl[0] = CMND_GET_MAP_HANDLE();
		aHdl[1] = CMND_GET_WAZA_MAP_HANDLE();

		if (aHdl[1])
		{
			CMND_SET_ENABLE(aHdl[0], 0);
			CMND_SET_ENABLE(aHdl[1], 1);
		}

		aHdl[2] = CMND_CREATE_CHARA(3, "\x0083C\x0083x\x0083\x0093\x0083g\x0090\x00ea\x0097p\x0083S\x0081[\x0083\x008b", "data/chr/option/goal01.xc", "File", _shadow);

		if (aHdl[2])
		{

			while (CMND_IS_LOADING(aHdl[2]))
			{
				suspend();
			}

			CMND_SET_ENABLE(aHdl[2], 1);
			eventGoalMouseHdl = aHdl[2];
		}
	}

};
StartScEvent_Shadow <- function ( _is_upper, aHdl )
{
	StartScEvent(_is_upper, aHdl, true);
};
EndScEvent <- function ( _is_upper, aHdl )
{
	local isActive = CMND_IS_SOCCER_ACTIVE();

	if (!isActive)
	{
		return;
	}


	if (_is_upper)
	{

		if (aHdl[1])
		{
			CMND_SET_ENABLE(aHdl[1], 0);
			CMND_SET_ENABLE(aHdl[0], 1);
		}


		if (aHdl[2])
		{
			CMND_SET_ENABLE(aHdl[2], 0);
			CMND_DELETE_CHARA(aHdl[2]);
		}
	}

	CMND_BTL_SET_ACTIVE_EVENT(0, _is_upper);
	eventGoalMouseHdl = 0;

	while (!CMND_BTL_IS_FINISH_ACTEV())
	{
		suspend();
	}

};
ScEventWazaMapScale <- function ( _scale = 0.44999999 )
{
	local hWazaMap = CMND_GET_WAZA_MAP_HANDLE();
	CMND_SET_SCALE(hWazaMap, _scale);
};
ToScaleWazaMap <- function ( _val, _scale = 0.44999999 )
{
	return _val * _scale;
};
ScEventReturnBGMAtMatch <- function ()
{
	CMND_BTL_RETURN_BGM();
};
ScEventContinuousBGMAtMatch <- function ( _bgmid = "" )
{
	CMND_BTL_CONTINUOUS_BGM(_bgmid);
};
Power <- function ( _bas, _pow )
{

	if (_pow <= 0)
	{
		return 1;
	}

	local ret = 1;
	local val = 0;

	while (val < _pow)
	{
		ret *= _bas;
		val++;
	}

	return ret;
};
SaveBgmHistory <- function ()
{
	history_bgm_name = CMND_SND_GET_ID_BGM();
	history_bgm_pos = CMND_SND_GET_POS_BGM();
};
OpenBgmHistory <- function ( _resume = false )
{

	if (history_bgm_name != null)
	{

		if (_resume)
		{
			CMND_SND_OPEN_BGM(history_bgm_name, 0, history_bgm_pos);
		}
		else
		{
			CMND_SND_OPEN_BGM(history_bgm_name);
		}
	}

};
RunGetItemEx <- function ( _item, _num, _fade, _wait, _jingle, _index, _event )
{
	local hBGM = CMND_SND_GET_BGM_SNDID();
	CMND_SND_STOP(hBGM, _fade);
	local hJingle = CMND_SND_OPEN_EVENT(_jingle);

	while (CMND_SND_IS_PLAYING(hBGM))
	{
		suspend();
	}

	WaitFrame(_wait);

	while (CMND_SND_IS_LOADING(hJingle))
	{
		suspend();
	}

	CMND_SND_PLAY(hJingle);
	CMND_RESET_TALK_CHARA();
	CMND_MESSAGE_REPLACE_ITEM(_index, _item);
	CreateSpeech(_event);
	CMND_ADD_ITEM(_item, _num);

	while (CMND_SND_IS_PLAYING(hJingle))
	{
		suspend();
	}

	CMND_SND_PLAY(hBGM, 1.0, _fade);
};
RunGetWadai <- function ( _item, _num = 1 )
{
	RunGetItemEx(_item, _num, 30, 30, "J_08", 0, "system-topic-get");
};
RunGetItem <- function ( _item, _num = 1 )
{
	RunGetItemEx(_item, _num, 30, 30, "J_08", 0, "sysmes-item-get");
};
RunGetImportantItem <- function ( _item, _num = 1 )
{
	RunGetItemEx(_item, _num, 30, 30, "J_07", 0, "sysmes-item-get");
};
RunGetTacticsUseMsg <- function ( _tcs, _msg )
{
	RunGetItemEx(_tcs, 1, 30, 30, "J_07", 0, _msg);
};
RunGetTactics <- function ( _tcs )
{
	RunGetTacticsUseMsg(_tcs, "sysmes-Tactics-00001");
};
RunUnlockSkillEx <- function ( _chr, _skill, _fade, _wait, _jingle, _index, _event )
{
	local hBGM = CMND_SND_GET_BGM_SNDID();
	CMND_SND_STOP(hBGM, _fade);
	local hJingle = CMND_SND_OPEN_EVENT(_jingle);

	while (CMND_SND_IS_PLAYING(hBGM))
	{
		suspend();
	}

	WaitFrame(_wait);

	while (CMND_SND_IS_LOADING(hJingle))
	{
		suspend();
	}

	CMND_SND_PLAY(hJingle);
	CMND_RESET_TALK_CHARA();
	CMND_MESSAGE_REPLACE_CHARA(_index, CMND_GET_HASH(_chr), true, false);
	CMND_MESSAGE_REPLACE_SKILL(_index, _skill);
	CreateSpeech(_event);
	CMND_SKILL_UNLOCK(_chr, _skill);

	while (CMND_SND_IS_PLAYING(hJingle))
	{
		suspend();
	}

	CMND_SND_PLAY(hBGM, 1.0, _fade);
};
RunUnlockSkillUseMsg <- function ( _chr, _skill, _msg )
{
	RunUnlockSkillEx(_chr, _skill, 30, 30, "J_08", 0, _msg);
};
RunUnlockSkill <- function ( _chr, _skill )
{
	RunUnlockSkillUseMsg(_chr, _skill, "sysmes-Skill-00001");
};
RunAttachAvatarEx <- function ( _chr, _avt, _fade, _wait, _jingle, _index, _event, _atch, _lock )
{
	local hBGM = CMND_SND_GET_BGM_SNDID();
	CMND_SND_STOP(hBGM, _fade);
	local hJingle = CMND_SND_OPEN_EVENT(_jingle);

	while (CMND_SND_IS_PLAYING(hBGM))
	{
		suspend();
	}

	WaitFrame(_wait);

	while (CMND_SND_IS_LOADING(hJingle))
	{
		suspend();
	}

	CMND_SND_PLAY(hJingle);
	CMND_RESET_TALK_CHARA();
	CMND_MESSAGE_REPLACE_CHARA(_index, CMND_GET_HASH(_chr), true, false);
	CMND_MESSAGE_REPLACE_ITEM(_index, _avt);
	CreateSpeech(_event);

	if (_atch)
	{
		local hdl = CMND_GET_PARTY_HANDLE(_chr);
		local lock = CMND_GET_AVATAR_LOCK_FLAG(hdl);
		CMND_SET_AVATAR_ENABLE(hdl, true);
		CMND_SET_AVATAR_LOCK_FLAG(hdl, false);
		CMND_ATTACH_AVATAR(_chr, _avt);
		CMND_SET_AVATAR_LOCK_FLAG(hdl, lock);

		if (_lock)
		{
			CMND_SET_AVATAR_LOCK_FLAG(hdl, true);
		}
	}


	while (CMND_SND_IS_PLAYING(hJingle))
	{
		suspend();
	}

	CMND_SND_PLAY(hBGM, 1.0, _fade);
};
RunAttachAvatarUseMsg <- function ( _chr, _avt, _msg, _lock = true )
{
	RunAttachAvatarEx(_chr, _avt, 30, 30, "J_07", 0, _msg, true, _lock);
};
RunAttachAvatar <- function ( _chr, _avt, _lock = true )
{
	RunAttachAvatarUseMsg(_chr, _avt, "sysmes-Avatar-00001", _lock);
};
RunAttachAvatarOnlyMsgUseMsg <- function ( _chr, _avt, _msg, _lock = true )
{
	RunAttachAvatarEx(_chr, _avt, 30, 30, "J_07", 0, _msg, false, _lock);
};
RunAttachAvatarOnlyMsg <- function ( _chr, _avt, _lock = true )
{
	RunAttachAvatarOnlyMsgUseMsg(_chr, _avt, "sysmes-Avatar-00001", _lock);
};
RunEvolutionAvatarEx <- function ( _chr, _avt, _fade, _wait, _jingle, _index, _event, _evol, _lock )
{
	local hBGM = CMND_SND_GET_BGM_SNDID();
	CMND_SND_STOP(hBGM, _fade);
	local hJingle = CMND_SND_OPEN_EVENT(_jingle);

	while (CMND_SND_IS_PLAYING(hBGM))
	{
		suspend();
	}

	WaitFrame(_wait);

	while (CMND_SND_IS_LOADING(hJingle))
	{
		suspend();
	}

	CMND_SND_PLAY(hJingle);
	CMND_RESET_TALK_CHARA();
	CMND_MESSAGE_REPLACE_CHARA(_index, CMND_GET_HASH(_chr), true, false);
	CMND_MESSAGE_REPLACE_ITEM(_index, _avt);
	CreateSpeech(_event);

	if (_evol)
	{
		local hdl = CMND_GET_PARTY_HANDLE(_chr);
		local lock = CMND_GET_AVATAR_LOCK_FLAG(hdl);
		CMND_SET_AVATAR_ENABLE(hdl, true);
		CMND_SET_AVATAR_LOCK_FLAG(hdl, false);
		CMND_AVATAR_EVOLUTION(_chr, _avt);
		CMND_SET_AVATAR_LOCK_FLAG(hdl, lock);

		if (_lock)
		{
			CMND_SET_AVATAR_LOCK_FLAG(hdl, true);
		}
	}


	while (CMND_SND_IS_PLAYING(hJingle))
	{
		suspend();
	}

	CMND_SND_PLAY(hBGM, 1.0, _fade);
};
RunEvolutionAvatarUseMsg <- function ( _chr, _avt, _msg, _lock = true )
{
	RunEvolutionAvatarEx(_chr, _avt, 30, 30, "J_07", 0, _msg, true, _lock);
};
RunEvolutionAvatar <- function ( _chr, _avt, _lock = true )
{
	RunEvolutionAvatarUseMsg(_chr, _avt, "sysmes-Avatar-00002", _lock);
};
RunEvolutionAvatarOnlyMsgUseMsg <- function ( _chr, _avt, _msg, _lock = true )
{
	RunEvolutionAvatarEx(_chr, _avt, 30, 30, "J_07", 0, _msg, false, _lock);
};
RunEvolutionAvatarOnlyMsg <- function ( _chr, _avt, _lock = true )
{
	RunEvolutionAvatarOnlyMsgUseMsg(_chr, _avt, "sysmes-Avatar-00002", _lock);
};
SaveRun <- function ( _phase_no, _map_id, _pos, _cation = false )
{

	if ("CMND_SET_SAVE_INFO" in getroottable())
	{
		CMND_SET_SAVE_INFO(_phase_no, _map_id, _pos);
	}

	local cation;

	if (_cation)
	{
		cation = 1;
	}
	else
	{
		cation = 0;
	}

	StartBlackFadeOut(SCREEN_AB, 0.0);
	CMND_MAKE_CHILD_MENU_SCENE("SaveMenu", 0, cation, 2);
	suspend();

	while (CMND_IS_RUN_CHILD_SCENE())
	{
		suspend();
	}

	StartBlackFadeIn(SCREEN_AB, 0.0);
};
PlayTrailer <- function ( _evt_id, _img_num )
{
	local hMapsnd = CMND_SND_GET_BGM_SNDID();
	CMND_SND_CLOSE(hMapsnd, 30);
	CMND_BRIGHT_FADE_ALL(-1.0, EV_FADE_SLOW);

	while (CMND_IS_BRIGHT_FADE_ALL())
	{
		suspend();
	}


	while (CMND_SND_IS_PLAYING())
	{
		suspend();
	}

	local hImg = array(2, 0);
	hImg[0] = CMND_LOAD_IMAGE("Trailer0", "data/img/np_bg_<LG>.xi");
	hImg[1] = CMND_LOAD_IMAGE("\x008e\x009f\x0089\x00f1\x0082\x00e6\x0082\x00b1\x0082\x00ad1", format("data/img/np%02d_1.xi", _evt_id));
	local hSnd = CMND_SND_OPEN_EVENT(format("np%02d_<LG>", _evt_id));
	CMND_SET_ENABLE(hImg[0], true);
	CMND_SET_ENABLE(hImg[1], true);
	CMND_SET_ALPHA(hImg[0], 1);
	CMND_SET_ALPHA(hImg[1], 0);

	while (CMND_IS_LOADING(hImg[0]))
	{
		suspend();
	}


	while (CMND_IS_LOADING(hImg[1]))
	{
		suspend();
	}


	while (CMND_IS_LOADING(hSnd))
	{
		suspend();
	}

	CMND_BRIGHT_FADE(0, 0.0, EV_FADE_SLOW);

	while (CMND_IS_BRIGHT_FADE(0))
	{
		suspend();
	}

	CMND_SND_PLAY(hSnd);
	WaitFrame(100);
	ObjFade(hImg[1], 20);
	local wait_frm = (1080 - 120 - 170) / _img_num - 20;
	SPrint(format("wait_frm %d", wait_frm));
	local idx = [
		0,
		1
	];

	for( local i = 1; i < _img_num; i++ )
	{

		if (i <= 0)
		{
		}
		else
		{
			local wait_frm_now = wait_frm;
			CMND_DELETE_IMAGE(hImg[idx[0]]);

			if (_evt_id == 12 && i + 1 == 5)
			{
				hImg[idx[0]] = CMND_LOAD_IMAGE(format("Trailer%d", i), format("data/img/np%02d_%d_<LG>.xi", _evt_id, i + 1));
			}
			else
			{

				if (i + 1 == _img_num)
				{
					hImg[idx[0]] = CMND_LOAD_IMAGE(format("Trailer%d", i), format("data/img/np%02d_%d_<LG>.xi", _evt_id, i + 1));
				}
				else
				{
					hImg[idx[0]] = CMND_LOAD_IMAGE(format("Trailer%d", i), format("data/img/np%02d_%d.xi", _evt_id, i + 1));
				}
			}

			CMND_SET_ALPHA(hImg[idx[0]], 0);
			CMND_SET_ENABLE(hImg[idx[0]], true);

			while (CMND_IS_LOADING(hImg[idx[0]]))
			{
				suspend();
				wait_frm_now -= CMND_GET_ELASPED_FRAME();
			}

			WaitFrame(wait_frm_now);
			ObjFade(hImg[idx[0]], 20);
			CMND_SET_ALPHA(hImg[idx[0]], 1);
			local tmp = idx[0];
			idx[0] = idx[1];
			idx[1] = tmp;
		}
	}

	WaitFrame(wait_frm);
	WaitFrame(170 - EV_FADE_SLOW);
	CMND_BRIGHT_FADE(0, -1.0, EV_FADE_SLOW);

	while (CMND_IS_BRIGHT_FADE(0))
	{
		suspend();
	}

	CMND_DELETE_IMAGE(hImg[0]);
	CMND_DELETE_IMAGE(hImg[1]);
	CMND_SND_CLOSE(hSnd, 30);
};
ObjFade <- function ( _hdl, _frm, _alp_bgn = 0.0, _alp_end = 1.0 )
{
	local frm_elp = 0.0;
	local rate;

	while (frm_elp < _frm)
	{
		rate = frm_elp / _frm;
		CMND_SET_ALPHA(_hdl, rate * _alp_end + (1.0 - rate) * _alp_bgn);
		suspend();
		frm_elp += CMND_GET_ELASPED_FRAME();
	}

	CMND_SET_ALPHA(_hdl, frm_elp / _frm);
	return frm_elp;
};
PlayerToTenmaBgn <- function ( _body )
{
	local hTenmaL = CreateEvLowMdlForNumber("\x0082\x00c4\x0082\x00f1\x0082\x00dcL", 8, _body);
	return hTenmaL;
};
PlayerToTenmaEnd <- function ( _hdl )
{
	local pos = [
		0,
		0,
		0,
		0
	];
	CMND_GET_POSRY(_hdl, pos);
	local hPlayerL = CMND_GET_CHARA_HANDLE(GET_HANDLE_TYPE_CTRL_PC);
	CMND_SET_POSRY(hPlayerL, pos[0], pos[1], pos[2], pos[3]);
	CMND_CHR_POS_VAL_TRG(hPlayerL, [
		pos[0],
		pos[1],
		pos[2],
		pos[3]
	], 1, 0);
	CMND_CHR_WARP_SET(hPlayerL, true);
};
GameOver <- function ( _snd = "evt_006" )
{
	CMND_BRIGHT_FADE_ALL(-1.0, 30);
	local hImg = CreateImageEx("\x0083Q\x0081[\x0083\x0080\x0083I\x0081[\x0083o\x0081[", "gameover_<LG>", "gameover");
	local hEvSnd = CMND_SND_OPEN_BGM(_snd);

	while (CMND_SND_IS_LOADING(hEvSnd))
	{
		suspend();
	}


	while (CMND_IS_BRIGHT_FADE_ALL())
	{
		suspend();
	}

	WaitLoading(hImg);
	CMND_SET_ENABLE(hImg, true);
	StartBrightFade(SCREEN_A, 0.0, EV_FADE_SLOW);
	CMND_SND_PLAY(hEvSnd);
	WaitFrame(120);
	CreateSpeech("ev9999");
	StartBrightFade(SCREEN_AB, -1.0, 60);

	while (CMND_SND_IS_PLAYING(hEvSnd))
	{
		suspend();
	}

	CMND_SND_CLOSE(hEvSnd, 30);
	CMND_DELETE_IMAGE(hImg);
	CMND_GOTO_TITLE();
};

//////// Gacha logic start ////////
GachaSummon <- {
    Players = [],
	Moves = [],
    Status = false,
	Type = "",
	Map = "",
	Pos = [],
	GachaAnimation = 0,
	SummonNumber = 0,
};

function getRandomKeyWithWeights(weights) {
    local totalWeight = 0;

    foreach (type, weight in weights) {
        totalWeight += weight;
    }

    local randValue = CMND_RANDOM(totalWeight);

    foreach (type, weight in weights) {
        if (randValue <= weight) {
            return type;
        } else {
            randValue -= weight;
        }
    }
}

function filterList(inputList, predicate) {
    local filteredList = [];

    foreach (item in inputList) {
        if (predicate(item)) {
            filteredList.append(item);
        }
    }

    return filteredList;
}

function indexOfList(list, item) {
    for (local i = 0; i < list.len(); i++) {
        if (list[i] == item) {
            return i;
        }
    }

    return -1;
}

function getRandomCharacter(playerList, number) {
	local rarity_weights = {
		getE = 22,
		getD = 20,
		getC = 18,
		getB = 15,
		getA = 12,
		getS = 8,
		getZ = 5,
	};

	local selectedPlayers = [];

	while (selectedPlayers.len() < number) {
		local matchPlayers = [];
		local rankOdd = getRandomKeyWithWeights(rarity_weights);

		if (rankOdd == "getE") {
            matchPlayers = filterList(playerList, function(p) {
                return p.rank == "E";
            });
		} else if (rankOdd == "getD") {
            matchPlayers = filterList(playerList, function(p) {
                return p.rank == "D";
            });
		} else if (rankOdd == "getC") {
            matchPlayers = filterList(playerList, function(p) {
                return p.rank == "C";
            });
		} else if (rankOdd == "getB") {
            matchPlayers = filterList(playerList, function(p) {
                return p.rank == "B";
            });
		} else if (rankOdd == "getA") {
            matchPlayers = filterList(playerList, function(p) {
                return p.rank == "A";
            });
		} else if (rankOdd == "getS") {
            matchPlayers = filterList(playerList, function(p) {
                return p.rank == "S";
            });
		} else if (rankOdd == "getZ") {
            matchPlayers = filterList(playerList, function(p) {
                return p.rank == "Z";
            });
		}

		local randPlayer = CMND_RANDOM(matchPlayers.len());
        local newPlayer = matchPlayers[randPlayer];

		if (!CMND_GET_PARTY_HANDLE(newPlayer.hash) && indexOfList(selectedPlayers, newPlayer) == -1) {
			selectedPlayers.append(newPlayer);
		}
	}

	return selectedPlayers;
}

function getRandomMove(moveList, number) {
	local rarity_weights = {
		getE = 22,
		getD = 20,
		getC = 18,
		getB = 15,
		getA = 12,
		getS = 8,
		getZ = 5,
	};

	local selectedMoves = [];

	while (selectedMoves.len() < number) {
		local matchMoves = [];
		local rankOdd = getRandomKeyWithWeights(rarity_weights);

		if (rankOdd == "getE") {
            matchMoves = filterList(moveList, function(p) {
                return p.rank == "E";
            });
		} else if (rankOdd == "getD") {
            matchMoves = filterList(moveList, function(p) {
                return p.rank == "D";
            });
		} else if (rankOdd == "getC") {
            matchMoves = filterList(moveList, function(p) {
                return p.rank == "C";
            });
		} else if (rankOdd == "getB") {
            matchMoves = filterList(moveList, function(p) {
                return p.rank == "B";
            });
		} else if (rankOdd == "getA") {
            matchMoves = filterList(moveList, function(p) {
                return p.rank == "A";
            });
		} else if (rankOdd == "getS") {
            matchMoves = filterList(moveList, function(p) {
                return p.rank == "S";
            });
		} else if (rankOdd == "getZ") {
            matchMoves = filterList(moveList, function(p) {
                return p.rank == "Z";
            });
		}

		local randMove = CMND_RANDOM(matchMoves.len());
        selectedMoves.append(matchMoves[randMove]);
	}

	return selectedMoves;
}

function GetMultiType() {
    if (!CMND_GET_GLOBAL_BIT_FLAG(1742)) {
        return "firstmulti";
    }

    if (CMND_GET_GLOBAL_BIT_FLAG(1748)) {
        return "freemulti";
    }

    if (CMND_GET_GAME_SUB_PHASE() >= 130010010) {
        return "paidmulti";
    }

    return "lockmulti";
}

//////// Gacha logic end ////////

//////// Battle Frontier logic start ////////
BattleFrontier <- {
    BattleFactoryWin = 0,
	BattleFactoryTeam = [],
	BattleFactoryRun = false,
	BattleFactoryPlayerLocation = [0, 0, 0, 0],
	BattleFactorySkipIntro = false,
	BattleVictoryRun = false,
	BattleVictorySkipIntro = false,
};

class HissatsuBattleFrontier {
    constructor(_name = "", _difficulty = "", _position = "", _crc32 = 0x0, _level = 1) {
        name = _name;
        difficulty = _difficulty;
		position = _position;
		crc32 = _crc32;
		level = _level;
    }

	name = "";
	difficulty = "";
	position = "";
	crc32 = 0x0;
	level = 1;
};

class PlayerBattleFrontier {
    constructor(_name = "", _position = "", _hissatsus = []) {
        name = _name;
		position = _position;
		hissatsus = _hissatsus;
    }

	name = "";
	position = "";
	hissatsus = [];
};

// Battle Factory
function isPlayerInTeam(player, team) {
    foreach (p in team) {
        if (p.name == player.name) {
            return true;
        }
    }
    return false;
}

function selectRandom(list) {
    return list[CMND_RANDOM(list.len())];
}

function isHissatsusInMoveset(hissatsu, moveset) {
    foreach (h in moveset) {
        if (h.name == hissatsu.name) {
            return true;
        }
    }
    return false;
}

function sortList(list, compareFunction) {
    local len = list.len();

    for (local i = 0; i < len - 1; i++) {
        for (local j = 0; j < len - i - 1; j++) {
            if (compareFunction(list[j], list[j + 1]) > 0) {
                // Swap elements if they are in the wrong order
                local temp = list[j];
                list[j] = list[j + 1];
                list[j + 1] = temp;
            }
        }
    }
}

function removeElementList(list, element) {
    local index = indexOfList(list, element);

    if (index != -1) {
        list.remove(index);
        return true;
    } else {
        return false;
    }
}

function customSort(hissatsuA, hissatsuB) {
    // Define the sorting order based on hissatsu type
    local order = ["shoot", "dribble", "defense", "save", "skill"];

    // Get the index of the hissatsu type for each hissatsu
    local indexA = indexOfList(order, hissatsuA.position);
    local indexB = indexOfList(order, hissatsuB.position);

    // Compare the indices to determine the sorting order
    return indexA - indexB;
}

function generateHissatsuList(poste, difficulty) {
    local hissatsuList = [];
    globalDifficulty <- difficulty;

    // Define weights for each position
    local weights = {
        GK = {save = 80, skill = 20},
        DF = {defense = 60, skill = 20, dribble = 10, shoot = 10},
        MF = {dribble = 60, skill = 20, defense = 10, shoot = 10},
        FW = {shoot = 60, skill = 20, dribble = 10, defense = 10}
    };

    // Define conditions for each position
    local conditions = {
        GK = {save = 1},
        DF = {defense = 1},
        MF = {dribble = 1},
        FW = {shoot = 1}
    };

    // Define min and max skills for each difficulty
    local minSkills = {
        easy = 1,
        hard = 1,
        legend = 2
    };
	local maxSkills = {
        easy = 1,
        hard = 2,
        legend = 2
    };

    // Initialize counters
    local skillCount = 0;
    local totalHissatsus = 0;

    // Calculate the total number of elements based on difficulty
    switch (globalDifficulty) {
        case "easy":
            totalHissatsus = 4;
            break;
        case "hard":
            totalHissatsus = 4;
            break;
        case "legend":
            totalHissatsus = 4;
            break;
    }

    // Add skills until the minimum condition is met
	if (globalDifficulty == "easy") {
		local skill_weights = {
			getSkill = 10,
			getNoSkill = 90,
		};

		local skillOdd = getRandomKeyWithWeights(skill_weights);
		if (skillOdd == "getSkill") {
			local matchHissatsus = skills;
			local randHissatsu = CMND_RANDOM(matchHissatsus.len());
			hissatsuList.append(matchHissatsus[randHissatsu]);
			skillCount += 1;
		}
	} else {
		for (local i = 0; i < minSkills[difficulty]; i++) {
			local matchHissatsus = skills;
			local randHissatsu = CMND_RANDOM(matchHissatsus.len());
			hissatsuList.append(matchHissatsus[randHissatsu]);
			skillCount += 1;
		}
	}

    // Add the rest of the hissatus
    while (hissatsuList.len() < totalHissatsus) {
        local matchHissatsus = [];
        local getRandomPosition = getRandomKeyWithWeights(weights[poste]);

        if (getRandomPosition == "shoot") {
            matchHissatsus = filterList(shoots, function(h) {
                return h.difficulty == globalDifficulty;
            });
        } else if (getRandomPosition == "defense") {
            matchHissatsus = filterList(defenses, function(h) {
                return h.difficulty == globalDifficulty;
            });
        } else if (getRandomPosition == "dribble") {
            matchHissatsus = filterList(dribbles, function(h) {
                return h.difficulty == globalDifficulty;
            });
        } else if (getRandomPosition == "save") {
            matchHissatsus = filterList(saves, function(h) {
                return h.difficulty == globalDifficulty;
            });
        } else if (getRandomPosition == "skill") {
            matchHissatsus = skills;
        }

        if (getRandomPosition == "skill") {
            if (skillCount < maxSkills[difficulty]) {
                local randHissatsu = CMND_RANDOM(matchHissatsus.len());
                hissatsuList.append(matchHissatsus[randHissatsu]);
				skillCount += 1;
            }
        } else {
            local randHissatsu = CMND_RANDOM(matchHissatsus.len());
            local newHissatsu = matchHissatsus[randHissatsu];
            if (!isHissatsusInMoveset(newHissatsu, hissatsuList)) {
                hissatsuList.append(newHissatsu);
            }
        }
    }

    return hissatsuList;
}

function generatePlayerWithHissatsus(player, difficulty) {
    player.hissatsus = generateHissatsuList(player.position, difficulty);
    sortList(player.hissatsus, customSort);
    return player;
}

function addPlayerToTeam(players, team, positionPredicate, difficulty) {
    local player = generatePlayerWithHissatsus(selectRandom(filterList(players, positionPredicate)), difficulty);

    while (isPlayerInTeam(player, team)) {
        player = generatePlayerWithHissatsus(selectRandom(filterList(players, positionPredicate)), difficulty);
    }

    team.append(player);
}

function CreateTeam(players, difficulty, number) {
    local team = [];

	for (local i = 0; i < number; i++) {
		// Add goalkeeper
		addPlayerToTeam(players, team, function(p) { return p.position == "GK"; }, difficulty);

		// Add defender
		addPlayerToTeam(players, team, function(p) { return p.position == "DF"; }, difficulty);

		// Add field players
		for (local i = 0; i < 2; i++) {
			addPlayerToTeam(players, team, function(p) { return p.position == "DF" || p.position == "MF" || p.position == "FW"; }, difficulty);
		}

		// Add forward
		addPlayerToTeam(players, team, function(p) { return p.position == "FW"; }, difficulty);
	}

    return team;
}

function GetRandomNumberList(n, maximum) {
	local numberList = [];

	while (numberList.len() < n) {
		local randomNumber = CMND_RANDOM(maximum);
		local isDuplicate = false;

		foreach (number in numberList) {
            	if (number == randomNumber) {
                	isDuplicate = true;
                	break;
            	}
        }

        if (!isDuplicate) {
            numberList.append(randomNumber);
        }
    }

    return numberList;
}

findHissatsuByCRC32 <- function (crc32) {
	foreach(hissatsu in defenses) {
		if (hissatsu.crc32 == crc32) {
			return hissatsu;
		}
	}

	foreach(hissatsu in dribbles) {
		if (hissatsu.crc32 == crc32) {
			return hissatsu;
		}
	}

	foreach(hissatsu in saves) {
		if (hissatsu.crc32 == crc32) {
			return hissatsu;
		}
	}

	foreach(hissatsu in shoots) {
		if (hissatsu.crc32 == crc32) {
			return hissatsu;
		}
	}

	foreach(hissatsu in skills) {
		if (hissatsu.crc32 == crc32) {
			return hissatsu;
		}
	}

    return null;
}

ClearParty <- function ()
{
	foreach (player in players) {
		if (CMND_GET_PARTY_HANDLE(player.name)) {
			RemovePartyCmnd(player.name, true, false);
		}
	}
	foreach (player in banned_players) {
		if (CMND_GET_PARTY_HANDLE(player.name)) {
			RemovePartyCmnd(player.name, true, false);
		}
	}
}
//////// Battle Frontier logic end ////////

//////// Display value logic start ////////

PowerDisplayData <- {
    topValue = 0,
    topColor = [255, 255, 255], // [r, g, b]
    topEnabled = false,
    bottomValue = 0,
    bottomColor = [255, 255, 255], // [r, g, b]
    bottomEnabled = false
};

FillPowerData <- function(finalValue, teamID, judgeRate, isCrit) {
    local colorR = 255, colorG = 255, colorB = 255;

    if (judgeRate == 1 && !isCrit) {
        // Default color
        colorR = 255; colorG = 255; colorB = 255;
    }
    else if (judgeRate == 1 && isCrit) {
        // Crit
        colorR = 255; colorG = 255; colorB = 0;
    }
    else if (judgeRate == 0.8 && !isCrit) {
        // Miss
        colorR = 128; colorG = 0; colorB = 128;
    }
    else if (judgeRate == 0.8 && isCrit) {
        // Miss + crit
        colorR = 255; colorG = 0; colorB = 0;
    }
    else if (judgeRate == 1.2 && !isCrit) {
        // Favor of judge
        colorR = 0; colorG = 0; colorB = 255;
    }
    else if (judgeRate == 1.2 && isCrit) {
        // Favor of judge + crit
        colorR = 0; colorG = 255; colorB = 0;
    }

    if (teamID == 0) {
        PowerDisplayData.topValue = finalValue;
        PowerDisplayData.topColor = [colorR, colorG, colorB];
        PowerDisplayData.topEnabled = true;
    } else {
        PowerDisplayData.bottomValue = finalValue;
        PowerDisplayData.bottomColor = [colorR, colorG, colorB];
        PowerDisplayData.bottomEnabled = true;
    }
};

//////// Display value logic end ////////

//////// Event fix logic start ////////
DashTurn <- function ( hChara, posBgn, posTrn, posEnd, mtnDash, mtnEnd, spd )
{
	CMND_CHR_PATH_SETUP(hChara, spd, 0.0, [
		posBgn[0],
		posBgn[1],
		posBgn[2],
		5.0
	], [
		posTrn[0],
		posTrn[1],
		posTrn[2],
		5.0
	], [
		posEnd[0],
		posEnd[1],
		posEnd[2],
		5.0
	]);
	CMND_SET_MOTION(hChara, mtnDash);

	while (CMND_CHR_POS_VAL_IS_MOVING(hChara))
	{
		suspend();
	}

	CMND_SET_MOTION(hChara, mtnEnd);
};

DashTurn2 <- function ( hChara, posTrn, posEnd, mtnDash, mtnEnd, spd )
{
	CMND_CHR_PATH_SETUP(hChara, spd, 0.0, [
		posTrn[0],
		posTrn[1],
		posTrn[2],
		5.0
	], [
		posEnd[0],
		posEnd[1],
		posEnd[2],
		5.0
	]);
	CMND_SET_MOTION(hChara, mtnDash);

	while (CMND_CHR_POS_VAL_IS_MOVING(hChara))
	{
		suspend();
	}

	CMND_SET_MOTION(hChara, mtnEnd);
};
//////// Event fix logic end ////////


//////// Event taisen road logic start ////////

SetTaisenRoad <- function ( npcHdl, textID, troute, bgmID = "M_33" )
{
	local bustupHdl = CMND_CREATE_BUSTUP(npcHdl, "talk\x008a\x00e7");

	local mot_name = "\x0097\x00a7\x0082\x00bf01";

	if (npcHdl > 0)
	{
		mot_name = CMND_GET_MOTION_NAME(npcHdl);
		local body_turn = CMND_TALK_START(npcHdl);
		local is_turn = false;

		if (body_turn == 1)
		{
			is_turn = true;
		}

		local ctrlHdl = CMND_GET_CHARA_HANDLE(1, true);
		CMND_CHR_TURN_NORMAL_TALK(ctrlHdl, npcHdl, 0.0, 15.0, true);

		if (is_turn)
		{
			CMND_CHR_TURN_NORMAL_TALK(npcHdl, ctrlHdl, 0.0, 15.0, true);
		}


		while (true)
		{
			local loop_ctrl = CMND_CHR_POS_VAL_IS_MOVING(ctrlHdl);
			local loop_npc = CMND_CHR_POS_VAL_IS_MOVING(npcHdl);

			if (!loop_ctrl)
			{
				CMND_SET_MOTION(ctrlHdl, "\x0097\x00a7\x0082\x00bf01");
			}


			if (!loop_npc)
			{
				CMND_SET_MOTION(npcHdl, mot_name);
			}


			if (!loop_ctrl && !loop_npc)
			{
				break;
			}

			SYS_EVENT_STEP();
			suspend();
		}


		if (body_turn != 0)
		{
			CMND_SET_TALK_MOTION(npcHdl, true);
		}
	}


	if (bustupHdl > 0)
	{
		WaitLoading(bustupHdl);
	}

	CreateSpeech(textID);
	local ret = CMND_MESWIN_GET_SEL();

	if (ret == 0)
	{
		local bgm_str = CMND_SND_GET_ID_BGM();
		local hSnd = CMND_SND_OPEN_BGM(bgmID, 30);
		StartBrightFade(SCREEN_AB, -1.0, 30.0);
		CMND_SND_PLAY(hSnd);
		local now_draw_off_bit = CMND_GET_DRAW_OFF_BIT();
		local now_pause_bit = CMND_GET_PAUSE_BIT();
		CMND_SET_DRAW_OFF_BIT(now_draw_off_bit | OFF_RPG_MINIMAP);
		CMND_SET_PAUSE_BIT(now_pause_bit | OFF_RPG_MINIMAP);
		CMND_MAKE_CHILD_MENU_SCENE("TRouteMenu", troute, bgm_str);
		suspend();

		while (CMND_IS_RUN_CHILD_SCENE())
		{
			suspend();
		}

		CMND_SET_DRAW_OFF_BIT(now_draw_off_bit);
		CMND_SET_PAUSE_BIT(now_pause_bit);
	}

};

BtlRemoveAvatar <- function (teamID, playerID) {
    local playerOffset = CMND_GET_BTL_PLAYER(teamID, playerID);

    if (playerOffset) {
        CMND_MEMORY_WRITE("i", playerOffset + 12, 0);
        CMND_MEMORY_WRITE("i", playerOffset + 16, 0);
		// CMND_MEMORY_WRITE("b", playerOffset + 49, 0);
        CMND_MEMORY_WRITE("i", playerOffset + 96, 0);
    }
}

BtlSetAvatar <- function (teamID, playerID, avatarIdCrc32, level = 1) {
    local playerOffset = CMND_GET_BTL_PLAYER(teamID, playerID);

    if (playerOffset) {
        CMND_MEMORY_WRITE("i", playerOffset + 12, avatarIdCrc32);
        CMND_MEMORY_WRITE("i", playerOffset + 16, avatarIdCrc32);
		// CMND_MEMORY_WRITE("b", playerOffset + 49, 1);
        CMND_MEMORY_WRITE("i", playerOffset + 96, avatarIdCrc32);
		CMND_MEMORY_WRITE("h", playerOffset + 100, level);
    }
}

BtlSetAvatarLevel <- function (teamID, playerID, level) {
    local playerOffset = CMND_GET_BTL_PLAYER(teamID, playerID);

    if (playerOffset) {
		CMND_MEMORY_WRITE("h", playerOffset + 100, level);
    }
}

BtlSetSpecialMove <- function (teamID, playerID, moveIndex, moveID, moveLevel = 1) {
	if (moveIndex > 5) {
		moveIndex = 5;
	}

    local playerOffset = CMND_GET_BTL_PLAYER(teamID, playerID);

    if (playerOffset) {
		local moveIDOffset = playerOffset + 64 + moveIndex * 4;
		local moveLevelOffset = playerOffset + 88 + moveIndex;

		CMND_MEMORY_WRITE("i", moveIDOffset, moveID);
		CMND_MEMORY_WRITE("b", moveLevelOffset, moveLevel);
    }
}

//////// Event taisen road logic end ////////


//////// Utility logic start ////////

function FindPlayerHandleFromCharabaseCRC(npcChrCRC) {
	if (npcChrCRC == null) return null;

	for (local i = 1; i < 9999; i++) {
		local padded = format("%04d", i);
		local name = "cp" + padded;

		if (CMND_GET_HASH(name) == npcChrCRC) {
			local paraname = "para_cp" + padded;
			return CMND_GET_PARTY_HANDLE(paraname);
		}
	}

	return null;
}

function SetPlayerLevelSameAsParty(newPlayerHandle) {
	if (newPlayerHandle == null) return;

	local partyLv = CMND_GET_PARTY_LV();

	if (partyLv < 1) {
		partyLv = 1;
	}

	if (partyLv > 1) {
		partyLv += 1;
	}

	if (partyLv > 99) {
		partyLv = 99;
	}

	CMND_SET_LV(newPlayerHandle, partyLv);
}

//////// Utility logic end ////////

//////// Swap Uniform logic start ////////

function SwapUniform(teamID) {

	local teamIDOpponent = 1 - teamID;
    local uniformTeam = CMND_BTL_GET_UNIFORM(teamID, 0);
	local uniformTeamOpponent = CMND_BTL_GET_UNIFORM(teamIDOpponent, 0);

    if (uniformTeam != null) {
        for (local playerIndex = 0; playerIndex < 16; playerIndex++) {
            local uniformNum = CMND_BTL_GET_UNIFORM_NUM(teamID, playerIndex);
            local isAwayKit = CMND_BTL_IS_AWAY_KIT(teamID, playerIndex);
            CMND_BTL_CHANGE_UNIFORM(teamID, playerIndex, uniformTeam, !isAwayKit, uniformNum);
        }
		if (uniformTeam == uniformTeamOpponent) {
			for (local playerIndex = 0; playerIndex < 16; playerIndex++) {
				local uniformNumOpponent = CMND_BTL_GET_UNIFORM_NUM(teamIDOpponent, playerIndex);
				local isAwayKit = CMND_BTL_IS_AWAY_KIT(teamIDOpponent, playerIndex);
				CMND_BTL_CHANGE_UNIFORM(teamIDOpponent, playerIndex, uniformTeamOpponent, !isAwayKit, uniformNumOpponent);
			}
		}
	}
}

function GiveSpecialUniformToPlayer(teamID) {

    local uniformTeam = CMND_BTL_GET_UNIFORM(teamID, 0);
	local isAwayKit = CMND_BTL_IS_AWAY_KIT(teamID, 0);

    if (uniformTeam != null) {
		if (uniformTeam == 2) {
			CMND_BTL_CHANGE_UNIFORM(teamID, "para_cp0010", 903, isAwayKit, 0);
			CMND_BTL_CHANGE_UNIFORM(teamID, "para_cp0828", 903, isAwayKit, 0);
			CMND_BTL_CHANGE_UNIFORM(teamID, "para_cp0865", 903, isAwayKit, 0);
		}
		if (uniformTeam == 1) {
			CMND_BTL_CHANGE_UNIFORM(teamID, "para_cp0002", 2050, isAwayKit);
			CMND_BTL_CHANGE_UNIFORM(teamID, "para_cp0005", 2053, isAwayKit);
			CMND_BTL_CHANGE_UNIFORM(teamID, "para_cp0006", 2051, isAwayKit);
			CMND_BTL_CHANGE_UNIFORM(teamID, "para_cp0007", 2052, isAwayKit);
			CMND_BTL_CHANGE_UNIFORM(teamID, "para_cp0008", 24, isAwayKit);
			CMND_BTL_CHANGE_UNIFORM(teamID, "para_cp0820", 24, isAwayKit);
			CMND_BTL_CHANGE_UNIFORM(teamID, "para_cp0824", 2053, isAwayKit);
			CMND_BTL_CHANGE_UNIFORM(teamID, "para_cp0830", 24, isAwayKit);
			CMND_BTL_CHANGE_UNIFORM(teamID, "para_cp0865", 24, isAwayKit);
			CMND_BTL_CHANGE_UNIFORM(teamID, "para_cp0870", 24, isAwayKit);
        }
		if (uniformTeam == 207) {
			CMND_BTL_CHANGE_UNIFORM(teamID, "para_cp0356", 9207, isAwayKit);
			CMND_BTL_CHANGE_UNIFORM(teamID, "para_cp0832", 9207, isAwayKit);
			CMND_BTL_CHANGE_UNIFORM(teamID, "para_cp0833", 9207, isAwayKit);
		}
		if (uniformTeam == 212) {
			CMND_BTL_CHANGE_UNIFORM(teamID, "para_cp0060", 9212, isAwayKit);
			CMND_BTL_CHANGE_UNIFORM(teamID, "para_cp0818", 9212, isAwayKit);
			CMND_BTL_CHANGE_UNIFORM(teamID, "para_cp0826", 9212, isAwayKit);
		}
		if (uniformTeam == 213) {
			CMND_BTL_CHANGE_UNIFORM(teamID, "para_cp0492", 9213, isAwayKit);
			CMND_BTL_CHANGE_UNIFORM(teamID, "para_cp0862", 9213, isAwayKit);
			CMND_BTL_CHANGE_UNIFORM(teamID, "para_cp2019", 9213, isAwayKit);
		}
		if (uniformTeam == 220) {
			CMND_BTL_CHANGE_UNIFORM(teamID, "para_cp0005", 223, isAwayKit);
			CMND_BTL_CHANGE_UNIFORM(teamID, "para_cp0824", 223, isAwayKit);
		}
	}
}

function checkAwayKitCompatibilty(uniformTeam, uniformTeamCSGlx, uniformTeamOpponent, isAwayKitOpponent) {

	if (uniformTeamCSGlx == uniformTeamOpponent) {
		return 1;
	} else if (uniformTeam != uniformTeamOpponent && isAwayKitOpponent == true) {
		return 1;
	} else {
		return 0;
	}

}

function GiveChronoStonesGalaxyUniform(teamID) {

	local teamIDOpponent = 1 - teamID;
    local uniformTeam = CMND_BTL_GET_UNIFORM(teamID, 0);
	local uniformTeamOpponent = CMND_BTL_GET_UNIFORM(teamIDOpponent, 0);

	local isAwayKitOpponent = CMND_BTL_IS_AWAY_KIT(teamIDOpponent, 0);

	local chrono_stones = {
		[1]   = 201,
		[2]   = 202,
		[3]   = 204,
		[4]   = 205,
		[5]   = 207,
		[6]   = 208,
		[7]   = 210,
		[8]   = 211,
		[10]  = 212,
		[11]  = 213,
		[12]  = 214,
		[14]  = 215,
		[15]  = 216,
		[16]  = 217,
		[17]  = 218,
		[18]  = 222,
		[19]  = 221,
		[20]  = 219,
		[21]  = 251,
		[22]  = 252,
		[23]  = 253,
		[101] = 254,
		[102] = 255,
		[103] = 256,
		[104] = 257,
		[105] = 258,
		[106] = 259,
		[107] = 260,
		[108] = 261,
		[109] = 262,
		[110] = 263,
		[111] = 264
	};

	local galaxy = {
		[1]   = 220,
		[2]   = 302,
		[3]   = 303,
		[4]   = 304,
		[5]   = 305,
		[6]   = 306,
		[7]   = 307,
		[8]   = 308,
		[10]  = 309,
		[11]  = 310,
		[12]  = 311,
		[14]  = 312,
		[15]  = 313,
		[16]  = 314,
		[17]  = 315,
		[18]  = 316,
		[19]  = 317,
		[20]  = 318,
		[21]  = 354,
		[22]  = 355,
		[23]  = 356,
		[101] = 357,
		[102] = 358,
		[103] = 359,
		[104] = 360,
		[105] = 361
	};

	if (uniformTeam in chrono_stones && CMND_GET_GLOBAL_BIT_FLAG(1751)) {

		for (local playerIndex = 0; playerIndex < 16; playerIndex++) {
			local uniformNum = CMND_BTL_GET_UNIFORM_NUM(teamID, playerIndex);
			local isAwayKit = CMND_BTL_IS_AWAY_KIT(teamID, playerIndex);
			CMND_BTL_CHANGE_UNIFORM(teamID, playerIndex, chrono_stones[uniformTeam], isAwayKit, uniformNum);
		}

		local isAwayKitOpponentVerified = checkAwayKitCompatibilty(uniformTeam, chrono_stones[uniformTeam], uniformTeamOpponent, isAwayKitOpponent);

		for (local playerIndex = 0; playerIndex < 16; playerIndex++) {
			local uniformNumOpponent = CMND_BTL_GET_UNIFORM_NUM(teamIDOpponent, playerIndex);
			CMND_BTL_CHANGE_UNIFORM(teamIDOpponent, playerIndex, uniformTeamOpponent, isAwayKitOpponentVerified, uniformNumOpponent);
		}

	} else if (uniformTeam in galaxy && CMND_GET_GLOBAL_BIT_FLAG(1752)) {

		for (local playerIndex = 0; playerIndex < 16; playerIndex++) {
			local uniformNum = CMND_BTL_GET_UNIFORM_NUM(teamID, playerIndex);
			local isAwayKit = CMND_BTL_IS_AWAY_KIT(teamID, playerIndex);
			CMND_BTL_CHANGE_UNIFORM(teamID, playerIndex, galaxy[uniformTeam], isAwayKit, uniformNum);
		}

		local isAwayKitOpponentVerified = checkAwayKitCompatibilty(uniformTeam, galaxy[uniformTeam], uniformTeamOpponent, isAwayKitOpponent);

		for (local playerIndex = 0; playerIndex < 16; playerIndex++) {
			local uniformNumOpponent = CMND_BTL_GET_UNIFORM_NUM(teamIDOpponent, playerIndex);
			CMND_BTL_CHANGE_UNIFORM(teamIDOpponent, playerIndex, uniformTeamOpponent, isAwayKitOpponentVerified, uniformNumOpponent);
		}

	}

}

//////// Swap Uniform logic end ////////