function getAnimationPreviewCharacter(selectedPlayers) {
	local mode = "DEF";
	local animationName = "vpa0006";
	local playerModel = 1794;
	local uniform = 363;
	local shoes = 363;
	local gloves = 363;
	local succes = false;
	local majin = false;
	local map = "mv01b01";

	local eCount = 0;
	local dCount = 0;
	local cCount = 0;
	local bCount = 0;
	local aCount = 0;
	local sCount = 0;
	local zCount = 0;

    foreach (player in selectedPlayers) {
        if (player.rank == "E") {
            eCount += 1;
        } else if (player.rank == "D") {
            dCount += 1;
        } else if (player.rank == "C") {
            cCount += 1;
        } else if (player.rank == "B") {
            bCount += 1;
        } else if (player.rank == "A") {
            aCount += 1;
        } else if (player.rank == "S") {
            sCount += 1;
        } else if (player.rank == "Z") {
            zCount += 1;
        }
    }

	if (zCount > 0) {
		// Soul Hand
		mode = "DEF";
		animationName = "whk0070";
		playerModel = 1794;
		uniform = 363;
        shoes = 363;
	    gloves = 363;
		succes = true;
		map = "mv10b01";
	} else if (sCount > 0) {
		// God Hand X
		mode = "DEF";
		animationName = "whk0030";
		playerModel = 1794;
		uniform = 363;
        shoes = 363;
	    gloves = 363;
		succes = true;
		map = "mv10b01"
	} else if (aCount > 0) {
		// God Hand (Fire)
		mode = "DEF";
		animationName = "whk0066";
		playerModel = 1794;
		uniform = 363;
        shoes = 363;
	    gloves = 363;
		succes = true;
		map = "mv02b11";
	} else if (bCount > 0) {
		// Training catch succes
		mode = "ATK";
		animationName = "vta0007";
		playerModel = 1794;
		uniform = 363;
        shoes = 363;
	    gloves = 363;
		succes = true;
		map = "mt01b07";
	} else {
		// Training catch failed
		mode = "ATK";
		animationName = "vta0007";
		playerModel = 1794;
		uniform = 363;
        shoes = 363;
	    gloves = 363;
		succes = false;
		map = "mt01b07";
	}

	local off_bit = CMND_GET_DRAW_OFF_BIT();
	CMND_SET_DRAW_OFF_BIT(off_bit | OFF_RPG);

	CMND_INIT_SKILL_SCRIPT();
	GachaSummon.GachaAnimation += 1;

	// Perform gacha animation
	SetChrPrmDetailForSkillScript(mode, 1, playerModel, uniform, true, true, shoes, gloves, 1);
	RunSkillScript(animationName, map, 0, 0, succes, false);

	// Enable map
	CMND_SET_DRAW_OFF_BIT(off_bit);
}

