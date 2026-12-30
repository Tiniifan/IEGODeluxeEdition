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
tornado_interval_save <- 0;
htrn <- -1;
InitBtl <- function ()
{
};
BtlSetting <- function ()
{
	CMND_BTL_SET_POS_LOCK(true, "para_cp0161", LOCK_TYPE_KEEPER);
	CMND_BTL_SET_POS_LOCK(true, "para_cp0168", LOCK_TYPE_FIELDER);
	CMND_BTL_SET_POS_LOCK(true, "para_cp0166", LOCK_TYPE_FIELDER);
	CMND_BTL_SET_POS_LOCK(true, "para_cp0013", LOCK_TYPE_FIELDER);
	CMND_BTL_SET_POS_LOCK(true, "para_cp0171", LOCK_TYPE_FIELDER);
	htrn = CMND_BTL_REG_TORNADE();
	TORNADO_GENERATE_ENABLE = 0;
};
ScBtlResult <- function ()
{
	local isWin = 0;
	isWin = CMND_BTL_GET_RESULT();

	if (isWin)
	{
		CMND_SET_GLOBAL_BIT_FLAG(1362, 1);
		CMND_SET_GLOBAL_BIT_FLAG(1748, 1);
		OPEN_CPU_BTL_FLAG(1656);
	}
	else
	{
		CMND_SET_GLOBAL_BIT_FLAG(1362, 0);
		CMND_SET_GLOBAL_BIT_FLAG(644, 1);
	}

	CMND_BTL_RESET_FORCE_WIN();
	CMND_BTL_RESET_FORCE_LOSE();
	TORNADO_GENERATE_ENABLE = 1;
};
CallMatchBeginMatch <- function ()
{
	CMND_BTL_SET_MATCH_EFFECT(0, 0);
};
CallMatchKickoffFirst <- function ()
{
	CMND_BTL_SET_TIMER("timer", 300);
};
CallMatchEndResultFirst <- function ()
{

	if (eventCounter == 4)
	{
		RunEv44070070();
		eventCounter++;
	}

};
CallMatchEndHalf <- function ( teamWin, id0, id1 )
{
};
CallMatchKickoffSecond <- function ()
{
	if (eventCounter == 5)
	{
		RunEv44070090();
		CMND_BTL_SET_TIMER("timer", 600);
		eventCounter++;
	}
};
CallMatchEndMatch <- function ( teamWin, id0, id1 )
{
};
CallPurposeMarker <- function ()
{
};
CallMatchTimer <- function ( _timer )
{
	// Event at 05:00
	if (eventCounter == 0 && _timer == CMND_GET_HASH("timer"))
	{
		CMND_BTL_SET_EVPARAM(44070050);
		suspend();
		CMND_BTL_SET_BALL_HAVE(1, 0);
		TORNADO_GENERATE_ENABLE = 1;
		CMND_BTL_SET_TIMER("timer", 0);
		eventCounter++;
		return;
	}
	if (eventCounter == 1 && _timer == CMND_GET_HASH("timer"))
	{
		CMND_BTL_SET_EVPARAM(44070052);
		suspend();
		CMND_BTL_SET_BALL_HAVE(0, "para_cp0015");
		CMND_BTL_SET_TIMER("timer", 300);
		eventCounter++;
		return;
	}

	// Event a 10:00
	if (eventCounter == 2 && _timer == CMND_GET_HASH("timer"))
	{
		CMND_BTL_SET_EVPARAM(44070054);
		suspend();
		CMND_BTL_SET_BALL_HAVE(1, "para_cp0013");
		CMND_BTL_SET_SKILL_EFFECT(0, "para_cp0008", 39);
		CMND_BTL_SET_TIMER("timer", 600);
		eventCounter++;
		return;
	}
	// Event a 20:00
	if (eventCounter == 3 && _timer == CMND_GET_HASH("timer"))
	{
		CMND_BTL_SET_EVPARAM(44070060);
		suspend();
		CMND_BTL_SET_BALL_HAVE(0, "para_cp0008");
		eventCounter++;
		return;
	}

	if (eventCounter == 6 && _timer == CMND_GET_HASH("timer"))
	{
		CMND_BTL_SET_EVPARAM(44070092);
		suspend();
		CMND_BTL_SET_BALL_HAVE(1, "para_cp0013");
		CMND_BTL_RESET_POS_LOCK();
		eventCounter++;
		return;
	}
};
CallMatchHitTornade <- function ( _uChrID )
{
};
RunEv44070070 <- function ()
{
	CMND_BTL_SET_POS_LOCK(false, "para_cp0003", LOCK_TYPE_BENCH);
	CMND_BTL_SET_POS_LOCK(true, "para_cp0003", LOCK_TYPE_FIELDER);
	CMND_BTL_SET_EVPARAM(44070070);
	suspend();
};
RunEv44070090 <- function ()
{
	CMND_BTL_SET_EVPARAM(44070090);
	suspend();
	CMND_BTL_SET_BALL_HAVE(0, "para_cp0015");
};

