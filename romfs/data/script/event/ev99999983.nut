class Move {
    constructor(_name = "", _hash = "", _rank = "") {
        name = _name;
		hash = _hash;
		rank = _rank;
    }

	name = "";
	hash = "";
	rank = "";
};

movesUZ <- [
    Move("Ange des neiges", "ihd0070", "UZ"),
    Move("Tacle puissance 3", "ihd0071", "UZ"),
    Move("Mains du colosse", "ihk0061", "UZ"),
    Move("Arrêt Céleste", "ihk0062", "UZ"),
    Move("Main magique (terre)", "ihk0063", "UZ"),
    Move("Main magique (bois)", "ihk0064", "UZ"),
    Move("Main céleste (bois)", "ihk0065", "UZ"),
    Move("Main céleste (feu)", "ihk0066", "UZ"),
    Move("Muraille infinie", "ihk0067", "UZ"),
    Move("Morsure sauvage", "ihk0068", "UZ"),
    Move("Poing de la justice", "ihk0069", "UZ"),
    Move("Main de l'âme", "ihk0070", "UZ"),
    Move("Détriplement", "iho0070", "UZ"),
    Move("Champ d'énergie", "iho0071", "UZ"),
    Move("Tempête de feu", "ihs0127", "UZ"),
    Move("Foudre", "ihs0128", "UZ"),
    Move("Flèche céleste", "ihs0129", "UZ"),
    Move("Excalibur", "ihs0130", "UZ"),
    Move("Rayon X", "ihs0131", "UZ"),
    Move("Legende suprême", "ihs0777", "UZ"),
	Move("Tornade du dragon (feu)", "ihs0132", "UZ"),
]

hMapSnd <- null;
bgm <- null;
gachaman <- null;
ctrlHdl <- null;

Event <- function ()
{
	// Stop to play currently BGM
	hMapSnd = CMND_SND_GET_BGM_SNDID();
	CMND_SND_STOP(hMapSnd, 30);

	// Prepare the new BGM
	bgm = CMND_SND_OPEN_BGM("M_134");
	while (CMND_SND_IS_LOADING(bgm))
	{
		suspend();
	}

	CMND_SND_PLAY(bgm);

	gachaman = CMND_GET_CHARA_HANDLE(GET_HANDLE_TYPE_NPC, "gachaman")

	local body_turn = CMND_TALK_START(gachaman);
	local is_turn = false;

	if (body_turn == 1)
	{
		is_turn = true;
	}

	ctrlHdl = CMND_GET_CHARA_HANDLE(1, true);
	CMND_CHR_TURN_NORMAL_TALK(ctrlHdl, gachaman, 0.0, 15.0, true);

	if (is_turn)
	{
		CMND_CHR_TURN_NORMAL_TALK(gachaman, ctrlHdl, 0.0, 15.0, true);
	}


	while (true)
	{
		local loop_ctrl = CMND_CHR_POS_VAL_IS_MOVING(ctrlHdl);
		local loop_npc = CMND_CHR_POS_VAL_IS_MOVING(gachaman);

		if (!loop_ctrl)
		{
			CMND_SET_MOTION(ctrlHdl, "\x0097\x00a7\x0082\x00bf01");
		}


		if (!loop_npc)
		{
			CMND_SET_MOTION(gachaman, "立ち01会話01");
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
		CMND_SET_TALK_MOTION(gachaman, true);
	}

	if (CMND_IS_HAVE_ITEM(CMND_GET_HASH("ira0016")))
	{
		Gacha_FreeMulti();
	} else
	{
		CreateSpeech("gacha_talk_locked");
	}

	playersCS.clear();
	movesCS.clear();

	collectgarbage();
};

Gacha_FreeMulti <- function ()
{
	CreateSpeech("gacha_free_talk");

	local gachaConfirmQuestion = CMND_MESWIN_GET_SEL();

	if (gachaConfirmQuestion == 0)
	{
		GachaSummon.Moves = GetRandomMove();
		GachaSummon.Status = true;
		GachaSummon.Type = "technique";
		GachaSummon.Map = "mr14b03";
		GachaSummon.Pos = [-420, 0, -91, -90];
		GachaSummon.SummonNumber = 1;

		CMND_DEL_ITEM("ira0016", 1);

		CMND_SND_CLOSE(bgm, 30);
		ReserveMapJump("mr10b01g", [
			0,
			0,
			0,
			0
		], true);
	} else {
		CreateSpeech("gacha_talk_refused");

		// End event
		CMND_SND_CLOSE(bgm, 30);
		StartBrightFade(SCREEN_AB, -1.0, EV_FADE_SLOW);
		CMND_SET_ENABLE(gachaman, true);
		CMND_SET_ENABLE(ctrlHdl, true);
		SetDrawAndPause(true);
		SetExitRpgCamera();
		CamCtrlExit();

		local defBgmID = CMND_SND_GET_DEF_BGMID();
		local hMapSnd = CMND_SND_OPEN_BGM(defBgmID);

		while (CMND_SND_IS_LOADING(hMapSnd))
		{
			suspend();
		}

		CMND_SND_PLAY(hMapSnd);
	}
};

GetRandomMove <- function ()
{
    local index = CMND_RANDOM(movesUZ.len());
    return [ movesUZ[index] ];
}