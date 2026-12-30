SPrint("Event \x0081\x00a1\x0082P\x008f\x00cd\x008aJ\x008en\x0083C\x0083x\x0083\x0093\x0083g -- ev42010100");
Event <- function ()
{
	
	if (CMND_GET_GLOBAL_BIT_FLAG(1746))
	{
		ev60000002_10();
	}
	else
	{
		ev60000002_20();
	}

};

ev60000002_10 <- function () {

	StartBrightFade(SCREEN_A, -1.0, 60);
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
	CMND_SET_GLOBAL_BIT_FLAG(1745, false);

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
		-20, // X
		0, // Z
		0, // Y
		40
	], "\x008bC\x0090\x00e202");
	CMND_SET_ENABLE(whispRpg, true);

	SetCharaPosAndMotName(forgeRpg, [
		20, // X
		0, // Z
		0, // Y
		135
	], "\x008bC\x0090\x00e202");
	CMND_SET_ENABLE(forgeRpg, true);

	CMND_LOAD_MOTION(damienRpg, "data/chr/motion/rpg/mot_uz_event01.xc");
	CMND_SET_MOTION(damienRpg, "\x0095G\x0097\x00a7\x0082\x00bf01");
	WaitFrame(30);
	SetDrawAndPause(false);
	StartBrightFade(SCREEN_AB, 0.0, EV_FADE_SLOW);

	CreateSpeech("forge1");
	CreateSpeech("whisp1");
	CreateSpeech("damien1");
	CMND_SET_MOTION(damienRpg, "\x0097\x00a7\x0082\x00bf06\x0089\x00ef\x0098b01");
	CreateSpeech("damien3");

	StartBrightFade(SCREEN_A, -1.0, EV_FADE_SLOW);
	CMND_DELETE_CHARA(damienRpg);
	CMND_DELETE_CHARA(whispRpg);
	CMND_DELETE_CHARA(forgeRpg);
	SetDrawAndPause(true);
	CMND_CHR_WARP_SET(arionRpg, true);
	PlayerToTenmaEnd(arionRpg);
	SetExitRpgCamera();
	CamCtrlExit();
	ReserveMapJump("mr10b01", [
		0, // X
		0, // Z
		20, // Y
		180 // Player direction
	]);

};

ev60000002_20 <- function () {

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
	WaitLoading(arionRpg);
	WaitLoading(damienRpg);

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
	CMND_SET_MOTION(damienRpg, "\x0097\x00a7\x0082\x00bf04\x0089\x00ef\x0098b01");
	CMND_LOAD_MOTION(arionRpg, "data/chr/motion/rpg/mot_uz_event01.xc");
	CMND_SET_MOTION(arionRpg, "\x0095G\x0097\x00a7\x0082\x00bf01");
	WaitFrame(30);
	SetDrawAndPause(false);
	StartBrightFade(SCREEN_AB, 0.0, EV_FADE_SLOW);

	CreateSpeech("damien2");

	StartBrightFade(SCREEN_A, -1.0, EV_FADE_SLOW);
	CMND_DELETE_CHARA(damienRpg);
	SetDrawAndPause(true);
	CMND_CHR_WARP_SET(arionRpg, true);
	PlayerToTenmaEnd(arionRpg);
	SetExitRpgCamera();
	CamCtrlExit();
	ReserveMapJump("mr10b01", [
		0, // X
		0, // Z
		20, // Y
		180 // Player direction
	]);
};
