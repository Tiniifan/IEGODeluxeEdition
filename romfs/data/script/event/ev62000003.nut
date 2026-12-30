SPrint("Event Raimon vs Dark Emperors - Half time -- ev62000003");

halftime_flag <- 30;
second_half_flag <- 31;

STAND_MOTION <- "\x0097\x00a7\x0082\x00bf01"; // 立ち01
RAIMON_UNIFORM <- 219;
DARK_UNIFORM <- 401;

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

HideMapNpcs <- function ()
{
	foreach (npc in ["npc_mark", "npc_nathan", "npc_kevin", "npc_sam", "npc_tim", "npc_tod", "npc_steve", "npc_max", "npc_jim"])
	{
		local hNpc = CMND_GET_CHARA_HANDLE(GET_HANDLE_TYPE_NPC, npc);

		if (hNpc != null && hNpc > 0)
			CMND_SET_ENABLE(hNpc, false);
	}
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

TurnTowards <- function ( _hdlList, _hTarget )
{
	foreach (hdl in _hdlList)
		CMND_CHR_TURN_AUTO_TRG(hdl, _hTarget, 0);

	foreach (hdl in _hdlList)
	{
		while (CMND_CHR_POS_VAL_IS_MOVING(hdl))
		{
			suspend();
		}

		CMND_SET_MOTION(hdl, STAND_MOTION);
	}
};

Event <- function ()
{
	StartBrightFade(SCREEN_AB, -1.0, 0);
	CMND_RESET_TALK_CHARA();

	local firstPlayer = CMND_GET_CHARA_HANDLE(GET_HANDLE_TYPE_CTRL_PC);
	CMND_SET_ENABLE(firstPlayer, false);
	HideMapNpcs();

	// Raimon, next to the bottom goal
	local markRpg = CreateRpgModel("markRpg", 1701, RAIMON_UNIFORM, [30, 0.4, 100, 0]);
	local darrenRpg = CreateRpgModel("darrenRpg", 1761, RAIMON_UNIFORM, [20, 0.4, 106, 0], true);
	local jackRpg = CreateRpgModel("jackRpg", 1703, RAIMON_UNIFORM, [40, 0.4, 106, 0]);
	local judeRpg = CreateRpgModel("judeRpg", 1729, RAIMON_UNIFORM, [23, 0.4, 114, 0]);
	local hurleyRpg = CreateRpgModel("hurleyRpg", 1762, RAIMON_UNIFORM, [37, 0.4, 114, 0]);
	local sueRpg = CreateRpgModel("sueRpg", 1763, RAIMON_UNIFORM, [30, 0.4, 119, 0]);
	local raimonRpg = [markRpg, darrenRpg, jackRpg, judeRpg, hurleyRpg, sueRpg];

	local markSprite = CreateSprite(markRpg, "markSprite");
	local sueSprite = CreateSprite(sueRpg, "sueSprite");
	local hurleySprite = CreateSprite(hurleyRpg, "hurleySprite");
	local judeSprite = CreateSprite(judeRpg, "judeSprite");

	local hCam = CMND_GET_ACT_CAMERA();
	CamCtrlInit(hCam);
	CamCtrlSetPosRef(hCam, [
		62,
		42,
		150,
		30,
		5,
		108
	]);

	SetDrawAndPause(false);
	TurnTowards([darrenRpg, jackRpg, judeRpg, hurleyRpg, sueRpg], markRpg);

	PlayBGM("M_121");
	StartBrightFade(SCREEN_AB, 0.0, EV_FADE_SLOW);
	WaitFrame(30);

	// Raimon talk about the Dark Emperors
	CMND_MESWIN_LOCK();
	CreateSpeech("ev100"); // Mark Talk
	CreateSpeech("ev200"); // Celia Talk
	CreateSpeech("ev300"); // Silvia Talk
	CreateSpeech("ev400"); // Sue Talk
	CMND_DELETE_IMAGE(sueSprite);

	// Hillman has a plan
	PlayBGM("M_117");
	CreateSpeech("ev500"); // Hillman Talk
	CreateSpeech("ev600"); // Mark Talk
	CreateSpeech("ev700"); // Hillman Talk
	CMND_SET_ICON_TO_CHARA(hurleyRpg, "\x0083\x0072\x0083\x0062\x0083\x004e\x0083\x008a01");
	CreateSpeech("ev800"); // Hurley Talk
	CreateSpeech("ev900"); // Hillman Talk
	CreateSpeech("ev1000"); // Hurley Talk
	CreateSpeech("ev1100"); // Jude Talk
	CMND_DELETE_IMAGE(judeSprite);
	CreateSpeech("ev1200"); // Hurley Talk
	CMND_DELETE_IMAGE(hurleySprite);
	CreateSpeech("ev1300"); // Mark Talk
	CMND_MESWIN_UNLOCK();
	CMND_DELETE_IMAGE(markSprite);

	// The Dark Emperors, higher on the pitch
	local nathanRpg = CreateRpgModel("nathanRpg", 2046, DARK_UNIFORM, [30, 0.4, 17, 0]);
	local kevinRpg = CreateRpgModel("kevinRpg", 2047, DARK_UNIFORM, [21, 0.4, 12, 0]);
	local shadowRpg = CreateRpgModel("shadowRpg", 2045, DARK_UNIFORM, [39, 0.4, 12, 0]);
	local maxRpg = CreateRpgModel("maxRpg", 2044, DARK_UNIFORM, [15, 0.4, 5, 0]);
	local steveRpg = CreateRpgModel("steveRpg", 2042, DARK_UNIFORM, [45, 0.4, 5, 0]);
	local feldtRpg = CreateRpgModel("feldtRpg", 2037, DARK_UNIFORM, [30, 0.4, 3, 0], true);
	local darkRpg = [nathanRpg, kevinRpg, shadowRpg, maxRpg, steveRpg, feldtRpg];

	PlayBGM("M_136");
	CamCtrlMoveTo(hCam, 150, [
		62,
		42,
		63,
		30,
		5,
		15
	]);
	WaitCamCtrlMoving(hCam);

	foreach (hdl in raimonRpg)
		CMND_DELETE_CHARA(hdl);

	collectgarbage();

	WaitFrame(20);
	CreateSpeech("ev1400"); // Godric Wyles Talk
	WaitFrame(20);

	// Second half
	StartBrightFade(SCREEN_AB, -1.0, EV_FADE_SLOW);
	CamCtrlExit();

	foreach (hdl in darkRpg)
		CMND_DELETE_CHARA(hdl);

	CMND_SET_TEMP_BIT_FLAG(halftime_flag, false);
	CMND_SET_TEMP_BIT_FLAG(second_half_flag, true);
	EncountEffect();
	CMND_SOCCER_BATTLE("mf24b01c", "btl0318", {});
};
