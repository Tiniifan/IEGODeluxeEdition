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
timeEv44080050 <- 300;
timeEv44080052_limit <- 0;
timeEv44080054_limit <- 0;
timeEv44080070_limit <- 0;
timeEv44080090_limit <- 0;
timeEv44080092 <- 180;
timeEv44080092_limit <- 0;
timeEv44080094_limit <- 0;
idKageyama <- 17;
PASS_NUM_3 <- 3;
InitBtl <- function ()
{
};
BtlSetting <- function ()
{
	CMND_BTL_SET_POS_LOCK(true, "para_cp0210", LOCK_TYPE_FIELDER);
	CMND_BTL_SET_POS_LOCK(true, "para_cp0205", LOCK_TYPE_FIELDER);
	CMND_BTL_SET_POS_LOCK(true, "para_cp0209", LOCK_TYPE_FIELDER);
	CMND_BTL_SET_POS_LOCK(true, "para_cp0206", LOCK_TYPE_FIELDER);
	CMND_BTL_SET_POS_LOCK(true, "para_cp0203", LOCK_TYPE_FIELDER);
	CMND_BTL_SET_POS_LOCK(true, "para_cp0201", LOCK_TYPE_KEEPER);
	CMND_BTL_SET_SKILL_BAN(true, "para_cp0210", "whs0029");
	CMND_BTL_SET_SKILL_BAN(true, "para_cp0210", "whs0012");
	CMND_BTL_SET_SKILL_BAN(true, "para_cp0210", "whs0002");
};
ScBtlResult <- function ()
{
	CMND_BTL_SET_SKILL_BAN(false, "para_cp0210", "whs0029");
	CMND_BTL_SET_SKILL_BAN(false, "para_cp0210", "whs0012");
	CMND_BTL_SET_SKILL_BAN(false, "para_cp0210", "whs0002");
	CMND_BTL_SET_DISABLE_AVATER("para_cp0210", false);
	local isWin = 0;
	isWin = CMND_BTL_GET_RESULT();

	if (isWin)
	{
		CMND_SET_GLOBAL_BIT_FLAG(1364, 1);
		CMND_SET_GLOBAL_BIT_FLAG(1748, 1);
		OPEN_CPU_BTL_FLAG(1657);
	}
	else
	{
		CMND_SET_GLOBAL_BIT_FLAG(1364, 0);
		CMND_SET_GLOBAL_BIT_FLAG(745, 1);
	}

};
CallMatchBeginMatch <- function ()
{
	CMND_BTL_SET_MATCH_EFFECT(0, 0);
};
CallMatchKickoffFirst <- function ()
{
	CMND_BTL_SET_DISABLE_AVATER("para_cp0210", true);
	CMND_BTL_ADD_POINT([
		0,
		1
	]);
	CMND_BTL_SET_POINT_HISTORY(1, 0, 1, "para_cp0210");
	CMND_BTL_SET_MATCH_RESTART(0);
	CMND_BTL_SET_SKILL_BAN(false, "para_cp0210", "whs0029");
	CMND_BTL_SET_SKILL_BAN(false, "para_cp0210", "whs0012");
	CMND_BTL_SET_SKILL_BAN(false, "para_cp0210", "whs0002");
	CMND_BTL_SET_EVPARAM(44080050);
	suspend();
	CMND_BTL_SET_MATCH_PHASE(0, 60);
	CMND_BTL_SET_TIMER("timer", 9*60);
};
CallMatchEndResultFirst <- function ()
{

	if (eventCounter == 3)
	{
		RunEv44080080();
		eventCounter++;
	}

};
CallMatchEndHalf <- function ( teamWin, id0, id1 )
{
};
CallMatchKickoffSecond <- function ()
{
	if (eventCounter == 4)
	{
		RunEv44080090();
		CMND_BTL_SET_TIMER("timer", 0);
		eventCounter++;
	}
};
CallMatchEndMatch <- function ( teamWin, id0, id1 )
{
};
CallMatchTimer <- function ( _timer )
{
	// Event at 10:00
	if (eventCounter == 0 && _timer == CMND_GET_HASH("timer"))
	{
		CMND_BTL_SET_MATCH_EFFECT(0, 0);
		CMND_BTL_SET_DISABLE_AVATER("para_cp0210", false);
		CMND_BTL_SET_AVATER("para_cp0210", "ck0008", 1);
		CMND_BTL_SET_EVPARAM(44080052);
		suspend();
		CMND_BTL_SET_TIMER("timer", 0);
		eventCounter++;
		return;
	}
	if (eventCounter == 1 && _timer == CMND_GET_HASH("timer"))
	{
		CMND_BTL_SET_POS_LOCK(false, format("para_cp%04d", idKageyama), LOCK_TYPE_BENCH);
		CMND_BTL_SET_POS_LOCK(true, format("para_cp%04d", idKageyama), LOCK_TYPE_FIELDER);
		CMND_BTL_SET_EVPARAM(44080054);
		suspend();
		CMND_BTL_SET_MATCH_RESTART(1, 3, [
			0.2,
			0.0,
			-0.85000002
		]);
		CMND_BTL_SET_TIMER("timer", 300);
		eventCounter++;
		return;
	}

	// Event à 15:00
	if (eventCounter == 2 && _timer == CMND_GET_HASH("timer"))
	{
		CMND_BTL_SET_EVPARAM(44080070);
		suspend();
		local time = CMND_BTL_GET_MATCH_TIME();
		CMND_BTL_ADD_POINT([
			1,
			0
		]);
		CMND_BTL_SET_POINT_HISTORY(0, 0, time / 60, format("para_cp%04d", idKageyama));
		CMND_BTL_LEARNING_TACTICS(0, "wht0003");
		CMND_BTL_SET_MATCH_RESTART(1);
		CMND_BTL_SET_TIMER("timer", 0);
		eventCounter++;
		return;
	}
		// Event à 05:00 2nd mi temps
		if (eventCounter == 5 && _timer == CMND_GET_HASH("timer"))
		{
			CMND_BTL_SET_EVPARAM(44080092);
			suspend();
			CMND_BTL_SET_BALL_HAVE(1, "para_cp0216");
			CMND_BTL_SET_TIMER("timer", 0);
			eventCounter++;
			return;
		}
		if (eventCounter == 6 && _timer == CMND_GET_HASH("timer"))
		{
			CMND_BTL_SET_EVPARAM(44080094);
			suspend();
			CMND_BTL_SET_BALL_HAVE(0, "para_cp0016");
			CMND_BTL_SET_MATCH_PHASE(1, 300);
			CMND_BTL_RESET_POS_LOCK();
			eventCounter++;
			return;
		}
};
CallPurposeMarker <- function ()
{
};
RunEv44080080 <- function ()
{
	CMND_BTL_SET_EVPARAM(44080080);
	suspend();
	CMND_BTL_SET_MATCH_PHASE(1, 60);
	CMND_BTL_SET_POS_LOCK(false, "para_cp0216", LOCK_TYPE_BENCH);
	CMND_BTL_SET_POS_LOCK(true, "para_cp0216", LOCK_TYPE_FIELDER);
	CMND_BTL_CHANGR_MEMBER_POS(1, "para_cp0216", 11);
};
RunEv44080090 <- function ()
{
	CMND_BTL_SET_EVPARAM(44080090);
	suspend();
};

