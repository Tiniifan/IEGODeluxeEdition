OPEN_CPU_BTL_FLAG <- function ( _flag )
{
	CMND_SET_GLOBAL_BIT_FLAG(_flag, 1);

	for( local i = 1650; i <= 1678; i++ )
	{

		if (!CMND_GET_GLOBAL_BIT_FLAG(i))
		{
			return;
		}
	}

	CMND_SET_GLOBAL_BIT_FLAG(1679, 1);
};
eventCounter <- 0;
timeEv44060020 <- 30;
timeEv44060040 <- 30;
InitBtl <- function ()
{
};
BtlSetting <- function ()
{
	CMND_BTL_SET_POS_LOCK(true, "para_cp0149", LOCK_TYPE_FIELDER);
	CMND_BTL_SET_POS_LOCK(true, "para_cp0146", LOCK_TYPE_FIELDER);
	CMND_BTL_SET_POS_LOCK(true, "para_cp0150", LOCK_TYPE_FIELDER);
	CMND_BTL_CHANGE_UNIFORM(0, "para_cp0010", 903, 0, 0, 903);
};
ScBtlResult <- function ()
{
	local isWin = 0;
	isWin = CMND_BTL_GET_RESULT();

	if (isWin)
	{
		CMND_SET_GLOBAL_BIT_FLAG(518, 1);
		CMND_SKILL_UNLOCK("para_cp0008", "whd0008");
	}
	else
	{
		CMND_SET_GLOBAL_BIT_FLAG(518, 0);
		CMND_SET_GLOBAL_BIT_FLAG(516, 1);
	}

};
CallMatchBeginMatch <- function ()
{
	CMND_BTL_SET_FORCE_WIN(true, 0, 0, true);
	CMND_BTL_SET_FORCE_WIN(true, 0, 1, true);
};
CallMatchKickoffFirst <- function ()
{
	CMND_BTL_SET_PURPOSE(2, 8, true, 0, 0.0, -0.55000001);
	CMND_BTL_SET_PURPOSETEXT(true, "purpose_021", "para_cp0008");
	CMND_BTL_SET_MATCH_EFFECT(1, 0);
};
CallMatchEndCommandBattle <- function ( teamWin, tm0pl0, tm0pl1, tm0pl2, tm1pl0, tm1pl1, tm1pl2 )
{
};
CallPurposeMarker <- function ()
{
	SPrint("CallPurposeMarker");

	if (eventCounter == 0)
	{
		SPrint("RunEv44060010");
		RunEv44060010();
		eventCounter++;
	}
	else
	{

		if (eventCounter == 1)
		{
			RunEv44060040();
			eventCounter++;
		}
	}

};
CallMatchEndResultFirst <- function ()
{
};
CallMatchEndHalf <- function ( teamWin, id0, id1 )
{
};
CallMatchKickoffSecond <- function ()
{
};
CallMatchEndMatch <- function ( teamWin, id0, id1 )
{
	CMND_BTL_SET_PURPOSE(0, -1, false, 0);
	CMND_BTL_SET_PURPOSETEXT(false, 0, 0);
};
CallMatchTimer <- function ( _timer )
{
};
RunEv44060010 <- function ()
{
	CMND_BTL_SET_EVPARAM(44060010);
	suspend();
	CMND_BTL_SET_BALL_HAVE(1, "para_cp0149");
	CMND_BTL_SET_PURPOSE(8);
	CMND_BTL_SET_PURPOSETEXT(true, "purpose_062");
};
RunEv44060040 <- function ()
{
	CMND_BTL_SET_EVPARAM(44060040);
	suspend();
	CMND_SKILL_UNLOCK("para_cp0008", "whd0008");
	CMND_BTL_SET_PURPOSE(0, -1, false, 0);
	CMND_BTL_SET_PURPOSETEXT(false, 0, 0);
	CMND_BTL_SET_MATCH_EFFECT(0, 0);
	CMND_SET_GLOBAL_BIT_FLAG(518, 1);
	CMND_SET_GLOBAL_BIT_FLAG(62);
	CMND_BTL_END_MATCH();
};

