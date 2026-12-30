SPrint("Event \x0081yS\x0081z\x0082P\x0082R\x008f\x00cd\x0093\x00b1\x0093\x00fc\x0083C\x0083x\x0083\x0093\x0083g2 -- ev42200800");
Event <- function ()
{
	local hMapSnd = CMND_SND_GET_BGM_SNDID();
	CMND_SND_CLOSE(hMapSnd);

	while (CMND_SND_IS_PLAYING(hMapSnd))
	{
		suspend();
	}

	local hEvSnd = CMND_SND_OPEN_BGM("M_91");

	while (CMND_SND_IS_LOADING(hEvSnd))
	{
		suspend();
	}

	local hCam = CMND_GET_ACT_CAMERA();
	CamCtrlInit(hCam);
	CamCtrlSetPosRef(hCam, [
		-434.39999,
		60.099998,
		107.9,
		-363.10001,
		-28.0,
		44.0
	]);
	local hHakuryuL = CreateEvLowMdlForNumber("\x0082\x00cd\x0082\x00ad\x0082\x00e8\x0082\x00e3\x0082\x00a4L", 350, 921);
	local hTsurugiL = CreateEvLowMdlForNumber("\x0082\x00c2\x0082\x00e9\x0082\x00acL", 10, 902);
	local hTenmaL = CMND_GET_CHARA_HANDLE(GET_HANDLE_TYPE_CTRL_PC);
	SetCharaPosAndMotName(hHakuryuL, [
		-263.89999,
		-9.3999996,
		29.5,
		-77
	], "\x0097\x00a7\x0082\x00bf06");
	SetCharaPosAndMotName(hTsurugiL, [
		-331.5,
		-31.5,
		49.299999,
		-87
	], "\x0097\x00a7\x0082\x00bf01");
	WaitLoading(hHakuryuL);
	WaitLoading(hTsurugiL);
	CMND_SET_ENABLE(hHakuryuL, true);
	CMND_SET_ENABLE(hTsurugiL, true);
	CMND_SET_ENABLE(hTenmaL, false);
	SetDrawAndPause(false);
	local hHakuryuH;
	local hTsurugiH;
	CMND_CHR_POS_VAL_TRG(hTsurugiL, [
		-369.89999,
		-31.5,
		52.599998
	], 999, 0, EV_MINI_CHARA_MOVE_SPEED_WALK);
	StartBrightFade(SCREEN_AB, 0.0, EV_FADE_SLOW);
	WaitEvLowMdlMoving(hTsurugiL);
	QuickTurn(hTsurugiL, hHakuryuL, true, true);
	CreateSpeech("ev100s");
	CMND_SND_PLAY(hEvSnd);
	CamCtrlMoveTo(hCam, 60, [
		-330.39999,
		60.099998,
		80.699997,
		-259.20001,
		-28.0,
		16.9
	]);
	WaitFrame(90);
	CreateSpeechHide("ev200s");
	CreateSpeech("ev300s");
	StartBrightFade(SCREEN_A, -1.0, 10.0);
	WaitFrame(10);
	CamCtrlSetPosRef(hCam, [
		-415.39999,
		19.700001,
		102.2,
		-356.79999,
		-30.6,
		47.700001
	]);
	SetCharaPosAndMotName(hHakuryuL, [
		-343.60001,
		-31.5,
		48.700001,
		-90
	], "\x0097\x00a7\x0082\x00bf06");
	SetCharaPosAndMotName(hTsurugiL, [
		-371.20001,
		-31.5,
		42.299999,
		50
	], "\x0097\x00a7\x0082\x00bf01");
	WaitFrame(45);
	StartBrightFade(SCREEN_A, 0.0, 10.0);
	WaitFrame(30);
	StartStandEvent();
	hHakuryuH = CreateEvHiMdlForNumber("\x0082\x00cd\x0082\x00ad\x0082\x00e8\x0082\x00e3\x0082\x00a4H", 350, 921);
	hTsurugiH = CreateEvHiMdlForNumber("\x0082\x00c2\x0082\x00e9\x0082\x00acH", 10, 902);
	SetHiMdlPosAndMotID(hTsurugiH, EV_CHARA_POS_LEFT, [
		11,
		4,
		3
	], "cp0010");
	SetHiMdlPosAndMotID(hHakuryuH, EV_CHARA_POS_RIGHT, [
		61,
		4,
		3
	], "cp0350");
	StandEventCharaFadeWait(hHakuryuH, 1.0);
	CMND_MESWIN_LOCK();
	CreateSpeech("ev400s", 0, true);
	CreateSpeech("ev500s", 0, true);
	CreateSpeech("ev600s", 0, true);
	StandEventCharaFadeWait(hTsurugiH, 1.0);
	CreateSpeech("ev700s");
	CreateSpeech("ev800s", 0, true);
	CreateSpeech("ev900s");
	CreateSpeech("ev1000s", 0, true);
	CMND_MESWIN_UNLOCK();
	StandEventCharaFadeWait([
		hTsurugiH,
		hHakuryuH
	], 0.0);
	EndStandEvent();
	WaitFrame(10);
	CMND_DELETE_CHARA(hTsurugiH);
	CMND_DELETE_CHARA(hHakuryuH);
	CMND_CHR_POS_VAL_TRG(hHakuryuL, [
		-450.70001,
		-31.4,
		56.0
	], 999, 0, EV_MINI_CHARA_MOVE_SPEED_WALK);
	WaitFrame(100);
	CMND_CHR_TURN_AUTO_TRG(hTsurugiL, hHakuryuL, 0, 1);

	while (CMND_CHR_POS_VAL_IS_MOVING(hTsurugiL))
	{
		suspend();
	}

	CMND_SET_MOTION(hTsurugiL, "\x0097\x00a7\x0082\x00bf01");
	WaitFrame(30);
	StartBrightFade(SCREEN_A, -1.0, 60.0);
	WaitFrame(60);
	CamCtrlSetPosRef(hCam, [
		-447.10001,
		-8.1999998,
		72.400002,
		-371.89999,
		-34.200001,
		33.599998
	]);
	CMND_SET_ENABLE(hHakuryuL, false);
	SetCharaPosAndMotName(hTsurugiL, [
		-371.20001,
		-31.5,
		42.299999,
		-90
	], "\x0097\x00a7\x0082\x00bf01");
	StartBrightFade(SCREEN_A, 0.0, EV_FADE_SLOW);
	WaitFrame(30);
	CreateSpeech("ev1100s");
	WaitFrame(15);
	local hEvSnd = CMND_SND_GET_BGM_SNDID();
	CMND_SND_CLOSE(hEvSnd, 60);
	StartBrightFade(SCREEN_AB, -1.0, EV_FADE_SLOW);

	while (CMND_SND_IS_PLAYING(hEvSnd))
	{
		suspend();
	}

	CMND_DELETE_CHARA(hTsurugiL);
	CMND_DELETE_CHARA(hHakuryuL);
	SetDrawAndPause(true);
	CMND_CHR_WARP_SET(hTenmaL, true);
	SetExitRpgCamera();
	CamCtrlExit();
	CMND_MAP_BGM_OFF();
	ReserveMapJump("mr20b05", [
		0,
		0,
		0,
		0
	], true);
};