function getAnimationPreviewMove(selectedMoves) {
	local mode = "ATK";
	local animationName = "vta0001";
	local playerModel = 1710;
    local shoes = 219;
	local gloves = 219;
    local number = 10;
	local uniform = 219;
	local succes = false;
	local majin = false;
	local map = "mt01b01";
	local isGoalkeeper = false;

	local eCount = 0;
	local dCount = 0;
	local cCount = 0;
	local bCount = 0;
	local aCount = 0;
	local sCount = 0;
	local zCount = 0;
	local uzCount = 0;

    foreach (move in selectedMoves) {
        if (move.rank == "E") {
            eCount += 1;
        } else if (move.rank == "D") {
            dCount += 1;
        } else if (move.rank == "C") {
            cCount += 1;
        } else if (move.rank == "B") {
            bCount += 1;
        } else if (move.rank == "A") {
            aCount += 1;
        } else if (move.rank == "S") {
            sCount += 1;
        } else if (move.rank == "Z") {
            zCount += 1;
        } else if (move.rank == "UZ") {
            uzCount += 1;
        }
    }

	if (uzCount > 0) {
		// Prime Legend
		mode = "ATK";
		animationName = "whs0777";
		playerModel = 1729;
		uniform = 219;
        shoes = 219;
		gloves = 219;
        number = 14;
		isGoalkeeper = false;
		succes = true;
		map = "mv10b01";
	} else if (zCount > 0) {
		// X Blast
		mode = "ATK";
		animationName = "whs0131";
		playerModel = 1794;
		uniform = 363;
        shoes = 363;
		gloves = 363;
        number = 1;
		isGoalkeeper = true;
		succes = true;
		map = "mv10b01";
	} else if (sCount > 0) {
		// Excalibur
		mode = "ATK";
		animationName = "whs0130";
		playerModel = 1784;
		uniform = 364;
        shoes = 16;
        number = 10;
		isGoalkeeper = false;
		succes = true;
		map = "mv10b01"
	} else if (aCount > 0) {
		// Odin sword
		mode = "ATK";
		animationName = "whs0077";
		playerModel = 1791;
		uniform = 219;
        shoes = 219;
        number = 17;
		isGoalkeeper = false;
		succes = true;
		map = "mv10b01";
	} else if (bCount > 0) {
		// Training kick succes
		mode = "ATK";
		animationName = "vta0001";
		local rnd = CMND_RANDOM(3);
		if (rnd == 0)
		{
			// Hector
			playerModel = 1794;
			uniform = 363;
        	shoes = 363;
        	number = 1;
			isGoalkeeper = true;
			gloves = 363;
		} else if (rnd == 1)
		{
			// Edgar
			playerModel = 1784;
			uniform = 364;
        	shoes = 16;
        	number = 10;
			isGoalkeeper = false;
		} else
		{
			// Paolo
			playerModel = 1791;
			uniform = 219;
        	shoes = 219;
        	number = 17;
			isGoalkeeper = false;
		}
		succes = true;
		map = "mt01b01";
	} else {
		// Training kick failed
		mode = "ATK";
		animationName = "vta0001";
		local rnd = CMND_RANDOM(3);
		if (rnd == 0)
		{
			// Hector
			playerModel = 1794;
			uniform = 363;
        	shoes = 363;
        	number = 1;
			isGoalkeeper = true;
			gloves = 363;
		} else if (rnd == 1)
		{
			// Edgar
			playerModel = 1784;
			uniform = 364;
        	shoes = 16;
        	number = 10;
			isGoalkeeper = false;
		} else
		{
			// Paolo
			playerModel = 1791;
			uniform = 219;
        	shoes = 219;
        	number = 17;
			isGoalkeeper = false;
		}
		succes = false;
		map = "mt01b01";
	}

	local off_bit = CMND_GET_DRAW_OFF_BIT();
	CMND_SET_DRAW_OFF_BIT(off_bit | OFF_RPG);

	if (uzCount > 0) {
		CMND_INIT_SKILL_SCRIPT();

		// Add Axel blaze for Prime Legend
		SetChrPrmDetailForSkillScript("ATK", 1, 1710, uniform, true, false, shoes, 1, 10);

		// Perform gacha animation
		SetChrPrmDetailForSkillScript(mode, 2, playerModel, uniform, true, false, shoes, 1, number);
		RunSkillScript(animationName, map, 0, 0, succes, false);
	} else {
		CMND_INIT_SKILL_SCRIPT();

		// Perform gacha animation
		SetChrPrmDetailForSkillScript(mode, 1, playerModel, uniform, true, isGoalkeeper, shoes, gloves, number);
		RunSkillScript(animationName, map, 0, 0, succes, false);
	}

	GachaSummon.GachaAnimation += 1;

	// Enable map
	// CMND_SET_DRAW_OFF_BIT(off_bit);
}

