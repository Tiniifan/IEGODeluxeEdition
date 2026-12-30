SPrint("Event Dark Emperors vs Raimon - Shadow awakens -- ev62000009");

// Dark Emperors (user team)
shadow <- "para_cp2045";
kevin <- "para_cp2047";

isEvUpperDisp <- 1;

CreateStandModel <- function ( _name, _paramID, _team, _stdPos, _motion )
{
	local hdl = CreateEvHiMdlForMatch(_name, isEvUpperDisp, _paramID, _team);
	WaitLoading(hdl);
	SetHiMdlPosAndMotID(hdl, _stdPos, _motion, _paramID.slice(5));
	return hdl;
};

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

UnlockMessage <- function ( _paramID, _skillID )
{
	local hBGM = CMND_SND_GET_BGM_SNDID();
	CMND_SND_STOP(hBGM, 30);
	local hJingle = CMND_SND_OPEN_EVENT("J_08");

	while (CMND_SND_IS_PLAYING(hBGM))
	{
		suspend();
	}

	WaitFrame(30);

	while (CMND_SND_IS_LOADING(hJingle))
	{
		suspend();
	}

	CMND_SND_PLAY(hJingle);
	CMND_RESET_TALK_CHARA();
	CMND_MESSAGE_REPLACE_CHARA(0, CMND_GET_HASH(_paramID), true, false);
	CMND_MESSAGE_REPLACE_SKILL(0, _skillID);
	CreateSpeech("sysmes-Skill-00001");

	while (CMND_SND_IS_PLAYING(hJingle))
	{
		suspend();
	}

	CMND_SND_PLAY(hBGM, 1.0, 30);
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

	// Shadow is not in the match
	local shadowStandEvent = CreateStandModel("shadowStandEvent", shadow, 0, EV_CHARA_POS_LEFT, [11, 3, 3]);
	local kevinStandEvent = CreateStandModel("kevinStandEvent", kevin, 0, EV_CHARA_POS_RIGHT, [71, 3, 3]);
	StandEventCharaFadeWait(shadowStandEvent, 1.0);
	StartBrightFade(SCREEN_A, 0.0, EV_FADE_SLOW);
	StartStandEvent();
	CMND_MESWIN_LOCK();
	CreateSpeech("ev100"); // Shadow Talk
	StandEventCharaFadeWait(kevinStandEvent, 1.0);
	CreateSpeech("ev200", 0, true); // Kevin Talk

	// A strange power wakes up in Shadow
	local auraAliusEffect = CMND_CREATE_CHARA(3, "auraAliusEffect", "data/effect/ega0055.xc", "Talk");
	WaitLoading(auraAliusEffect);
	StartWhiteFadeOut(SCREEN_A, EV_FADE_NORMAL);
	PlayBGM("M_100");
	StandEventCharaFadeWait([shadowStandEvent, kevinStandEvent], 0.0);
	SetHiMdlPosAndMotID(shadowStandEvent, EV_CHARA_POS_CENTER, [71, 3, 3], "cp2045");
	SetCharaPosAndMotName(auraAliusEffect, [
		0,
		-10.5,
		-16.0,
		0
	], "loop");
	CMND_SET_CHARA_SCALE(auraAliusEffect, 0.50);
	StandEventCharaFadeWait(shadowStandEvent, 1.0);
	StandEventCharaFadeWait(auraAliusEffect, 0.50);
	StartWhiteFadeIn(SCREEN_A, 30);
	CreateSpeech("ev300"); // Shadow Talk

	// Shadow and Kevin take turns in the middle
	SetHiMdlPosAndMotID(kevinStandEvent, EV_CHARA_POS_CENTER, [11, 5, 5], "cp2047");

	foreach (talk in [["ev400", false], ["ev500", true], ["ev600", false], ["ev700", true]])
	{
		local isShadow = talk[1];
		StandEventCharaFadeWait([shadowStandEvent, auraAliusEffect, kevinStandEvent], 0.0);

		if (isShadow)
		{
			StandEventCharaFadeWait(shadowStandEvent, 1.0);
			StandEventCharaFadeWait(auraAliusEffect, 0.50);
		}
		else
		{
			StandEventCharaFadeWait(kevinStandEvent, 1.0);
		}

		CreateSpeech(talk[0]); // Shadow or Kevin Talk
	}

	CMND_MESWIN_UNLOCK();
	StandEventCharaFadeWait([shadowStandEvent, auraAliusEffect, kevinStandEvent], 0.0);
	EndStandEvent();
	CMND_DELETE_CHARA(auraAliusEffect);
	CMND_DELETE_CHARA(shadowStandEvent);
	CMND_DELETE_CHARA(kevinStandEvent);
	collectgarbage();

	// Black Storm for Shadow, Dragon Tornado for Kevin
	UnlockMessage(shadow, "whs0139");
	UnlockMessage(kevin, "whs0133");

	// The match music comes back after the event
	StartBrightFade(SCREEN_A, -1.0, EV_FADE_SLOW);
	StopBGM();
	CamCtrlExit();
	EndScEvent(isEvUpperDisp, scEvHdl);
};
