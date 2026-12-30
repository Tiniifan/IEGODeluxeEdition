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
evCnt <- 0;
InitBtl <- function ()
{
};
BtlSetting <- function ()
{
	CMND_BTL_SET_POS_LOCK(true, "para_cp0290", LOCK_TYPE_FIELDER);
	CMND_BTL_SET_POS_LOCK(true, "para_cp0289", LOCK_TYPE_FIELDER);
	CMND_BTL_SET_POS_LOCK(true, "para_cp0288", LOCK_TYPE_FIELDER);
	CMND_BTL_SET_POS_LOCK(true, "para_cp0291", LOCK_TYPE_FIELDER);
	CMND_BTL_SET_POS_LOCK(true, "para_cp0281", LOCK_TYPE_KEEPER);
};
ScBtlResult <- function ()
{
	local isWin = 0;
	isWin = CMND_BTL_GET_RESULT();

	if (isWin)
	{
		CMND_SET_GLOBAL_BIT_FLAG(1372, 1);
		CMND_SET_GLOBAL_BIT_FLAG(1748, 1);
		OPEN_CPU_BTL_FLAG(1660);
	}
	else
	{
		CMND_SET_GLOBAL_BIT_FLAG(1372, 0);
	}

};
CallMatchBeginMatch <- function ()
{
};
CallMatchKickoffFirst <- function ()
{
	CMND_BTL_SET_EVPARAM(44110010);
	suspend();
	local time = CMND_BTL_GET_MATCH_TIME();
	local point = [
		0,
		1
	];
	CMND_BTL_ADD_POINT(point);
	CMND_BTL_SET_POINT_HISTORY(1, 0, 5, "para_cp0290");
	CMND_BTL_SET_AVATER("para_cp0290", "ck0004", 1);
	CMND_BTL_SET_MATCH_RESTART(0);
	CMND_BTL_SET_TIMER("timer", 0);
};
CallMatchTimer <- function ( timerID )
{
};
CallMatchEndResultFirst <- function ()
{
	CMND_BTL_SET_POS_LOCK(false, "para_cp0001", LOCK_TYPE_KEEPER);
	CMND_BTL_SET_POS_LOCK(true, "para_cp0001", LOCK_TYPE_BENCH);
	CMND_BTL_SET_POS_LOCK(true, "para_cp0005", LOCK_TYPE_KEEPER);
	CMND_BTL_SET_EVPARAM(44110030);
	suspend();
	evCnt++;
};
CallMatchEndHalf <- function ( teamWin, id0, id1 )
{
};
CallMatchKickoffSecond <- function ()
{
	CMND_BTL_SET_TIMER("timer", 300);
};
CallPurposeMarker <- function ()
{
};
CallMatchGoalEnd <- function ( teamInGoal, idSh, idKp )
{

	if (evCnt == 3 && teamInGoal == 1)
	{
		evCnt++;
		CMND_BTL_SET_EVPARAM(44110050);
		suspend();
		CMND_BTL_SET_AVATER("para_cp0009", "ck0003", 0);
		CMND_BTL_SET_AVATER("para_cp0010", "ck0002", 0);
		local time = CMND_BTL_GET_MATCH_TIME();
		local point = [
			1,
			0
		];
		CMND_BTL_ADD_POINT(point);
		CMND_BTL_SET_POINT_HISTORY(0, 1, 10, "para_cp0008");
		CMND_BTL_SET_FORCE_LOSE(false, 0, 1, true);
		CMND_BTL_SET_PURPOSE(0);
		CMND_BTL_SET_PURPOSETEXT(false);
		CMND_BTL_SET_MATCH_EFFECT(0, 0);
		CMND_BTL_SET_AVATER("para_cp0290", "ck0004", 1);
		CMND_BTL_SET_AVATER("para_cp0008", "ck0030", 0);
		CMND_BTL_RESET_AVATER(0, "para_cp0009");
		CMND_BTL_RESET_AVATER(0, "para_cp0010");
		CMND_BTL_SET_MATCH_PHASE(1, 600);
		CMND_BTL_SET_TIMER("timer", 900);
	}

};
CallMatchTimer <- function ( _timer )
{
	// Event a 5:00
	if (evCnt == 0 && _timer == CMND_GET_HASH("timer"))
	{
		CMND_BTL_SET_PURPOSE(0);
		CMND_BTL_SET_PURPOSETEXT(false);
		CMND_BTL_SET_EVPARAM(44110020);
		CMND_BTL_SET_MATCH_PHASE(0, 300);
		suspend();
		evCnt++;
		return;
	}

	// Event à 5:00 M2
	if (evCnt == 2 && _timer == CMND_GET_HASH("timer"))
	{
		CMND_BTL_SET_PURPOSE(0);
		CMND_BTL_SET_EVPARAM(44110040);
		suspend();

		if (CMND_BTL_GET_AVATER_NUM(0) >= 3 && !CMND_BTL_HAS_AVATER("para_cp0008"))
		{
			CMND_BTL_RESET_AVATER(0);
		}

		CMND_BTL_RESET_AVATER("para_cp0008", "ck0001", 0);
		CMND_BTL_SET_BALL_HAVE(0, "para_cp0008");
		CMND_BTL_SET_PURPOSETEXT(true, "purpose_080");
		CMND_BTL_SET_FORCE_WIN(false, 0, 0, true);
		CMND_BTL_SET_FORCE_WIN(false, 0, 1, true);
		CMND_BTL_SET_FORCE_LOSE(true, 0, 1, true);
		CMND_BTL_SET_MATCH_EFFECT(1, 0);
		CMND_BTL_SET_AVATER("para_cp0290", "ck0004", 1);
		CMND_BTL_SET_AVATER("para_cp0008", "ck0033", 0);
		CMND_BTL_SET_MATCH_PHASE(1, 300);
		evCnt++;
		return;
	}

	// Event à 25:00 M2
	if (evCnt == 4 && _timer == CMND_GET_HASH("timer"))
	{
		CMND_BTL_SET_PURPOSE(0);
		CMND_BTL_SET_PURPOSETEXT(false);
		evCnt++;
		CMND_BTL_SET_EVPARAM(44110060);
		suspend();
		CMND_BTL_SET_MATCH_RESTART(1, 3, [
			0.2,
			0.0,
			-0.85000002
		]);
		CMND_BTL_RESET_POS_LOCK();
		return;
	}

};
CallMatchEndMatch <- function ( teamWin, id0, id1 )
{
};

