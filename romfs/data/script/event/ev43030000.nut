SPrint("Event \x0090\x00ed\x0093\x00ac\x008c\x00e3\x008bN\x0082\x00ab\x008f\x00e3\x0082\x00aa\x0082\x00e8 -- ev43030000");
Event <- function ()
{
	local hMapSnd = CMND_SND_GET_BGM_SNDID();
	CMND_SND_STOP(hMapSnd, 30);

	while (CMND_SND_IS_PLAYING(hMapSnd))
	{
		suspend();
	}

	local hEvSnd = CMND_SND_OPEN_BGM("J_17");

	while (CMND_SND_IS_LOADING(hEvSnd))
	{
		suspend();
	}

	local isEvUpperDisp = 1;
	local scEvHdl = [
		0,
		0,
		0
	];
	StartScEvent(isEvUpperDisp, scEvHdl);
	ScEventWazaMapScale();
	local hCam = CMND_GET_ACT_CAMERA();
	CamCtrlInit(hCam);
	CamCtrlSetPosRef(hCam, [
		ToScaleWazaMap(-68.699997),
		50.799999,
		ToScaleWazaMap(170.5),
		ToScaleWazaMap(-7.1999998),
		6.0,
		ToScaleWazaMap(14.6)
	]);
	local mcrc = CMND_GET_PT_TOP_CHARA_CRC();
	local crc = CMND_BTL_GET_ADD_MEMBER_CRC();
	local hNakamaL = CreateEvLowMdlForMatch("\x0082\x00c8\x0082\x00a9\x0082\x00dcL", isEvUpperDisp, crc);
	local hTenmaL = CMND_CREATE_CHARA(6, "\x0082\x00be\x0082\x00ea\x0082\x00a9", "dmmy", mcrc, isEvUpperDisp, false, false, 2);
	SetCharaPosAndMotName(hNakamaL, [
		ToScaleWazaMap(-18.700001),
		2.5,
		ToScaleWazaMap(-107.8),
		0
	], "\x0097\x00a7\x0082\x00bf01");
	SetCharaPosAndMotName(hTenmaL, [
		ToScaleWazaMap(0.5),
		2.5,
		ToScaleWazaMap(40.200001),
		180
	], "\x0097\x00a7\x0082\x00bf01");
	WaitLoading(hNakamaL);
	WaitLoading(hTenmaL);
	CMND_SET_ENABLE(hNakamaL, true);
	CMND_SET_ENABLE(hTenmaL, true);
	CMND_CHR_POS_VAL_TRG(hNakamaL, [
		ToScaleWazaMap(-3.5999999),
		2.5,
		ToScaleWazaMap(-22.6)
	], 999, 0, EV_MINI_CHARA_MOVE_SPEED_WALK);
	CMND_SND_PLAY(hEvSnd);
	StartBrightFade(SCREEN_A, 0.0, 30.0);

	while (CMND_CHR_POS_VAL_IS_MOVING(hNakamaL))
	{
		suspend();
	}

	CMND_SET_MOTION(hNakamaL, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b03");
	WaitFrame(60);

	while (1)
	{
		CMND_MESSAGE_REPLACE_CHARA(0, crc, true);
		CreateSpeech("scr_wu_0001");
		local ret = CMND_MESWIN_GET_SEL();

		if (ret == 0)
		{
			CMND_SET_MOTION(hTenmaL, "\x0082\x00a4\x0082\x00c8\x0082\x00b8\x0082\x00ad01");
			WaitFrame(40);
			CMND_SET_ICON_TO_CHARA(hNakamaL, "\x0083\x008b\x0083\x0093\x0083\x008b\x0083\x009301");
			CMND_SET_MOTION(hNakamaL, "\x008a\x00ec\x0082\x00d101", 2);
			WaitFrame(100);
			CMND_SET_MOTION(hNakamaL, "\x0097\x00a7\x0082\x00bf01");
			StartBrightFade(SCREEN_AB, -1.0, 30.0);
			local now_draw_off_bit = CMND_GET_DRAW_OFF_BIT();
			local now_pause_bit = CMND_GET_PAUSE_BIT();
			CMND_SET_DRAW_OFF_BIT(now_draw_off_bit | OFF_RPG_MINIMAP);
			CMND_SET_PAUSE_BIT(now_pause_bit | OFF_RPG_MINIMAP);
			CMND_MAKE_CHILD_MENU_SCENE("AddMember", crc);
			suspend();

			while (CMND_IS_RUN_CHILD_SCENE())
			{
				suspend();
			}

			if (CMND_GET_GLOBAL_BIT_FLAG(1749)) {
				// try to get the player handle from crc charabase
				local newPlayerHandle = CMND_GET_PARTY_HANDLE(crc);

				if (newPlayerHandle) {
					SetPlayerLevelSameAsParty(newPlayerHandle);
				}
			}

			CMND_SET_DRAW_OFF_BIT(now_draw_off_bit);
			CMND_SET_PAUSE_BIT(now_pause_bit);
			break;
		}
		else
		{
			CMND_SET_MOTION(hNakamaL, "\x0094\x00df\x0082\x00b5\x0082\x00de01");
			WaitFrame(40);
			CreateSpeech("scr_wu_0002");
			ret = CMND_MESWIN_GET_SEL();

			if (ret == 0)
			{
				CMND_SET_MOTION(hNakamaL, "\x0094\x00df\x0082\x00b5\x0082\x00de03");
				WaitFrame(40);
				break;
			}
			else
			{
				CMND_SET_MOTION(hNakamaL, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b03");
			}
		}

		suspend();
	}

	local hEvSnd2 = CMND_SND_GET_BGM_SNDID();
	CMND_SND_CLOSE(hEvSnd2, 30);
	StartBrightFade(SCREEN_A, -1.0, 50);
	SetExitRpgCamera();
	CamCtrlExit();
	CMND_DELETE_CHARA(hNakamaL);
	ScEventWazaMapScale(1.0);
	local defBgmID = CMND_SND_GET_DEF_BGMID();
	local hMapSnd2 = CMND_SND_OPEN_BGM(defBgmID);

	while (CMND_SND_IS_LOADING(hMapSnd2))
	{
		suspend();
	}

	CMND_SND_PLAY(hMapSnd);
	EndScEvent(isEvUpperDisp, scEvHdl);
};

