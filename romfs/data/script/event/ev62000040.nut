firstPlayer <- 0;
leader <- 0;
xavier <- 0;
shawn <- 0;
xavierNpc <- 0;
shawnNpc <- 0;

pirates <- [
	"para_cp0141",
	"para_cp0142",
	"para_cp0143",
	"para_cp0144",
	"para_cp0145",
	"para_cp0146",
	"para_cp0147",
	"para_cp0148",
	"para_cp0149",
	"para_cp0150",
	"para_cp0151",
	"para_cp0152",
	"para_cp0153",
	"para_cp0154",
	"para_cp0155",
	"para_cp0156",
	"para_cp2032",
	"para_cp2033"
];

IsPirateLeader <- function ()
{
	local leader = CMND_GET_PT_TOP_CHARA_CRC();

	foreach (pirate in pirates)
	{
		if (leader == CMND_GET_HASH(pirate))
		{
			return true;
		}
	}

	return false;
}

SetEvent <- function (playerX = -678, bustups = false)
{
	// Turn top screen to black
	StartBrightFade(SCREEN_A, -1.0, 30);

	// Save the first player
	firstPlayer = CMND_GET_CHARA_HANDLE(GET_HANDLE_TYPE_CTRL_PC, true);

	// Init camera
	local hCam = CMND_GET_ACT_CAMERA();
	CamCtrlInit(hCam);

	// The map characters can't move during an event, so event models replace the first player and the pirates
	xavierNpc = CMND_GET_CHARA_HANDLE(GET_HANDLE_TYPE_NPC, "npc_pirate_xavier", true);
	shawnNpc = CMND_GET_CHARA_HANDLE(GET_HANDLE_TYPE_NPC, "npc_pirate_shawn", true);
	leader = CMND_CREATE_CHARA(0, "leaderRpg", "dmy", false, false);
	xavier = CreateEvLowMdlForNumber("xavierRpg", 2033, 7, false, false, false, DEV_MEM_NAME_EVENT, !bustups);
	shawn = CreateEvLowMdlForNumber("shawnRpg", 2032, 7, false, false, false, DEV_MEM_NAME_EVENT, !bustups);

	// Wait
	WaitLoading(leader);
	WaitLoading(xavier);
	WaitLoading(shawn);

	SetCharaPosAndMotName(leader, [
		playerX, // X
		0.8, // Z
		80, // Y
		-90
	], "\x0097\x00a7\x0082\x00bf01");
	SetCharaPosAndMotName(xavier, [
		-694, // X
		0.8, // Z
		74, // Y
		-90
	], "\x0097\x00a7\x0082\x00bf01");
	SetCharaPosAndMotName(shawn, [
		-694, // X
		0.8, // Z
		86, // Y
		-90
	], "\x0097\x00a7\x0082\x00bf01");

	// Enable the event models and hide the map ones
	CMND_SET_ENABLE(leader, true);
	CMND_SET_ENABLE(xavier, true);
	CMND_SET_ENABLE(shawn, true);
	CMND_SET_ENABLE(firstPlayer, false);
	CMND_SET_ENABLE(xavierNpc, false);
	CMND_SET_ENABLE(shawnNpc, false);

	SetDrawAndPause(false);

	// The pirates turn to the first player
	CMND_CHR_TURN_TRG(xavier, leader, 0.0, 15.0, true);
	CMND_CHR_TURN_TRG(shawn, leader, 0.0, 15.0, true);
	WaitFrame(15);
	CMND_SET_MOTION(xavier, "\x0097\x00a7\x0082\x00bf01");
	CMND_SET_MOTION(shawn, "\x0097\x00a7\x0082\x00bf01");

	StartBrightFade(SCREEN_AB, 0.0, EV_FADE_SLOW);
}

EndEvent <- function ()
{
	StartBrightFade(SCREEN_AB, -1.0, EV_FADE_SLOW);

	// Back to the map characters
	CMND_SET_ENABLE(xavierNpc, true);
	CMND_SET_ENABLE(shawnNpc, true);
	CMND_DELETE_CHARA(xavier);
	CMND_DELETE_CHARA(shawn);
	CMND_SET_ENABLE(firstPlayer, true);
	CMND_CHR_WARP_SET(leader, true);
	SetDrawAndPause(true);
	PlayerToTenmaEnd(leader);
	CMND_DELETE_CHARA(leader);
	SetExitRpgCamera();
	CamCtrlExit();
}

Event <- function ()
{
	local startChallenge = false;

	SetEvent();

	local leaderStandEvent = CreateEvHiMdlForManipChara("leaderStandEvent");
	local xavierStandEvent = CreateEvHiMdlForNumber("xavierStandEvent", 2033, 7, false);
	local shawnStandEvent = CreateEvHiMdlForNumber("shawnStandEvent", 2032, 7, false);
	WaitLoading(leaderStandEvent);
	WaitLoading(xavierStandEvent);
	WaitLoading(shawnStandEvent);

	StartBrightFade(SCREEN_AB, 0.0, 60);
	CMND_RESET_TALK_CHARA();
	StartStandEvent();
	SetHiMdlPosAndMotID(leaderStandEvent, EV_CHARA_POS_LEFT, [
		11,
		1,
		1
	], "", CMND_GET_CHARABASEID(CMND_GET_PT_TOP_CHARA_CRC()));
	SetHiMdlPosAndMotID(xavierStandEvent, EV_CHARA_POS_DUO_RIGHT, [
		61,
		2,
		2
	], "cp2033");
	SetHiMdlPosAndMotID(shawnStandEvent, EV_CHARA_POS_DUO_RIGHT2, [
		11,
		1,
		3
	], "cp2032");
	StandEventCharaFadeWait([leaderStandEvent, xavierStandEvent, shawnStandEvent], 1.0);
	CMND_MESWIN_LOCK();

	if (!IsPirateLeader())
	{
		// No pirate soul at the head of the team
		CreateSpeech("xavier0", 0, true);

	} else {

		CreateSpeech("xavier1", 0, true);
		CreateSpeech("shawn1", 0, true);
		CreateSpeech_MatchStart("xavier2", 0, true);

		startChallenge = CMND_MESWIN_GET_SEL() == 0;

		if (startChallenge)
		{
			CreateSpeech("xavier3", 0, true);
		} else {
			CreateSpeech("shawn2", 0, true);
		}
	}

	StandEventCharaFadeWait([leaderStandEvent, xavierStandEvent, shawnStandEvent], 0.0);
	CMND_MESWIN_UNLOCK();
	EndStandEvent();
	CMND_DELETE_CHARA(leaderStandEvent);
	CMND_DELETE_CHARA(xavierStandEvent);
	CMND_DELETE_CHARA(shawnStandEvent);

	if (startChallenge)
	{
		EncountEffect();
		CMND_SOCCER_BATTLE("mf51b21", "btl0322", true);
	}

	//end event
	EndEvent();
}
