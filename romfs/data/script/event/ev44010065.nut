Event <- function ()
{
	local isEvUpperDisp = 1;
	local scEvHdl = [
		0,
		0,
		0
	];
	StartScEvent(isEvUpperDisp, scEvHdl);
	local hCam = CMND_GET_ACT_CAMERA();
	CamCtrlInit(hCam);
	CamCtrlSetPosRef(hCam, [
		259.70001,
		129.7,
		117.0,
		152.10001,
		92.0,
		54.400002
	]);
	CMND_RESET_TALK_CHARA();
	local hTenmaH;
	hTenmaH = CreateEvHiMdlForMatch("\x0082\x00c4\x0082\x00f1\x0082\x00dcH", isEvUpperDisp, "para_cp0008");
	SetHiMdlPosAndMotID(hTenmaH, EV_CHARA_POS_LEFT, [
		11,
		2,
		2
	], "cp0008");
	StandEventCharaFadeWait([
		hTenmaH
	], 1.0);
	StartBrightFade(SCREEN_A, 0.0, 30.0);
	StartStandEvent();
	CMND_MESWIN_LOCK();
	CreateSpeech("ev710");
	CreateSpeech("ev720");
	CreateSpeech("ev730");
	CMND_MESWIN_UNLOCK();
	StandEventCharaFadeWait([
		hTenmaH
	], 0.0);
	WaitFrame(30);
	CMND_MESWIN_LOCK();
	CMND_MESWIN_UNLOCK();
	StartBrightFade(SCREEN_A, -1.0, 30);
	CMND_DELETE_CHARA(hTenmaH);
	EndStandEvent();
	CamCtrlExit();
	EndScEvent(isEvUpperDisp, scEvHdl);
};

