CSkill <- class
{
	FADE_TIMING = 5;
	CHAIN_TYPE_FAILURE = 1;
	CHAIN_TYPE_CHAIN = 2;
	CHAIN_TYPE_BLOCK = 3;
	CHAIN_TYPE_POWER_DOWN = 4;
	DEFAULT_LIGHT = "sky";
	sSkillName = "";
	iChain = 0;
	sFailureSkillName = "";
	sMapName = "";
	bMapReverse = false;
	sBasePath = "";
	sBasePack = "";
	bSuccess = true;
	iEvolution = 0;
	iAppear = 0;
	aMotion = [
		"01",
		"02",
		"03",
		"04",
		"05",
		"06",
		"07",
		"08",
		"09",
		"10",
		"11",
		"12"
	];
	iAtkNum = 0;
	aAtkFigure = array(3, "a");
	ahAtk = array(3, 0);
	aAtkCutOffBit = array(3, 0);
	aAtkShadowCutOffBit = array(3, 0);
	iDefNum = 0;
	aDefFigure = array(3, "a");
	ahDef = array(3, 0);
	aDefCutOffBit = array(3, 0);
	aDefShadowCutOffBit = array(3, 0);
	iCutNum = 0;
	iEffNum = 0;
	ahEff = array(3, 0);
	aEffCutOffBit = array(3, 0);
	iBallNum = 0;
	ahBall = array(4, 0);
	aBallCutOffBit = array(4, 0);
	aBallShadowCutOffBit = array(4, 0);
	hMapMF = 0;
	hMapMV = 0;
	hMapActive = 0;
	aMapCutOffBit = 0;
	hGoal = 0;
	aGoalCutOffBit = 0;
	hCamera = 0;
	hLineWork = 0;
	hSound = 0;
	ahKeshin = array(2, 0);
	aKeshinBaseID = array(2, 0);
	aKeshinEnable = array(2, false);
	aKeshinCutOffBit = array(2, 0);
	hWazaName = 0;
	iWazaNameSize = Vecter2(256, 64);
	iWazaNameOffset = Vecter2();
	isAvaPetNameEnabled = false;
	iAvaPetNameSize = Vecter2(256, 64);
	iAvaPetNameOffset = Vecter2();
	hEvolution = 0;
	iEvolutionSize = Vecter2(64, 64);
	iEvolutionOffset = Vecter2();
	hChain = 0;
	iChainSize = Vecter2(256, 64);
	iChainOffset = Vecter2();
	iWazaTrgCut = -1;
	iWazaTrgFrame = -1;
	hLight = 0;
	aLightCutOffBit = array(4, 0);
	iWazaSkipFlg = 0;
	iWazaSkipCnt = 0;
	bDisableGoal = false;
	hReplay = 0;
	bReplay = false;
	hTopValue = 0;
	hBottomValue = 0;
	dbg_bFadeOff = false;
	dbg_hMap = 0;
	lin_disable = false;
	bNoTelop = false;
	FRM_OFF_CUT = 0;
	FRM_OFF_FRM = 1;
	FRM_OFF_VBL = 2;
	FRM_OFF_CHK = 3;
	FRM_OFF_VBL2 = 4;
	FRM_OFF_VBL3 = 5;
	FRM_OFF_VBL4 = 6;
	MAP_OFF_NUM = 0;
	MAP_OFF_MAX = 8;
	BAL_OFF_NUM = 0;
	BAL_OFF_MAX = 2;
	map_frm = [
		[
			-1,
			-1,
			true,
			false
		],
		[
			-1,
			-1,
			true,
			false
		],
		[
			-1,
			-1,
			true,
			false
		],
		[
			-1,
			-1,
			true,
			false
		],
		[
			-1,
			-1,
			true,
			false
		],
		[
			-1,
			-1,
			true,
			false
		],
		[
			-1,
			-1,
			true,
			false
		],
		[
			-1,
			-1,
			true,
			false
		]
	];
	bal_frm = [
		[
			-1,
			-1,
			true,
			false,
			true,
			true,
			true
		],
		[
			-1,
			-1,
			true,
			false,
			true,
			true,
			true
		]
	];
	pro_data = [
		0,
		false,
		0,
		0,
		0.0,
		0.0,
		false,
		false
	];
	pro_cut_s = -1;
	pro_frm_s = -1;
	pro_cut_e = -1;
	pro_frm_e = -1;
	tlp_data = [
		0,
		false,
		0,
		0,
		0.0,
		0.0,
		false,
		false
	];
	fade_in_flag = false;
	chara_copy = [
		"",
		0
	];
	function LoadEffect( _reload = false )
	{

		for( local n = 0; n < iEffNum; n++ )
		{

			if (_reload)
			{
				CMND_DELETE_CHARA(ahEff[n]);
			}

			ahEff[n] = CMND_CREATE_CHARA(3, format("\x008bZ\x0083G\x0083t\x0083F\x0083N\x0083g%d", n + 1), format("%sef%d.xc", sBasePack, n + 1), "Effect");
		}

	}

	function CreateModelData()
	{
		local lang = CMND_GET_LANGUAGE_CODE();
		local waza_name = "";
		local sSkillNameNoShin = "";

		if ((sSkillName == "whk0012" || sSkillName == "whk0065" || sSkillName == "whk0066") && iEvolution > 1) {

			sSkillNameNoShin = sSkillName;
			sSkillName = sSkillName + "ev";

		}
		sBasePath = "data/chr/motion/waza/" + sSkillName + "/" + sSkillName + "_";
		sBasePack = "data/chr/motion/waza/" + sSkillName + ".pck|" + sSkillName + "_";
		hCamera = CMND_LOAD_CAMERA("\x008bZ\x0083J\x0083\x0081\x0083\x0089", sBasePack + "cam.xv");

		if (0 <= pro_cut_s && 0 <= pro_frm_s)
		{
			if (sSkillName == sSkillNameNoShin + "ev") {

				waza_name = sSkillNameNoShin;

			} else {

				waza_name = sSkillName;

			}

			if (0 < iChain)
			{

				if (iChain == CHAIN_TYPE_FAILURE)
				{
					waza_name = sFailureSkillName;
				}

				hChain = CMND_LOAD_IMAGE("\x0083e\x0083\x008d\x0083b\x0083v\x0090\x00ea\x0097p\x0096\x00bc", "data/skill_name/telop/wop000" + iChain + "_" + lang + ".xi");
			}


			if (!bNoTelop)
			{
				local fn = "";
				local wh = [
					0,
					0
				];

				if (IsKsnName(waza_name))
				{
					isAvaPetNameEnabled = true;
					fn = MakeKsnFileName(waza_name);

					if (fn == "")
					{
						fn = waza_name;
						CMND_2DO_CREATE_TELOP("\x008bZ\x0090\x00ea\x0097p\x0096\x00bc", 0, 12, 0, fn, wh, 6);
					}
					else
					{
						CMND_2DO_CREATE_AVA_TELOP("\x008bZ\x0090\x00ea\x0097p\x0096\x00bc", "\x0088\x00a4\x008f\x00cc\x0090\x00ea\x0097p\x0096\x00bc", 0, 12, 0, fn, wh, iAvaPetNameSize, 6);
					}
				}
				else
				{
					fn = waza_name;
					CMND_2DO_CREATE_TELOP("\x008bZ\x0090\x00ea\x0097p\x0096\x00bc", 0, 12, 0, fn, wh, 6);
				}

				iWazaNameSize.x = wh[0];
				iWazaNameSize.y = wh[1];
				hWazaName = fn;

				if (0 < iEvolution)
				{
					hEvolution = CMND_LOAD_IMAGE("\x008bZ\x0090i\x0089\x00bb", "data/skill_name/telop/" + format("wlv%04d", iEvolution) + "_" + lang + ".xi");
				}				
			}
		}

		hMapMF = CMND_GET_MAP_HANDLE();
		hMapMV = CMND_GET_WAZA_MAP_HANDLE();
		dbg_hMap = 0;
		hGoal = 0;

		for( local i = 0; i < iAtkNum; i++ )
		{
			local n = i + 1;
			local path = sBasePack + aAtkFigure[i] + "a" + n + ".xc";
			CMND_LOAD_MOTION(ahAtk[i], path);
		}


		for( local i = 0; i < iDefNum; i++ )
		{
			local n = i + 1;
			local path = sBasePack + aDefFigure[i] + "d" + n + ".xc";
			CMND_LOAD_MOTION(ahDef[i], path);
		}


		if (sMapName != "")
		{
			dbg_hMap = CMND_CREATE_MAP(sMapName);
			hMapActive = dbg_hMap;
			WaitLoading(hMapActive);

			if (!bDisableGoal)
			{
				hGoal = CMND_CREATE_CHARA(3, "\x008bZ\x0090\x00ea\x0097p\x0083S\x0081[\x0083\x008b", "data/chr/option/goal01.xc", "File");
			}
		}
		else
		{

			if (hMapMV)
			{
				hMapActive = hMapMV;
			}
			else
			{
				hMapActive = hMapMF;
			}

			if (!bDisableGoal && sSkillName != "whk0078")
			{
				hGoal = CMND_CREATE_CHARA(3, "\x008bZ\x0090\x00ea\x0097p\x0083S\x0081[\x0083\x008b", "data/chr/option/goal01.xc", "File");
			}
		}


		for( local i = 0; i < iBallNum; i++ )
		{
			local n = i + 1;
			local name = "\x008bZ\x0083{\x0081[\x0083\x008b" + n;
			ahBall[i] = CMND_CREATE_CHARA(3, name, "data/chr/option/bal00.xc", "File", 2, true);
			CMND_LOAD_MOTION(ahBall[i], sBasePack + "bl" + n + ".xc");
			CMND_SET_SHADOW_BONE(ahBall[i], "rot", true, 0.0099999998);
			CMND_SET_SHADOW_SCALE(ahBall[i], 0.5, 0.5, 0.5);
		}

		hLight = CMND_LOAD_LIGHT("\x008bZ\x0083\x0089\x0083C\x0083g", sBasePack + "lgt.xk");
		LoadEffect(false);
		local fn = MakeKsnFileName(sSkillName);

		if (fn != "")
		{
			ahKeshin[0] = CMND_CREATE_CHARA(3, "\x0089\x00bb\x0090g\x0093o\x008f\x00ea", "data/chr/model/ksn/" + fn + "a" + ".xc", "File");
			CMND_LOAD_MOTION(ahKeshin[0], sBasePath + fn + "a" + ".xc");
		}
		else
		{

			if (IsKsnName(sSkillName))
			{
				local fn = "";

				if (aKeshinEnable[0] && aKeshinBaseID[0])
				{
					fn = MakeKsnFileNameBaseID(aKeshinBaseID[0]);
					ahKeshin[0] = CMND_CREATE_CHARA(3, "wchr\x0089\x00bb\x0090g\x0093o\x008f\x00ea", "data/chr/model/ksn/" + fn + "a" + ".xc", "File");
					CMND_LOAD_MOTION(ahKeshin[0], sBasePath + fn + "a" + ".xc");
				}


				if (aKeshinEnable[1] && aKeshinBaseID[1])
				{
					fn = MakeKsnFileNameBaseID(aKeshinBaseID[1]);
					ahKeshin[1] = CMND_CREATE_CHARA(3, "wchr\x0089\x00bb\x0090g\x0096h\x008c\x00e4", "data/chr/model/ksn/" + fn + "a" + ".xc", "File");
					CMND_LOAD_MOTION(ahKeshin[1], sBasePath + fn + "d" + ".xc");
				}
			}
		}

		local line_ctype = "Post";

		if (!lin_disable)
		{
			hLineWork = CMND_CREATE_CHARA(7, "\x008bZ\x008bZ\x008fW\x0092\x0086\x0090\x00fc", "data/effect/ega0001.xc", line_ctype);
		}


		if (bReplay)
		{
			hReplay = CMND_LOAD_IMAGE("\x0083\x008a\x0083v\x0083\x008c\x0083C", "data/menu/new_btl_rply_<LG>.xa", 1, 0);
		}

		if (PowerDisplayData.topEnabled)
		{
			hTopValue = CMND_LOAD_IMAGE("showTopValue", "data/menu_custom/value/normal/" + PowerDisplayData.topValue.tointeger() + ".xi");
		}

		if (PowerDisplayData.bottomEnabled)
		{
			hBottomValue = CMND_LOAD_IMAGE("showBottomValue", "data/menu_custom/value/normal/" + PowerDisplayData.bottomValue.tointeger() + ".xi");
		}


		if (bSuccess)
		{

			if (sSkillName == sSkillNameNoShin + "ev") {

				//local sndName = sSkillName + "_0";

				hSound = CMND_SND_OPEN_EVENT("whk0012ev_0");

			} else {

				hSound = CMND_SND_OPEN_WAZA(sSkillName, 0);

			}

		}
		else
		{
			if (sSkillName == sSkillNameNoShin + "ev") {

				//local sndName = sSkillName + "_1";

				hSound = CMND_SND_OPEN_EVENT("whk0012ev_1");

			} else {

				hSound = CMND_SND_OPEN_WAZA(sSkillName, 1);

			}

		}

	}

	function WaitLoadingModelData()
	{
		WaitLoading(hChain);
		WaitLoading(hWazaName);
		WaitLoading(hEvolution);
		WaitLoading(hMapActive);
		WaitLoading(hGoal);
		WaitLoading(hCamera);

		for( local i = 0; i < iBallNum; i++ )
		{
			WaitLoading(ahBall[i]);
		}


		for( local i = 0; i < iAtkNum; i++ )
		{
			WaitLoading(ahAtk[i]);
		}


		for( local i = 0; i < iDefNum; i++ )
		{
			WaitLoading(ahDef[i]);
		}


		for( local i = 0; i < iEffNum; i++ )
		{
			WaitLoading(ahEff[i]);
		}

		WaitLoading(hLineWork);
		WaitLoading(ahKeshin[0]);
		WaitLoading(ahKeshin[1]);
		WaitLoading(hLight);

		if (bReplay)
		{
			WaitLoading(hReplay);
		}

		if (PowerDisplayData.topEnabled)
		{
			WaitLoading(hTopValue);
		}

		if (PowerDisplayData.bottomEnabled)
		{
			WaitLoading(hBottomValue);
		}


		while (CMND_SND_IS_LOADING(hSound))
		{
			suspend();
		}

	}

	function InitSilhouette()
	{

		for( local i = 0; i < iBallNum; i++ )
		{
			CMND_SET_CHARA_SIL_WIDTH(ahBall[i], EV_BALL_SIL_WIDTH, EV_BALL_SIL_COLOR);
		}


		for( local i = 0; i < iAtkNum; i++ )
		{
			CMND_SET_CHARA_SIL_WIDTH(ahAtk[i], EV_CHARA_SIL_WIDTH, EV_CHARA_SIL_COLOR);
		}


		for( local i = 0; i < iDefNum; i++ )
		{
			CMND_SET_CHARA_SIL_WIDTH(ahDef[i], EV_CHARA_SIL_WIDTH, EV_CHARA_SIL_COLOR);
		}

	}

	function RunSkillChara()
	{

		if (bReplay)
		{
			CMND_SET_ENABLE(hReplay, true);
			CMND_SET_IMAGE_ANM(hReplay, "replay_wait");
		}

		if (PowerDisplayData.topEnabled)
		{
			CMND_SET_ENABLE(hTopValue, true);
			CMND_SET_POSRY(hTopValue, [369, 5, 0]);

			local r = PowerDisplayData.topColor[0];
			local g = PowerDisplayData.topColor[1];
			local b = PowerDisplayData.topColor[2];

			if (r != 255 || g != 255 || b != 255)
			{
				CMND_SET_COLOR(hTopValue, r, g, b);
			}
		}

		if (PowerDisplayData.bottomEnabled)
		{
			CMND_SET_ENABLE(hBottomValue, true);
			CMND_SET_POSRY(hBottomValue, [369, 20, 0]);

			local r = PowerDisplayData.bottomColor[0];
			local g = PowerDisplayData.bottomColor[1];
			local b = PowerDisplayData.bottomColor[2];

			if (r != 255 || g != 255 || b != 255)
			{
				CMND_SET_COLOR(hBottomValue, r, g, b);
			}
		}

		SettingTelop();
		local IFLAG_WAZA_EVENT = 1;

		if ("CMND_SET_SYS_IFLAG" in getroottable())
		{
			CMND_SET_SYS_IFLAG(IFLAG_WAZA_EVENT, 1);
		}

		CMND_PUSH_CAMERA(hCamera);

		if (hMapActive != hMapMF)
		{
			CMND_SET_ENABLE(hMapMF, false);
		}


		if (bMapReverse)
		{
			local map_posry = [
				0,
				0,
				0,
				0
			];
			CMND_GET_POSRY(hMapActive, map_posry);
			map_posry[3] += 180;
			CMND_SET_POSRY(hMapActive, map_posry[0], map_posry[1], map_posry[2], map_posry[3]);
		}


		if (CMND_IS_BUILD_LIGHT(hLight))
		{
			CMND_SET_ENABLE(hLight, true);
		}
		else
		{
			CMND_ENABLE_MAP_LIGHT(hMapActive);
		}

		local repeat_flag = false;

		do
		{
			CMND_SET_ENABLE(hMapActive, true);
			CMND_SET_ENABLE(hGoal, true);

			if (!lin_disable)
			{
				CMND_SET_ENABLE(hLineWork, true);
				CMND_SET_MOTION(hLineWork, "01", 0, 0);
			}

			CMND_SND_PLAY(hSound);
			ResetFrm();

			for( local i = 0; i < iCutNum; i++ )
			{
				local mot = aMotion[i];
				RunSkillCutChara(i, mot);

				if (iWazaSkipFlg == 2)
				{
					break;
				}
			}
		}
		while (repeat_flag);


		if ("CMND_SET_SYS_IFLAG" in getroottable())
		{
			CMND_SET_SYS_IFLAG(IFLAG_WAZA_EVENT, 0);
		}

	}

	function SetupCutEnableMotion( _num, _aHdl, _aCutOffBit, _bit, _mot_name, _bit_ply, _intp_frm, _sdw, _aSdwCurOffBit )
	{
		local cut_handle;
		local cut_enable;

		for( local i = 0; i < _num; i++ )
		{
			cut_handle = _aHdl[i];

			if (cut_handle)
			{
				cut_enable = (_aCutOffBit[i] & _bit) == 0 ? true : false;
				CMND_SET_ENABLE(cut_handle, cut_enable);
				CMND_SET_MOTION(cut_handle, _mot_name, _bit_ply, _intp_frm);

				if (_sdw)
				{
					cut_enable = (_aSdwCurOffBit[i] & _bit) == 0 ? true : false;
					CMND_SET_SHADOW_FLAG(cut_handle, cut_enable);
				}
			}
		}

	}

	function RunSkillCutChara( _cut, _mot_name )
	{
		local cut_enable = true;
		local cut_handle = 0;
		local bit_ply = 11;
		local intp_frm = 0.0;
		local bit = 1 << _cut;
		CMND_SET_MOTION(hCamera, _mot_name, bit_ply, intp_frm);
		cut_enable = (aMapCutOffBit & bit) == 0 ? true : false;
		CMND_SET_ENABLE(hMapActive, cut_enable);
		CMND_SET_ENABLE(hGoal, cut_enable);

		if (cut_enable)
		{
			local goal_enable = (aGoalCutOffBit & bit) == 0 ? true : false;
			CMND_SET_ENABLE(hGoal, goal_enable);
		}


		for( local i = 0; i < 4; i++ )
		{
			local lgt_enable = (aLightCutOffBit[i] & bit) == 0 ? true : false;
			CMND_SET_LIGHT_ENABLE(hLight, i, lgt_enable);
		}

		SetupCutEnableMotion(iBallNum, ahBall, aBallCutOffBit, bit, _mot_name, bit_ply, intp_frm, true, aBallShadowCutOffBit);
		SetupCutEnableMotion(iEffNum, ahEff, aEffCutOffBit, bit, _mot_name, bit_ply, intp_frm, false, 0);
		SetupCutEnableMotion(iAtkNum, ahAtk, aAtkCutOffBit, bit, _mot_name, bit_ply, intp_frm, true, aAtkShadowCutOffBit);
		SetupCutEnableMotion(iDefNum, ahDef, aDefCutOffBit, bit, _mot_name, bit_ply, intp_frm, true, aDefShadowCutOffBit);
		SetupCutEnableMotion(2, ahKeshin, aKeshinCutOffBit, bit, _mot_name, bit_ply, intp_frm, false, 0);
		local frm_cnt = 0;
		local cmr_frm = [
			0,
			0
		];
		local is_trg = false;
		local first_ignore = true;

		while (!CMND_CHR_MTN_IS_END(hCamera))
		{
			local elasped = CMND_GET_ELASPED_FRAME() * 0.5;
			StepTelop(frm_cnt, _cut, elasped);
			StepFrame(_cut, frm_cnt);

			if (!is_trg)
			{

				if (first_ignore)
				{
					first_ignore = false;
				}
				else
				{
					local mtn_st = [
						0,
						0
					];
					CMND_GET_CAMERA_FRAME(hCamera, mtn_st);

					if (iWazaTrgCut == _cut + 1 && iWazaTrgFrame < 0)
					{

						if (mtn_st[1] + iWazaTrgFrame <= mtn_st[0])
						{
							local IFLAG_WAZA_TRIGGER = 5;
							CMND_SET_SYS_IFLAG(IFLAG_WAZA_TRIGGER, 1);
							is_trg = true;
						}
					}


					if (iWazaTrgCut == _cut && iWazaTrgFrame >= 0)
					{

						if (iWazaTrgFrame <= mtn_st[0])
						{
							local IFLAG_WAZA_TRIGGER = 5;
							CMND_SET_SYS_IFLAG(IFLAG_WAZA_TRIGGER, 1);
							is_trg = true;
						}
					}
				}
			}

			//local IFLAG_WAZA_SKIP = 7;

			//FORCE SKIP HISSATSU ANIMATION
			if (CMND_KEY_INPUT("A", "Down") || CMND_KEY_INPUT("B", "Down") || CMND_KEY_INPUT("TOUCH", "TouchS"))
			{
				iWazaSkipFlg = 1;
				CMND_BRIGHT_FADE(0, -1.0, 10.0);
				iWazaSkipCnt = 10;
			}


			if (iWazaSkipFlg)
			{
				iWazaSkipCnt -= elasped;

				if (iWazaSkipCnt < 0)
				{
					iWazaSkipFlg = 2;
					return;
				}
			}


			if (!dbg_bFadeOff)
			{

				if (iCutNum == _cut + 1 && 1 < frm_cnt)
				{
					CMND_GET_CAMERA_FRAME(hCamera, cmr_frm);

					if (cmr_frm[1] - cmr_frm[0] <= FADE_TIMING)
					{
						break;
					}
				}
			}

			frm_cnt += elasped;
			suspend();

			if (fade_in_flag)
			{
				CMND_BRIGHT_FADE(0, 0.0, 5);
				CMND_SET_CAMERA_PARAM(hCamera, "DepthRange", 0.34999999);
				CMND_SET_CAMERA_PARAM(hCamera, "DepthLevel", 5.0);
				CMND_DEPTHRANGE_FADE(hCamera, 0.0, 1.0, 60.0);
				fade_in_flag = false;
			}
		}

	}

	function DeleteChara()
	{
		CMND_SND_STOP(hSound);
		CMND_DELETE_IMAGE(hEvolution);
		CMND_DELETE_IMAGE(hWazaName);
		CMND_DELETE_IMAGE(hChain);

		for( local i = 0; i < iBallNum; i++ )
		{
			CMND_DELETE_CHARA(ahBall[i]);
		}


		for( local i = 0; i < iAtkNum; i++ )
		{
			CMND_DELETE_CHARA(ahAtk[i]);
		}


		for( local i = 0; i < iDefNum; i++ )
		{
			CMND_DELETE_CHARA(ahDef[i]);
		}


		for( local i = 0; i < iEffNum; i++ )
		{
			CMND_DELETE_CHARA(ahEff[i]);
		}

		CMND_DELETE_CHARA(hLineWork);
		CMND_DELETE_CHARA(ahKeshin[0]);
		CMND_DELETE_CHARA(ahKeshin[1]);
		CMND_POP_CAMERA();
		CMND_DELETE_CAMERA(hCamera);

		if (bMapReverse)
		{
			local map_posry = [
				0,
				0,
				0,
				0
			];
			CMND_GET_POSRY(hMapActive, map_posry);
			map_posry[3] -= 180;
			CMND_SET_POSRY(hMapActive, map_posry[0], map_posry[1], map_posry[2], map_posry[3]);
		}

		CMND_DELETE_MAP(dbg_hMap);
		CMND_DELETE_CHARA(hGoal);

		if (hMapMF != 0)
		{
			CMND_ENABLE_MAP_LIGHT(hMapMF);
		}
		else
		{
			CMND_SET_LIGHT(DEFAULT_LIGHT);
		}

		CMND_DELETE_LIGHT(hLight);
		hLight = 0;
		CMND_SET_ENABLE(hMapMF, true);

		if (hMapMV)
		{
			CMND_SET_ENABLE(hMapMV, false);
		}

		CMND_DELETE_IMAGE(hReplay);

		CMND_DELETE_IMAGE(hTopValue);
		CMND_DELETE_IMAGE(hBottomValue);

		PowerDisplayData.topEnabled = false;
		PowerDisplayData.bottomEnabled = false;

		CMND_SND_CLOSE(hSound);
	}

	function ResetFrm()
	{
		iWazaSkipFlg = 0;
		iWazaSkipCnt = 0;

		for( local i = 0; i < MAP_OFF_NUM; i++ )
		{
			map_frm[i][FRM_OFF_CHK] = true;
		}


		for( local i = 0; i < BAL_OFF_NUM; i++ )
		{
			bal_frm[i][FRM_OFF_CHK] = true;
		}

	}

	function MakeKsnFileName( _skill_name )
	{
		local fn = "";

		if (_skill_name)
		{
			local str = _skill_name.find("vka");

			if (str != null)
			{
				local base = _skill_name.slice(3, 7);
				fn = "ck" + base;
			}
		}

		return fn;
	}

	function IsKsnName( _skill_name )
	{
		local base = _skill_name.slice(1, 2);

		if (base == "k")
		{
			return true;
		}

		return false;
	}

	function MakeKsnFileNameBaseID( _base_id )
	{
		local txt = "";
		txt = "ck";

		if (_base_id < 1000)
		{
			txt += "0";
		}


		if (_base_id < 100)
		{
			txt += "0";
		}


		if (_base_id < 10)
		{
			txt += "0";
		}

		txt += _base_id;
		return txt;
	}

	function SetScalePoseAlpha( _hdl, _ofs_x, _ofs_y, _pro_data )
	{
		local pose = [
			0,
			0,
			0
		];
		local scale = _pro_data[4];
		local ofs_w = _ofs_x * scale;
		local ofs_h = _ofs_y * scale;
		pose[0] = 200 + ofs_w + _pro_data[2];
		pose[1] = 204 + ofs_h + _pro_data[3];
		CMND_SET_POSRY(_hdl, pose);
		CMND_SET_SCALE(_hdl, scale);
		CMND_SET_ALPHA(_hdl, _pro_data[5]);
		CMND_SET_ENABLE(_hdl, _pro_data[1]);

		if (hChain)
		{
			CMND_SET_ALPHA(hChain, pro_data[5]);
		}

	}

	function SetNameScalePoseAlpha( _name, _ofs_x, _ofs_y, _pro_data )
	{
		local pose = [
			0,
			0,
			0
		];
		local scale = _pro_data[4];
		local ofs_w = _ofs_x * scale;
		local ofs_h = _ofs_y * scale;
		pose[0] = 200 + ofs_w + _pro_data[2];
		pose[1] = 204 + ofs_h + _pro_data[3];
		CMND_2DO_POS_SET_TELOP(_name, pose[0], pose[1]);
		CMND_2DO_SCL_SET_TELOP(_name, scale, scale);
		CMND_2DO_CLR_ALP_SET_TELOP(_name, _pro_data[5]);
		CMND_2DO_STATE_DRAW_TELOP(_name, _pro_data[1]);
	}

	function SettingTelop()
	{
		local wh = [
			0,
			0
		];

		if (hEvolution)
		{
			CMND_GET_IMAGE_SIZE(hEvolution, wh);
			iEvolutionSize.x = wh[0];
			iEvolutionSize.y = wh[1];
		}

		local ttl_w = iWazaNameSize.x + iEvolutionSize.x;
		iWazaNameOffset.y = -iWazaNameSize.y / 2;
		iEvolutionOffset.y = -iEvolutionSize.y / 2;

		if (iEvolution)
		{
			iWazaNameOffset.x = -ttl_w / 2;
			iEvolutionOffset.x = iWazaNameOffset.x + iWazaNameSize.x;
		}
		else
		{
			iWazaNameOffset.x = -iWazaNameSize.x / 2;
			iAvaPetNameOffset.x = -iAvaPetNameSize.x / 2;
		}


		if (!hChain)
		{
			return;
		}

		CMND_GET_IMAGE_SIZE(hChain, wh);
		iChainSize.x = wh[0];
		iChainSize.y = wh[1];
		iChainOffset.x = -iChainSize.x / 2;
		iChainOffset.y = -iChainSize.y / 2;

		if (0 < iChain && iChain != CHAIN_TYPE_FAILURE)
		{
			iWazaNameOffset.y -= iChainSize.y;
			iEvolutionOffset.y -= iChainSize.y;
		}

	}

	function StepTelop( _frm_cnt, _cut, _elasped )
	{

		if (!pro_data[6] && 0 <= iAppear)
		{

			if (pro_cut_s < _cut || pro_cut_s <= _cut && pro_frm_s <= _frm_cnt)
			{
				pro_data[1] = true;
			}
		}

		local tbl = [
			Appear_00,
			Appear_01,
			Appear_02
		];

		if (pro_data[7])
		{
			pro_data[5] -= 0.050000001 * _elasped;

			if (pro_data[5] < 0.0)
			{
				pro_data[1] = false;
				pro_data[5] = 0.0;
				pro_data[6] = true;
				pro_data[7] = false;
				CMND_SET_ENABLE(hWazaName, pro_data[1]);
				CMND_SET_ENABLE(hEvolution, pro_data[1]);
			}


			if (isAvaPetNameEnabled)
			{
				CMND_2DO_CLR_ALP_SET_TELOP("\x0088\x00a4\x008f\x00cc\x0090\x00ea\x0097p\x0096\x00bc", pro_data[5]);
			}

			CMND_2DO_CLR_ALP_SET_TELOP("\x008bZ\x0090\x00ea\x0097p\x0096\x00bc", pro_data[5]);
			CMND_SET_ALPHA(hEvolution, pro_data[5]);

			if (hChain)
			{
				CMND_SET_ALPHA(hChain, pro_data[5]);
			}
		}
		else
		{

			if (pro_data[1])
			{

				if (0 <= pro_cut_e && 0 <= pro_frm_e)
				{

					if (pro_cut_e < _cut || pro_cut_e <= _cut && pro_frm_e <= _frm_cnt)
					{
						pro_data[7] = true;
					}
				}

				tbl[iAppear](pro_data);

				if (hWazaName)
				{

					if (isAvaPetNameEnabled)
					{
						local tmp = 1.0;
						local tmpData = [
							0,
							pro_data[1],
							pro_data[2] / 2,
							pro_data[3] / 2 - 6,
							pro_data[4] * tmp,
							pro_data[5]
						];
						SetNameScalePoseAlpha("\x0088\x00a4\x008f\x00cc\x0090\x00ea\x0097p\x0096\x00bc", iAvaPetNameOffset.x + iAvaPetNameSize.x / 2, iWazaNameOffset.y - iAvaPetNameSize.y * 0.5, tmpData);
					}

					SetNameScalePoseAlpha("\x008bZ\x0090\x00ea\x0097p\x0096\x00bc", iWazaNameOffset.x + iWazaNameSize.x / 2, iWazaNameOffset.y, pro_data);
				}


				if (hEvolution)
				{
					SetScalePoseAlpha(hEvolution, iEvolutionOffset.x, iEvolutionOffset.y, pro_data);
				}

				pro_data[0] += _elasped;
				pro_data[5] += 0.14 * _elasped;

				if (1.0 < pro_data[5])
				{
					pro_data[5] = 1.0;
				}
			}
		}


		if (!hChain)
		{
			return;
		}


		if (pro_data[0] < 30)
		{
			return;
		}

		tlp_data[1] = true;
		tbl[iAppear](tlp_data);
		SetScalePoseAlpha(hChain, iChainOffset.x, iChainOffset.y, tlp_data);
		tlp_data[0] += _elasped;
		tlp_data[5] += 0.14 * _elasped;

		if (1.0 < tlp_data[5])
		{
			tlp_data[5] = 1.0;
		}


		if (iChain != CHAIN_TYPE_FAILURE)
		{
			return;
		}

		iWazaNameOffset.y -= 48 * _elasped;
		iEvolutionOffset.y -= 48 * _elasped;
	}

	function StepFrame( _cut, _frm_cnt )
	{

		if (_cut == 0 && _frm_cnt < 3)
		{
			return;
		}


		for( local j = 0; j < MAP_OFF_NUM; j++ )
		{

			if (map_frm[j][FRM_OFF_CHK])
			{

				if (_cut != map_frm[j][FRM_OFF_CUT])
				{
					break;
				}

				local cmr_frm = [
					0,
					0
				];
				CMND_GET_CAMERA_FRAME(hCamera, cmr_frm);
				local frm = cmr_frm[0];

				if (cmr_frm[0] == cmr_frm[1])
				{
					frm = 0;
				}


				if (frm < map_frm[j][FRM_OFF_FRM])
				{
					break;
				}

				local vbl = map_frm[j][FRM_OFF_VBL];
				CMND_SET_ENABLE(hMapActive, vbl);
				CMND_SET_ENABLE(hGoal, vbl);
				map_frm[j][FRM_OFF_CHK] = false;
				break;
			}
		}


		for( local j = 0; j < BAL_OFF_NUM; j++ )
		{

			if (bal_frm[j][FRM_OFF_CHK])
			{

				if (_cut != bal_frm[j][FRM_OFF_CUT])
				{
					break;
				}

				local cmr_frm = [
					0,
					0
				];
				CMND_GET_CAMERA_FRAME(hCamera, cmr_frm);
				local frm = cmr_frm[0];

				if (cmr_frm[0] == cmr_frm[1])
				{
					frm = 0;
				}


				if (frm < bal_frm[j][FRM_OFF_FRM])
				{
					break;
				}

				CMND_SET_ENABLE(ahBall[0], bal_frm[j][FRM_OFF_VBL]);
				CMND_SET_ENABLE(ahBall[1], bal_frm[j][FRM_OFF_VBL2]);
				CMND_SET_ENABLE(ahBall[2], bal_frm[j][FRM_OFF_VBL3]);
				CMND_SET_ENABLE(ahBall[3], bal_frm[j][FRM_OFF_VBL4]);
				bal_frm[j][FRM_OFF_CHK] = false;
				break;
			}
		}

	}

	function Appear_00( _data )
	{
		local frame = _data[0];
		local scale = 1.0;

		if (frame <= 7)
		{
			scale = frame / 7.0;
			scale = 1.0 - scale;
			scale *= 2.0;
			scale += 1.0;
		}
		else
		{

			if (frame <= 9)
			{
				frame -= 7;
				scale = frame / 2.0;
				scale *= 0.2;
				scale += 1.0;
			}
		}

		_data[2] = 0;
		_data[3] = 0;
		_data[4] = scale;
	}

	function Appear_01( _data )
	{
		local frame = _data[0];
		local pos_x = 0;
		local scale = 0.0;

		if (frame <= 7)
		{
			scale = frame / 7.0;
			scale = 1.0 - scale;
			pos_x = scale * 248;
			pos_x -= 16;
		}
		else
		{

			if (frame <= 10)
			{
				frame -= 7;
				scale = frame / 3.0;
				pos_x = scale * 24;
				pos_x -= 16;
			}
		}

		_data[2] = pos_x;
		_data[3] = 0;
		_data[4] = 1.0;
	}

	function Appear_02( _data )
	{
		local frame = _data[0];
		local scale = 1.0;

		if (frame <= 7)
		{
			scale = frame / 7.0;
			scale *= 1.2;
		}
		else
		{

			if (frame <= 9)
			{
				frame -= 7;
				scale = frame / 2.0;
				scale *= 0.30000001;
				scale = 1.2 - scale;
			}
		}

		_data[2] = 0;
		_data[3] = 0;
		_data[4] = scale;
	}

};
evID <- 0;
g_data <- CSkill();
ProgramDataSync <- function ( ... )
{
	g_data.sSkillName = vargv[0];
	g_data.bSuccess = vargv[1];
	g_data.iEvolution = vargv[2];
	g_data.iAppear = vargv[3];
	g_data.sMapName = vargv[4];
	g_data.bMapReverse = vargv[5];
	g_data.dbg_bFadeOff = vargv[6];

	if (7 < vargc)
	{
		g_data.iChain = vargv[7];

		if (8 < vargc && g_data.iChain == g_data.CHAIN_TYPE_FAILURE)
		{
			g_data.sFailureSkillName = vargv[8];
		}
	}

};
ProgramDataSyncExt <- function ( ... )
{
	g_data.bNoTelop = vargv[0];
	g_data.bDisableGoal = vargv[1];
	g_data.bReplay = vargv[2];
};
GetTrainingSuccess <- function ()
{
	return CMND_RANDOM(3);
};
SetupNum <- function ( ... )
{

	if (5 <= vargc)
	{
		g_data.iCutNum = vargv[0];
		g_data.iAtkNum = vargv[1];
		g_data.iDefNum = vargv[2];
		g_data.iBallNum = vargv[3];
		g_data.iEffNum = vargv[4];
	}

};
SetupMotion <- function ( _cut, _mot )
{
	local cut = _cut - 1;
	g_data.aMotion[cut] = _mot;
};
SetupAvatar <- function ( _atk, _def )
{
	g_data.aKeshinEnable[0] = _atk;
	g_data.aKeshinEnable[1] = _def;
};
SetupLinDisable <- function ()
{
	g_data.lin_disable = true;
};
SetupEnable <- function ( ... )
{
	local cut = vargv[0] - 1;
	local bit = 1 << cut;
	local off_tbl = [
		0,
		0,
		0,
		0
	];
	local name = vargv[1];
	local n = 0;

	for( local i = 2; i < vargc; i++ )
	{

		if (vargv[i])
		{
			off_tbl[n] = 1;
		}

		n++;
	}


	if (name == "map")
	{
		g_data.aMapCutOffBit = g_data.aMapCutOffBit | bit;
	}
	else
	{

		if (name == "gol")
		{
			g_data.aGoalCutOffBit = g_data.aGoalCutOffBit | bit;
		}
		else
		{

			if (name == "bal")
			{
				SetupOffBit(off_tbl, g_data.aBallCutOffBit, bit, 4);
			}
			else
			{

				if (name == "atk")
				{
					SetupOffBit(off_tbl, g_data.aAtkCutOffBit, bit, 3);
				}
				else
				{

					if (name == "def")
					{
						SetupOffBit(off_tbl, g_data.aDefCutOffBit, bit, 3);
					}
					else
					{

						if (name == "eff")
						{
							SetupOffBit(off_tbl, g_data.aEffCutOffBit, bit, 3);
						}
						else
						{

							if (name == "ava")
							{
								SetupOffBit(off_tbl, g_data.aKeshinCutOffBit, bit, 2);
							}
							else
							{

								if (name == "lgt")
								{
									SetupOffBit(off_tbl, g_data.aLightCutOffBit, bit, 4);
								}
								else
								{

									if (name == "bal_sdw")
									{
										SetupOffBit(off_tbl, g_data.aBallShadowCutOffBit, bit, 4);
									}
									else
									{

										if (name == "atk_sdw")
										{
											SetupOffBit(off_tbl, g_data.aAtkShadowCutOffBit, bit, 3);
										}
										else
										{

											if (name == "def_sdw")
											{
												SetupOffBit(off_tbl, g_data.aDefShadowCutOffBit, bit, 3);
											}
										}
									}
								}
							}
						}
					}
				}
			}
		}
	}

};
SetupOffBit <- function ( _tbl, _array, _bit, _num )
{

	for( local i = 0; i < _num; i++ )
	{

		if (_tbl[i] == 0)
		{
			_array[i] = _array[i] | _bit;
		}
	}

};
SetupFrameEnable <- function ( ... )
{
	local name = vargv[2];

	if (name == "map")
	{

		if (g_data.MAP_OFF_NUM < g_data.MAP_OFF_MAX)
		{
			local n = g_data.MAP_OFF_NUM;
			local tbl = [
				false,
				true
			];
			g_data.map_frm[n][g_data.FRM_OFF_CUT] = vargv[0] - 1;
			g_data.map_frm[n][g_data.FRM_OFF_FRM] = vargv[1] - 1;
			g_data.map_frm[n][g_data.FRM_OFF_VBL] = tbl[vargv[3]];
			g_data.map_frm[n][g_data.FRM_OFF_CHK] = true;
			g_data.MAP_OFF_NUM++;
		}
	}


	if (name == "bal")
	{

		if (g_data.BAL_OFF_NUM < g_data.BAL_OFF_MAX)
		{
			local n = g_data.BAL_OFF_NUM;
			local tbl = [
				false,
				true
			];
			g_data.bal_frm[n][g_data.FRM_OFF_CUT] = vargv[0] - 1;
			g_data.bal_frm[n][g_data.FRM_OFF_FRM] = vargv[1] - 1;
			g_data.bal_frm[n][g_data.FRM_OFF_VBL] = tbl[vargv[3]];
			g_data.bal_frm[n][g_data.FRM_OFF_CHK] = true;
			g_data.bal_frm[n][g_data.FRM_OFF_VBL2] = tbl[vargv[4]];
			g_data.bal_frm[n][g_data.FRM_OFF_VBL3] = tbl[vargv[5]];
			g_data.bal_frm[n][g_data.FRM_OFF_VBL4] = tbl[vargv[6]];
			g_data.BAL_OFF_NUM++;
		}
	}

};
SetupImageSize <- function ( _w, _h )
{
};
SetupProduction <- function ( ... )
{

	if (4 <= vargc)
	{
		g_data.pro_cut_s = vargv[0] - 1;
		g_data.pro_frm_s = vargv[1];
		g_data.pro_cut_e = vargv[2] - 1;
		g_data.pro_frm_e = vargv[3];
	}

};
SetupTrigger <- function ( _cut, _frame )
{
	g_data.iWazaTrgCut = _cut - 1;
	g_data.iWazaTrgFrame = _frame - 3;
};
SetupCharaCopy <- function ( _act, _copy_num )
{
	g_data.chara_copy[0] = _act;
	g_data.chara_copy[1] = _copy_num;
};
SetupChara <- function ( _array )
{
	local figre = [
		"",
		"a",
		"b",
		"b",
		"a",
		"s",
		"t",
		"a",
		"s"
	];
	local index = 0;

	for( local n = 0; n < g_data.iAtkNum; n++ )
	{
		g_data.ahAtk[n] = _array[index++];
		g_data.aAtkFigure[n] = figre[_array[index++]];
	}


	for( local n = 0; n < g_data.iDefNum; n++ )
	{
		g_data.ahDef[n] = _array[index++];
		g_data.aDefFigure[n] = figre[_array[index++]];
	}

};
SetupAvatarBaseID <- function ( _array )
{
	g_data.aKeshinBaseID[0] = _array[0];
	g_data.aKeshinBaseID[1] = _array[1];
};
Initialize <- function ( arg_tbl )
{
};
Main <- function ( arg_tbl )
{
	local IFLAG_BUILD_FINISH = 3;
	local IFLAG_WAIT_RUN_EVENT = 4;
	local IFLAG_END_AUTO_FADEIN_OFF = 6;
	local IFLAG_WAZA_GOAL_OFF = 11;
	CMND_SET_SYS_IFLAG(IFLAG_BUILD_FINISH, 0);
	local bFadeByScript = 0;

	if (CMND_GET_SYS_IFLAG(IFLAG_WAIT_RUN_EVENT) == 0)
	{
		StartBrightFade(SCREEN_A, -1.0, 5);
		bFadeByScript = 1;
	}

	CMND_START_SOCCER_VIEW();
	CallSkillFunc();
	local data_set = array(12, 0);
	CMND_SKILL_SETUP_CHARA(g_data.iAtkNum, g_data.iDefNum, data_set, g_data.chara_copy[0], g_data.chara_copy[1]);
	SetupChara(data_set);
	local avatar = array(2, 0);
	CMND_SKILL_SETUP_AVATAR(avatar);
	SetupAvatarBaseID(avatar);

	if (CMND_GET_SYS_IFLAG(IFLAG_WAZA_GOAL_OFF) == 1)
	{
		g_data.bDisableGoal = true;
	}



	g_data.CreateModelData();
	g_data.WaitLoadingModelData();
	SYS_CACHE_CLEAR();

	if ("CMND_SET_CHARA_SIL_WIDTH" in getroottable())
	{
		g_data.InitSilhouette();
	}

	CMND_SET_SYS_IFLAG(IFLAG_BUILD_FINISH, 1);

	while (CMND_GET_SYS_IFLAG(IFLAG_WAIT_RUN_EVENT) != 0)
	{
		suspend();
	}

	g_data.fade_in_flag = true;
	g_data.RunSkillChara();

	if (!g_data.dbg_bFadeOff)
	{
		StartBrightFade(SCREEN_A, -1.0, 5);
	}
	else
	{
		WaitFrame(5);
	}

	CMND_2DO_DELETE_TELOP("\x008bZ\x0090\x00ea\x0097p\x0096\x00bc");
	CMND_2DO_DELETE_TELOP("\x0088\x00a4\x008f\x00cc\x0090\x00ea\x0097p\x0096\x00bc");
	g_data.DeleteChara();
	CMND_END_SOCCER_VIEW();

	if (bFadeByScript != 0)
	{

		if (CMND_GET_SYS_IFLAG(IFLAG_END_AUTO_FADEIN_OFF) == 0)
		{
			StartBrightFade(SCREEN_A, 0.0, 30.0);
		}
	}

	CMND_SET_SYS_IFLAG(IFLAG_END_AUTO_FADEIN_OFF, false);
};
Finalize <- function ( arg_tbl )
{
};
skl_subev_ctx <- {};
CallSkillFunc <- function ()
{
	skl_subev_ctx = {};
	skl_subev_ctx.coro_num <- 0;
	skl_subev_ctx.coros <- [
		0,
		0,
		0,
		0
	];

	local path = "";

	if ((g_data.sSkillName == "whk0012" || g_data.sSkillName == "whk0065" || g_data.sSkillName == "whk0066") && g_data.iEvolution > 1) {

		path = "data/script/waza/" + g_data.sSkillName + "ev.nutb";

	} else {

		path = "data/script/waza/" + g_data.sSkillName + ".nutb";

	}

	local script = CMND_LOAD_SCRIPT(path, "skl_subev_ctx");

	while (CMND_WAIT_LDS(script))
	{
		suspend();
	}

	delegate this : skl_subev_ctx;
	skl_subev_ctx.SkillFunc(g_data.bSuccess);
	skl_subev_ctx = {};
};

