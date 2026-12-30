npcChrCRC <- 0;
npcFace <- 0;
npcBody <- 0;
npcKeeper <- 0;
kizID <- 0;
chrHdl <- 0;
bgmStr <- "";
Initialize <- function ( _arg_tbl )
{
};
Main <- function ( _arg_tbl )
{
	local hBgm = CMND_SND_GET_BGM_SNDID();
	local pos = [
		0,
		0,
		0,
		0
	];
	local hTenmaL = CMND_GET_CHARA_HANDLE(GET_HANDLE_TYPE_CTRL_PC, true);
	local hGuestL = CMND_GET_CHARA_HANDLE(2, true);

	if (hGuestL != 0)
	{
		CMND_SET_ENABLE(hGuestL, false);
	}

	CMND_GET_POSRY(chrHdl, pos);
	subev_ctx.cam_ctrl <- CCamCtrlData();
	local hCam = CMND_GET_ACT_CAMERA();
	CamCtrlInit(hCam);
	local hMemberL = CreateEvLowMdlForNumber("\x0092\x00c7\x0089\x00c1\x0083\x0081\x0083\x0093\x0083o\x0081[L", npcFace, npcBody, true, npcKeeper);
	WaitLoading(hMemberL);
	local frame = 90;
	local pos_tenma_ofs = 10;
	local pos_ofs = 60;
	local pos_end_ofs = 45;
	local rot = 0;

	if (kizID == 1)
	{
		rot = 3;
	}


	if (kizID == 2)
	{
		rot = 1;
	}


	if (kizID == 3)
	{
		rot = 1;
	}


	if (kizID == 4)
	{
		rot = 2;
	}


	if (kizID == 5)
	{
		rot = 1;
	}


	if (kizID == 6)
	{
		rot = 1;
	}


	if (kizID == 7)
	{
		rot = 3;
	}


	if (kizID == 8)
	{
		rot = 1;
	}


	if (kizID == 9)
	{
		rot = 0;
	}


	if (kizID == 10)
	{
		rot = 1;
	}


	if (kizID == 11)
	{
		rot = 1;
	}


	if (kizID == 12)
	{
		rot = 1;
	}


	if (kizID == 13)
	{
		rot = 2;
	}


	if (kizID == 14)
	{
		rot = 2;
	}


	if (kizID == 15)
	{
		rot = 2;
	}


	if (kizID == 16)
	{
		rot = 2;
	}


	if (kizID == 17)
	{
		rot = 1;
	}


	if (kizID == 18)
	{
		rot = 0;
	}


	if (kizID == 19)
	{
		rot = 1;
	}


	if (kizID == 20)
	{
		rot = 0;
	}


	if (kizID == 21)
	{
		rot = 2;
	}


	if (kizID == 22)
	{
		rot = 0;
	}


	if (kizID == 23)
	{
		rot = 1;
	}


	if (kizID == 24)
	{
		rot = 3;
	}


	if (kizID == 25)
	{
		rot = 1;
	}


	if (kizID == 26)
	{
		rot = 1;
	}


	if (kizID == 27)
	{
		rot = 2;
	}


	if (kizID == 28)
	{
		rot = 1;
	}


	if (kizID == 29)
	{
		rot = 0;
	}


	if (kizID == 30)
	{
		rot = 2;
	}


	if (kizID == 31)
	{
		rot = 2;
	}


	if (kizID == 32)
	{
		rot = 0;
	}


	if (kizID == 33)
	{
		rot = 2;
	}


	if (kizID == 34)
	{
		rot = 1;
	}


	if (kizID == 35)
	{
		rot = 2;
	}


	if (kizID == 36)
	{
		rot = 1;
	}


	if (kizID == 37)
	{
		rot = 2;
	}


	if (kizID == 38)
	{
		rot = 2;
	}


	if (kizID == 39)
	{
		rot = 2;
	}


	if (kizID == 40)
	{
		rot = 2;
	}


	if (kizID == 41)
	{
		rot = 2;
	}


	if (kizID == 42)
	{
		rot = 2;
	}


	if (kizID == 43)
	{
		rot = 0;
	}


	if (kizID == 44)
	{
		rot = 0;
	}


	if (rot == 0)
	{
		pos[0] += pos_tenma_ofs;
		pos[3] = 90;
	}


	if (rot == 1)
	{
		pos[0] -= pos_tenma_ofs;
		pos[3] = 270;
	}


	if (rot == 2)
	{
		pos[2] += pos_tenma_ofs;
		pos[3] = 0;
	}


	if (rot == 3)
	{
		pos[2] -= pos_tenma_ofs;
		pos[3] = 180;
	}

	SetCharaPosAndMotName(hTenmaL, pos, "\x0097\x00a7\x0082\x00bf01");
	CMND_CHR_WARP_SET(hTenmaL, true);
	local cam_pos = array(3, 0.0);
	local cam_ref = array(3, 0.0);
	CMND_GET_RPG_CAMERA_POS(hCam, cam_pos, cam_ref);
	cam_pos[0] += pos[0];
	cam_pos[1] += pos[1];
	cam_pos[2] += pos[2];
	CamCtrlSetPosRef(hCam, [
		cam_pos[0],
		cam_pos[1],
		cam_pos[2],
		pos[0],
		pos[1] + 3.5,
		pos[2]
	]);

	if (rot == 0)
	{
		pos[0] += pos_ofs;
		pos[3] = 270;
		SetCharaPosAndMotName(hMemberL, pos, "\x0097\x00a7\x0082\x00bf01");
		pos[0] -= pos_end_ofs;
	}


	if (rot == 1)
	{
		pos[0] -= pos_ofs;
		pos[3] = 90;
		SetCharaPosAndMotName(hMemberL, pos, "\x0097\x00a7\x0082\x00bf01");
		pos[0] += pos_end_ofs;
	}


	if (rot == 2)
	{
		pos[2] += pos_ofs;
		pos[3] = 180;
		SetCharaPosAndMotName(hMemberL, pos, "\x0097\x00a7\x0082\x00bf01");
		pos[2] -= pos_end_ofs;
	}


	if (rot == 3)
	{
		pos[2] -= pos_ofs;
		pos[3] = 0;
		SetCharaPosAndMotName(hMemberL, pos, "\x0097\x00a7\x0082\x00bf01");
		pos[2] += pos_end_ofs;
	}

	CMND_SET_ENABLE(hMemberL, true);
	CMND_CHR_WARP_SET(hMemberL, true);
	SYS_EVENT_STEP();
	suspend();
	CMND_CHR_POS_VAL_TRG(hMemberL, pos, frame, 0, EV_MINI_CHARA_MOVE_SPEED_WALK);
	StartBrightFade(SCREEN_AB, 0.0, 30.0);

	while (CMND_CHR_POS_VAL_IS_MOVING(hMemberL))
	{
		SYS_EVENT_STEP();
		suspend();
	}

	CMND_SET_MOTION(hMemberL, "\x0097\x00a7\x0082\x00bf01");
	local count = 0;

	while (count < 30)
	{
		SYS_EVENT_STEP();
		suspend();
		count++;
	}

	// If this flag is true, it means that the user has enabled level sharing between party
	if (CMND_GET_GLOBAL_BIT_FLAG(1749)) {
		// try to get the player handle from crc charabase
		local newPlayerHandle = FindPlayerHandleFromCharabaseCRC(npcChrCRC);

		if (newPlayerHandle) {
			SetPlayerLevelSameAsParty(newPlayerHandle);
		}
	}

	CMND_SND_CLOSE(hBgm, 30);
	CMND_MESSAGE_REPLACE_CHARA(0, npcChrCRC);
	CreateSpeech("sysmes-addmem-ev");
	suspend;
	StartBrightFade(SCREEN_AB, -1.0, 30.0);
	CMND_DELETE_CHARA(hMemberL);
	hBgm = CMND_SND_OPEN_BGM(bgmStr);
	WaitFrame(30);
	CMND_SND_PLAY(hBgm);

	if (hGuestL != 0)
	{
		CMND_SET_ENABLE(hGuestL, true);
	}

	CMND_CHR_WARP_SET(hTenmaL, true);
	CamCtrlExit();
	SetExitRpgCamera();
};
Finalize <- function ( _arg_tbl )
{
};
SetupParam <- function ( _npcChrCRC, _npcFace, _npcBody, _npcKeeper, _kizID, _chrHdl, _bgmStr )
{
	npcChrCRC = _npcChrCRC;
	npcFace = _npcFace;
	npcBody = _npcBody;
	npcKeeper = _npcKeeper;
	kizID = _kizID;
	chrHdl = _chrHdl;
	bgmStr = _bgmStr;
};

