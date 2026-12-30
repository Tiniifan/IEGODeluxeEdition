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
InitBtl <- function ()
{
};
BtlSetting <- function ()
{
	CMND_BTL_SET_FORCE_WIN(true, 0, 1);
	CMND_BTL_SET_FORCE_WIN(true, 0, 0);
	CMND_BTL_SET_POS_LOCK(true, "para_cp0070", LOCK_TYPE_FIELDER);
	CMND_BTL_SET_POS_LOCK(true, "para_cp0069", LOCK_TYPE_FIELDER);
	CMND_BTL_SET_POS_LOCK(true, "para_cp0062", LOCK_TYPE_FIELDER);
	CMND_BTL_SET_POS_LOCK(true, "para_cp0064", LOCK_TYPE_FIELDER);
	CMND_BTL_SET_POS_LOCK(true, "para_cp0061", LOCK_TYPE_KEEPER);
};
ScBtlResult <- function ()
{
	CMND_BTL_SET_NOT_FORCE_FAUL_FLAG(false);
	local isWin = 0;
	isWin = CMND_BTL_GET_RESULT();
	CMND_SET_GLOBAL_BIT_FLAG(1352, 0);
	CMND_SET_GLOBAL_BIT_FLAG(131, 1);
	CMND_SET_GLOBAL_BIT_FLAG(1748, 1);
	OPEN_CPU_BTL_FLAG(1651);
	CMND_BTL_RESET_FORCE_WIN();
	CMND_BTL_RESET_FORCE_LOSE();
};
CallMatchBeginMatch <- function ()
{
};
CallMatchKickoffFirst <- function ()
{
	CMND_BTL_SET_TIMER("timer", 300);
};
CallMatchEndResultFirst <- function ()
{

	if (eventCounter == 4)
	{
		CMND_BTL_SET_EVPARAM(44020020);
		suspend();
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
		CMND_BTL_SET_EVPARAM(44020030);
		suspend();
		CMND_BTL_SET_TIMER("timer", 300);
		eventCounter++;
	}

};
CallMatchKickoffRestart <- function ()
{
};
CallMatchTimer <- function ( _timer)
{
	// Event at 05:00
	if (eventCounter == 0 && _timer == CMND_GET_HASH("timer"))
	{
		CMND_BTL_SET_EVPARAM(44020010, true);
		suspend();
		CMND_BTL_SET_BALL_HAVE(1, 0);
		CMND_BTL_SET_TIMER("timer", 1);
		eventCounter++;
		return;
	}

	// Event at 05:01
	if (eventCounter == 1 && _timer == CMND_GET_HASH("timer"))
	{
		CMND_BTL_SET_EVPARAM(44020012, true);
		suspend();
		CMND_BTL_ADD_POINT([
			0,
			1
		]);
		CMND_BTL_SET_POINT_HISTORY(1, 0, 10, "para_cp0069");
		CMND_BTL_SET_MATCH_PHASE(0, 600);
		CMND_BTL_SET_MATCH_RESTART(0);
		CMND_BTL_SET_TIMER("timer", 600);
		eventCounter++;
		return;
	}

	// Event at 20:00
	if (eventCounter == 2 && _timer == CMND_GET_HASH("timer"))
	{
		CMND_BTL_SET_EVPARAM(44020015);
		suspend();
		CMND_BTL_SET_BALL_HAVE(1, "para_cp0069");
		CMND_BTL_SET_TIMER("timer", 1);
		eventCounter++;
		return;
	}

	// Event at 20:01
	if (eventCounter == 3 && _timer == CMND_GET_HASH("timer"))
	{
		CMND_BTL_SET_EVPARAM(44020016);
		suspend();
		CMND_BTL_ADD_POINT([
			0,
			1
		]);
		CMND_BTL_SET_POINT_HISTORY(1, 0, 22, "para_cp0069");
		CMND_BTL_SET_NEXT_STATE(22);
		eventCounter++;
		return;
	}

	// Event at 05:00 2nd
	if (eventCounter == 6 && _timer == CMND_GET_HASH("timer"))
	{
		CMND_BTL_SET_EVPARAM(44020040);
		suspend();
		CMND_BTL_ADD_POINT([
			0,
			1
		]);
		CMND_BTL_SET_POINT_HISTORY(1, 1, 7, "para_cp0069");
		CMND_BTL_SET_MATCH_PHASE(1, 7*60);
		CMND_BTL_SET_TIMER("timer", 1);
		CMND_BTL_SET_MATCH_RESTART(0);
		eventCounter++;
		return;
	}

	// Event at 07:01 2nd
	if (eventCounter == 7 && _timer == CMND_GET_HASH("timer"))
	{
		CMND_BTL_SET_EVPARAM(44020050);
		suspend();
		CMND_BTL_SET_BALL_HAVE(1, "para_cp0070");
		CMND_BTL_SET_CHARA_POS(1, "para_cp0070", [
			0.0,
			-0.2,
			0.0
		]);
		CMND_BTL_SET_TIMER("timer", 1);
		eventCounter++;
		return;
	}

	// Enchaînement de cinématiques
	if (eventCounter == 8 && _timer == CMND_GET_HASH("timer"))
	{
		CMND_BTL_SET_EVPARAM(44020060);
		suspend();
		CMND_BTL_SET_TIMER("timer", 0);
		eventCounter++;
		return;
		}
	if (eventCounter == 9 && _timer == CMND_GET_HASH("timer"))
	{
		CMND_BTL_SET_EVPARAM(44020062);
		suspend();
		CMND_BTL_SET_TIMER("timer", 0);
		eventCounter++;
		return;
		}
	if (eventCounter == 10 && _timer == CMND_GET_HASH("timer"))
	{
		CMND_BTL_SET_EVPARAM(44020064);
		suspend();
		CMND_BTL_SET_TIMER("timer", 0);
		eventCounter++;
		return;
		}
	if (eventCounter == 11 && _timer == CMND_GET_HASH("timer"))
	{
		CMND_BTL_SET_EVPARAM(44020066);
		suspend();
		CMND_BTL_ADD_POINT([
			1,
			0
		]);
		CMND_BTL_SET_POINT_HISTORY(0, 1, 28, "para_cp0009");
		CMND_BTL_SET_PURPOSE(0, -1, false, 60, 0);
		CMND_BTL_SET_PURPOSETEXT(false, 0, 0);
		CMND_BTL_SET_DPURPOSETEXT(0, 0);
		CMND_BTL_SET_MATCH_EFFECT(0, 0);
		CMND_BTL_SET_FORCE_TOUGH(false, "para_cp0008");
		ScBtlResult();
		CMND_BTL_RESET_POS_LOCK();
		CMND_BTL_NO_LOSSTIME(true);
		CMND_BTL_SET_MATCH_PHASE(1, 1830);
		eventCounter++;
		return;
		}
};
CallMatchGoalEnd <- function ( teamInGoal, idSh, idKp )
{

	if (teamInGoal == 0)
	{
	}

};
CallMatchEndMatch <- function ( teamWin, id0, id1 )
{
	CMND_BTL_SET_EVPARAM(0, 0, 0, 0, 0);
};