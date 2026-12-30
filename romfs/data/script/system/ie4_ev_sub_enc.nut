encChrHdl <- 0;
mapID <- "";
btlID <- 0;
tlkType <- false;
lose <- 0;
ppt <- 0;
fpt <- 0;
ecnIdx <- 0;
wait <- false;
Initialize <- function ( _arg_tbl )
{
};
TurnAct <- function ( ctrlHdl, encChrHdl )
{
	CMND_CHR_TURN_TRG(ctrlHdl, encChrHdl, 0.0, 25.0, true);
	CMND_CHR_TURN_TRG(encChrHdl, ctrlHdl, 0.0, 25.0, true);

	while (true)
	{
		local loop_ctrl = CMND_CHR_POS_VAL_IS_MOVING(ctrlHdl);
		local loop_npc = CMND_CHR_POS_VAL_IS_MOVING(encChrHdl);

		if (!loop_ctrl)
		{
			CMND_SET_MOTION(ctrlHdl, "\x0097\x00a7\x0082\x00bf01");
		}


		if (!loop_npc)
		{
			CMND_SET_MOTION(encChrHdl, "\x0097\x00a7\x0082\x00bf01");
		}


		if (!loop_ctrl && !loop_npc)
		{
			break;
		}

		SYS_EVENT_STEP();
		suspend();
	}

	CMND_SET_MOTION(encChrHdl, "\x0097\x00a7\x0082\x00bf01\x0089\x00ef\x0098b01");
};
Main <- function ( _arg_tbl )
{

	if (lose > 0)
	{
		StartBrightFade(SCREEN_AB, 0.0, 30);
		WaitFrame(5);
		local encIndex = CMND_GET_ENCCHR_INDEX();

		if (encIndex >= 0)
		{
			local encChrHdl = CMND_GET_ENCCHR_HANDLE(encIndex);
			local mesID = CMND_GET_ENCCHR_TALK_ID(encIndex, lose);

			if (mesID != 0)
			{
				local ctrlHdl = CMND_GET_CHARA_HANDLE(1, true);
				TurnAct(ctrlHdl, encChrHdl);

				if (mesID != 0)
				{
					CreateSpeech(mesID);
				}
			}


			if (lose == 1)
			{
				CMND_ADD_ENCCHR_DERAY(encIndex);
			}
		}
	}
	else
	{

		local encount = true;
		local talk_type = false;

		if (tlkType)
		{
			local ctrlHdl = CMND_GET_CHARA_HANDLE(1, true);
			local mesID = CMND_GET_ENCCHR_TALK_ID(ecnIdx, 0);
			TurnAct(ctrlHdl, encChrHdl);

			if (mesID != 0)
			{
				CreateSpeech(mesID);
				talk_type = true;
				local ret = CMND_MESWIN_GET_SEL();

				if (ret != 0)
				{
					encount = false;
				}
			}
		}


		if (encount)
		{

			if (talk_type)
			{
				CMND_SET_ENCOUNT_INFO(ecnIdx);
			}
			else
			{
				CMND_SET_MOTION(encChrHdl, "\x0097\x00a7\x0082\x00bf01");
			}

			EncountEffect();
			CMND_SOCCER_BATTLE(mapID, btlID, {});
		}
	}

};
Finalize <- function ( _arg_tbl )
{
};
SetupParam <- function ( _encChrHdl, _mapID, _btlID, _tlkType, _ecnIdx, _wait )
{
	encChrHdl = _encChrHdl;
	mapID = _mapID;
	btlID = _btlID;
	tlkType = _tlkType;
	ecnIdx = _ecnIdx;
	wait = _wait;
};
SetParamLose <- function ( _lose, _ppt, _fpt )
{
	lose = _lose;
	ppt = _ppt;
	fpt = _fpt;
};

