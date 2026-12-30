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
	local hocusStandEvent = CreateEvHiMdlForMatch("hocus", isEvUpperDisp, "para_cp0250");
	local pocusStandEvent = CreateEvHiMdlForMatch("pocus", isEvUpperDisp, "para_cp0251");

	SetHiMdlPosAndMotID(hocusStandEvent, EV_CHARA_POS_RIGHT, [
		71,
		5,
		3
	], "cp0250");
	SetHiMdlPosAndMotID(pocusStandEvent, EV_CHARA_POS_LEFT, [
		71,
		5,
		3
	], "cp0251");

	StandEventCharaFadeWait([hocusStandEvent], 1.0);
	StartBrightFade(SCREEN_A, 0.0, 30);
	StartStandEvent();
	CMND_MESWIN_LOCK();
	CreateSpeech("ev100", 0, true);
	StandEventCharaFadeWait([pocusStandEvent], 1.0);
	StandEventCharaFadeWait([hocusStandEvent], 0.0);
	CreateSpeech("ev150");
	StartBrightFade(SCREEN_A, -1.0, EV_FADE_SLOW);
	CMND_DELETE_CHARA(hocusStandEvent);
	CMND_DELETE_CHARA(pocusStandEvent);
	CMND_MESWIN_UNLOCK();
	EndStandEvent();
	EndScEvent(isEvUpperDisp, scEvHdl);
}