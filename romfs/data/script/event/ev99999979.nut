Event <- function ()
{
    if (!CMND_GET_GLOBAL_BIT_FLAG(1747))
    {
		// si tu veux utiliser le rpg de mark evans
		// utilise local markEvans = CMND_GET_CHARA_HANDLE(GET_HANDLE_TYPE_NPC, "evc0002");
		// ça ne sert à rien de créer un rpg
		// ne détruit pas ce rpg à la fin avec CMND_DELETE_CHARA car sinon ça va le retirer de la map

		StartBrightFade(SCREEN_A, -1.0, 60);
		CMND_RESET_TALK_CHARA();
		local hCam = CMND_GET_ACT_CAMERA();
		CamCtrlInit(hCam);
		CamCtrlSetPosRef(hCam, [
			-40,
			50,
			90,
			-40,
			0,
			0
		]);

		local arionRpg = PlayerToTenmaBgn(902);
		local markEvans = CMND_GET_CHARA_HANDLE(GET_HANDLE_TYPE_NPC, "evc0002");
		local nellyEvans = CMND_GET_CHARA_HANDLE(GET_HANDLE_TYPE_NPC, "evc0001");
		WaitLoading(arionRpg);
		WaitLoading(markEvans);
		WaitLoading(nellyEvans);

		SetCharaPosAndMotName(nellyEvans, [
		-40.2, // X
		0, // Z
		23.2, // Y
		170
		], "立ち07");

		CMND_SET_ENABLE(nellyEvans, true);
		CMND_SET_ENABLE(markEvans, true);

		SetCharaPosAndMotName(arionRpg, [
		-62, // X
		0, // Z
		3.7, // Y
		90
		], "\x008d\x00c0\x0082\x00e902");
		CMND_SET_ENABLE(arionRpg, true);

		EvLowMdlSetLookAtChara_Head(arionRpg, markEvans);
		EvLowMdlSetLookAtChara_Head(markEvans, arionRpg);

		SetDrawAndPause(false);

		StartBrightFade(SCREEN_AB, 0.0, EV_FADE_SLOW);

		CMND_SET_MOTION(markEvans, "\x008d\x00c0\x0082\x00e902\x0089\x00ef\x0098b01");
		CreateSpeech("mark1");
		CMND_SET_MOTION(arionRpg, "\x008d\x00c0\x0082\x00e902\x0089\x00ef\x0098b01");
		CreateSpeech("arion1");
		CMND_SET_MOTION(markEvans, "\x008d\x00c0\x0082\x00e902\x0089\x00ef\x0098b01");
		CreateSpeech("mark2");
		CMND_SET_MOTION(arionRpg, "\x008d\x00c0\x0082\x00e902\x0089\x00ef\x0098b01");
		CreateSpeech("arion2");
		CMND_SET_MOTION(markEvans, "\x008d\x00c0\x0082\x00e902\x0089\x00ef\x0098b01");
		CreateSpeech("mark3");
		CMND_SET_MOTION(arionRpg, "\x008d\x00c0\x0082\x00e902\x0089\x00ef\x0098b01");
		CreateSpeech("arion3");
		CMND_SET_MOTION(markEvans, "\x008d\x00c0\x0082\x00e902\x0089\x00ef\x0098b01");
		CreateSpeech("mark4");
		CreateSpeech("arion4");
		CMND_SET_MOTION(arionRpg, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b03");
		CreateSpeech("arion5");
		CMND_SET_MOTION(markEvans, "\x008d\x00c0\x0082\x00e902\x0089\x00ef\x0098b01");
		CreateSpeech("mark5");
		CMND_SET_MOTION(arionRpg, "\x0097\x00a7\x0082\x00bf01");
		CMND_SET_MOTION(nellyEvans, "\x0097\x00a7\x0082\x00bf07\x0089\x00ef\x0098b03");
		CreateSpeech("nelly1");

		CMND_CHR_TURN_AUTO_TRG(nellyEvans, 0, -90, 1);

		WaitFrame(60);

		CMND_CHR_POS_VAL_TRG(nellyEvans, [
			-54, // X
			0, // Z
			23.2 // Y
		], 999, 0, EV_MINI_CHARA_MOVE_SPEED_WALK);

		while (CMND_CHR_POS_VAL_IS_MOVING(nellyEvans))
		{
			suspend();
		}

		CMND_SET_MOTION(nellyEvans, "\x0097\x00a7\x0082\x00bf01");
		EvLowMdlSetLookAtChara_Head(nellyEvans, arionRpg);
		QuickTurn(arionRpg, nellyEvans, false, true);

		local nellyWalk = function () : ( nellyEvans )
		{
			CMND_CHR_POS_VAL_TRG(nellyEvans, [
				-58, // X
				0, // Z
				12 // Y
			], 999, 0, EV_MINI_CHARA_MOVE_SPEED_WALK);

			// Attendre que le personnage se déplace
			while (CMND_CHR_POS_VAL_IS_MOVING(nellyEvans))
			{
				suspend();
			}

			// Casser le déplacement du personnage

			CMND_SET_MOTION(nellyEvans, "\x0097\x00a7\x0082\x00bf01");
		}

		local arionTourne = function () : ( arionRpg, nellyEvans )
		{
			EvLowMdlSetLookAtChara_Head(arionRpg, nellyEvans);
			QuickTurn(nellyEvans, arionRpg, false, true);
		}

		InitChildThread(2);

		AddChildThread(nellyWalk);
		AddChildThread(arionTourne);

		RunChildThread();

		CreateSpeech("nelly2");
		CMND_SET_MOTION(nellyEvans, "\x0097\x00a7\x0082\x00bf07\x0089\x00ef\x0098b02", 2);
		RunGetItem("ihs0131", 1);
		CreateSpeech("arion6");
		CMND_SET_MOTION(markEvans, "\x008ew\x008d\x00b701");
		CreateSpeech("mark6");

		// Bien laisser cette ligne à la fin pour valider l'event
		CMND_SET_GLOBAL_BIT_FLAG(1747, true);

		StartBrightFade(SCREEN_A, -1.0, EV_FADE_SLOW);
		SetDrawAndPause(true);
		CMND_CHR_WARP_SET(arionRpg, true);
		PlayerToTenmaEnd(arionRpg);
		SetExitRpgCamera();
		CamCtrlExit();
		ReserveMapJump("me01i04s", [
			-58, // X
			0, // Z
			3.7, // Y
			90
		]);
    }
	else
	{
		local markEvans = CMND_GET_CHARA_HANDLE(GET_HANDLE_TYPE_NPC, "evc0002");
		SetTaisenRoad(markEvans, "challengerequest", "scr_br_0013", "M_13");
    }
}