Event <- function ()
{
	// Stop to play currently BGM
	local hMapSnd = CMND_SND_GET_BGM_SNDID();
	CMND_SND_STOP(hMapSnd, 30);

	// Prepare the new BGM
	local bgm = CMND_SND_OPEN_BGM("M_121");
	while (CMND_SND_IS_LOADING(bgm))
	{
		suspend();
	}

	CMND_SND_PLAY(bgm);

	local hCam = CMND_GET_ACT_CAMERA();

	local pos = [
		0,
		0,
		0,
	];

	local ref = [
		0,
		0,
		0,
	];

	CMND_GET_CAMERA_POSREF(hCam, pos, ref);
	pos[2] = pos[2] + 20
	CMND_SET_CAMERA_POS(hCam, pos);

	if (GachaSummon.Type == "technique")
	{
		getAnimationPreviewMove(GachaSummon.Moves);

		CMND_SND_CLOSE(bgm, 30);

		// Prepare the new BGM
		bgm = CMND_SND_OPEN_BGM("M_103");
		while (CMND_SND_IS_LOADING(bgm))
		{
			suspend();
		}

		CMND_SND_PLAY(bgm);

		// Display background image
		local off_bit = CMND_GET_DRAW_OFF_BIT();
		CMND_SET_DRAW_OFF_BIT(off_bit | OFF_RPG);
		local hImg1 = CMND_LOAD_IMAGE("\x0089\x00f1\x0091z\x0097p1", "data/img/bbg01.xi");
		WaitLoading(hImg1);
		CMND_SET_ENABLE(hImg1, true);

		// Enable screen
		StartBrightFade(SCREEN_AB, 0.0, EV_FADE_SLOW);

		for (local i = 0; i < GachaSummon.SummonNumber; i++) {
			CMND_RESET_TALK_CHARA();
			CMND_MESSAGE_REPLACE_ITEM(0, GachaSummon.Moves[i].hash);
			CreateSpeech("text_getmove_" + GachaSummon.Moves[i].rank);
			CMND_ADD_ITEM(GachaSummon.Moves[i].hash, 1);
		}

		// Disable screen
		StartBrightFade(SCREEN_AB, -1.0, EV_FADE_SLOW);

		// Delete background image
		CMND_DELETE_IMAGE(hImg1);
	} else if (GachaSummon.Type == "player")
	{
		getAnimationPreviewCharacter(GachaSummon.Players);

		// Set first player
		local firstPlayer = CMND_GET_CHARA_HANDLE(GET_HANDLE_TYPE_CTRL_PC);
		SetCharaPosAndMotName(firstPlayer, [
			0,
			0,
			20,
			180
		], "\x0097\x00a7\x0082\x00bf01");
		CMND_SET_ENABLE(firstPlayer, false);

		local players = [];
		local auras = [];

		local xPos = -68;

		if (GachaSummon.SummonNumber == 1) {
			xPos = xPos + 15 * 5 - 7;
		}

		for (local i = 0; i < GachaSummon.SummonNumber; i++) {
			local playerModel = GachaSummon.Players[i].hash.slice(7, 11).tointeger();
			local uniform = 901;
			local enableAura = false;
			local enableGKuniform = GachaSummon.Players[i].isGoalkeeper;

			// Generate model
			if (GachaSummon.Players[i].rank == "Z")
			{
				uniform = 1;
				enableAura = true;
			} else if (GachaSummon.Players[i].rank == "S") {
				uniform = 1;
				enableAura = false;
			} else if (GachaSummon.Players[i].rank == "A") {
				uniform = 902;
				enableAura = false;
			} else {
				uniform = 901;
				enableAura = false;
			}

			local newPlayer = CreateEvLowMdlForNumber("player" + i, playerModel, uniform, true, enableGKuniform);

			WaitLoading(newPlayer);
			SetCharaPosAndMotName(newPlayer, [
				xPos,
				0,
				0,
				180
			], "\x0097\x00a7\x0082\x00bf01");
			CMND_SET_ENABLE(newPlayer, true);

			if (enableAura) {
				local spiritAura = CMND_CREATE_CHARA(3, "spiritAura" + i, "data/effect/ega0007.xc", "dmy");
				WaitLoading(spiritAura);
				SetCharaPosAndMotName(spiritAura, [
					xPos,
					0,
					0,
					0
				], "loop");
				CMND_SET_ENABLE(spiritAura, true);
				auras.append(spiritAura);
			} else {
				auras.append(null);
			}

			xPos += 15;
			players.append(newPlayer);
		}

		CMND_SND_CLOSE(bgm, 30);

		// Prepare the new BGM
		bgm = CMND_SND_OPEN_BGM("M_103");
		while (CMND_SND_IS_LOADING(bgm))
		{
			suspend();
		}

		CMND_SND_PLAY(bgm);

		// Enable screen
		StartBrightFade(SCREEN_AB, 0.0, EV_FADE_SLOW);

		WaitFrame(60);

		pos[0] = pos[0] - 70;
		ref[0] = ref[0] - 70;

		if (GachaSummon.SummonNumber == 1) {
			pos[0] = pos[0] + 15 * 5 - 7;
			ref[0] = ref[0] + 15 * 5 - 7;
		}

		CMND_SET_CAMERA_POS(hCam, pos);
		CMND_SET_CAMERA_REF(hCam, ref);

		CamCtrlInit(hCam);

		for (local i = 0; i < GachaSummon.SummonNumber; i++) {
			CMND_CHR_TURN_AUTO_TRG(players[i], 0, 360, 1);
			WaitFrame(60);

			CMND_MESSAGE_REPLACE_CHARA(0, CMND_GET_HASH(GachaSummon.Players[i].hash), true);
			CreateSpeech("text_recruitment_" + GachaSummon.Players[i].rank);
			local recruitQuestion = CMND_MESWIN_GET_SEL();
			if (recruitQuestion == 0)
			{
				StartBrightFade(SCREEN_AB, -1.0, 30.0);
				local now_draw_off_bit = CMND_GET_DRAW_OFF_BIT();
				local now_pause_bit = CMND_GET_PAUSE_BIT();
				CMND_SET_DRAW_OFF_BIT(now_draw_off_bit | OFF_RPG_MINIMAP);
				CMND_SET_PAUSE_BIT(now_pause_bit | OFF_RPG_MINIMAP);
				CMND_MAKE_CHILD_MENU_SCENE("AddMember", CMND_GET_HASH(GachaSummon.Players[i].hash));
				suspend();

				while (CMND_IS_RUN_CHILD_SCENE())
				{
					suspend();
				}

				CMND_SET_DRAW_OFF_BIT(now_draw_off_bit);
				CMND_SET_PAUSE_BIT(now_pause_bit);
				StartBrightFade(SCREEN_AB, 0.0, EV_FADE_SLOW);

				local playerInParty = CMND_GET_PARTY_HANDLE(GachaSummon.Players[i].hash);
				if (playerInParty)
				{
					// Unlock avatar if player has avatar
					if (GachaSummon.Players[i].hasAvatar)
					{
						CMND_SET_AVATAR_ENABLE(playerInParty, true);
					}

					// If this flag is true, it means that the user has enabled level sharing between party
					if (CMND_GET_GLOBAL_BIT_FLAG(1749)) {
						SetPlayerLevelSameAsParty(playerInParty);
					}

					local player = players[i];
					local playerMove = function () : ( player )
					{
						WaitFrame(1);
						local playerLocation = [
							0,
							0,
							0,
							0
						];
						CMND_GET_POSRY(player, playerLocation);
						CMND_CHR_POS_VAL_TRG(player, [
							playerLocation[0],
							playerLocation[1],
							playerLocation[2] + 10
						], 999, 0, EV_MINI_CHARA_MOVE_SPEED_WALK);

						while (CMND_CHR_POS_VAL_IS_MOVING(player))
						{
							suspend();
						}

						CMND_SET_MOTION(player, "\x0083K\x0083b\x0083c\x0097\x00a7\x0082\x00bf01");
					};

					local aura = auras[i];
					local auraMove = function () : ( aura )
					{
						if (aura != null)
						{
							WaitFrame(1);
							local auraLocation = [
								0,
								0,
								0,
								0
							];
							CMND_GET_POSRY(aura, auraLocation);
							CMND_CHR_POS_VAL_TRG(aura, [
								auraLocation[0],
								auraLocation[1],
								auraLocation[2] + 10
							], 999, 0, EV_MINI_CHARA_MOVE_SPEED_WALK);

							while (CMND_CHR_POS_VAL_IS_MOVING(aura))
							{
								suspend();
							}
						} else {
							WaitFrame(1);
						}
					};

					InitChildThread(2);
					AddChildThread(playerMove);
					AddChildThread(auraMove);
					RunChildThread();
				} else
				{
					CMND_SET_ICON_TO_CHARA(players[i], "\x0083r\x0083b\x0083N\x0083\x008a01");
				}
			} else {
				CMND_SET_MOTION(players[i], "\x0094\x00df\x0082\x00b5\x0082\x00de01", 0, 0);
			}

			if (i < 9) {
				pos[0] = pos[0] + 15;
				ref[0] = ref[0] + 15;
				CamCtrlMoveTo(hCam, 80, [
					pos[0],
					pos[1],
					pos[2],
					ref[0],
					ref[1],
					ref[2]
				]);
			}
		}

		// Disable screen
		StartBrightFade(SCREEN_AB, -1.0, EV_FADE_SLOW);

		// Delete resource used
		for (local i = 0; i < GachaSummon.SummonNumber; i++) {
			CMND_DELETE_CHARA(players[i]);

			if (auras[i] != null) {
				CMND_DELETE_CHARA(auras[i]);
			}
		}
	}

	// Reset gacha
	GachaSummon.Players = [];
	GachaSummon.Status = false;
	GachaSummon.Type = "";

	ReserveMapJump(GachaSummon.Map, GachaSummon.Pos, false);
};