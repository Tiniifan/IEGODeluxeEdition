SPrint("Event \x0081\x00a1\x0082P\x008f\x00cd\x008aJ\x008en\x0083C\x0083x\x0083\x0093\x0083g -- ev42010100");
Event <- function ()
{
	StartBrightFade(SCREEN_A, -1.0, 30);
	local hCam = CMND_GET_ACT_CAMERA();
	CamCtrlInit(hCam);
	CamCtrlSetPosRef(hCam, [
		75,
		75,
		75,
		-10,
		0,
		0
	]);

	local arionRpg = PlayerToTenmaBgn(902);
	local damienRpg = CreateEvLowMdlForNumber("damienRpg", 1520, 111, false, false);
	local whispRpg = CreateEvLowMdlForNumber("whispRpg", 1526, 111, false, false);
	local forgeRpg = CreateEvLowMdlForNumber("forgeRpg", 1542, 111, false, false);
	WaitLoading(arionRpg);
	WaitLoading(damienRpg);
	WaitLoading(whispRpg);
	WaitLoading(forgeRpg);

	// Positionner les personnages
	SetCharaPosAndMotName(arionRpg, [
		0, // X
		0, // Z
		20, // Y
		180
	], "\x0097\x00a7\x0082\x00bf01");
	CMND_SET_ENABLE(arionRpg, true);

	SetCharaPosAndMotName(damienRpg, [
		0, // X
		0, // Z
		0, // Y
		0
	], "\x0097\x00a7\x0082\x00bf01");
	CMND_SET_ENABLE(damienRpg, true);

	SetCharaPosAndMotName(whispRpg, [
		-10, // X
		0, // Z
		-20, // Y
		0
	], "\x0097\x00a7\x0082\x00bf01");
	CMND_SET_ENABLE(whispRpg, true);

	SetCharaPosAndMotName(forgeRpg, [
		10, // X
		0, // Z
		-20, // Y
		0
	], "\x0097\x00a7\x0082\x00bf01");
	CMND_SET_ENABLE(forgeRpg, true);

	CMND_SET_MOTION(damienRpg, "\x0097\x00a7\x0082\x00bf04\x0089\x00ef\x0098b01");
	QuickTurn(arionRpg, whispRpg, false, true);
	QuickTurn(arionRpg, forgeRpg, false, true);

	SetDrawAndPause(false);
	StartBrightFade(SCREEN_AB, 0.0, EV_FADE_SLOW);

	CreateSpeech_MatchStart("damien1");
	local ret = CMND_MESWIN_GET_SEL();

	if (ret != 0)
	{
		StartBrightFade(SCREEN_A, -1.0, EV_FADE_SLOW);
		CMND_DELETE_CHARA(damienRpg);
		SetDrawAndPause(true);
		CMND_CHR_WARP_SET(arionRpg, true);
		PlayerToTenmaEnd(arionRpg);
		SetExitRpgCamera();
		CamCtrlExit();
	}
	else
	{
		CMND_TEAM_GP_RECV_ALL();
		CMND_TEAM_TP_RECV_ALL();
		EncountEffect();
		ReserveEvent(60000002);
		CMND_SOCCER_BATTLE("mf10b01", "btl0026", {});
		CMND_DELETE_CHARA(damienRpg);
		CMND_DELETE_CHARA(whispRpg);
		CMND_DELETE_CHARA(forgeRpg);
		PlayerToTenmaEnd(arionRpg);
		SetDrawAndPause(true);
	}
};