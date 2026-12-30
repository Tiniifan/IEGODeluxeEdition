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
evCnt <- 0;
InitBtl <- function ()
{
};
BtlSetting <- function ()
{
	CMND_BTL_SET_POS_LOCK(true, "para_cp0249", LOCK_TYPE_FIELDER);
	CMND_BTL_SET_POS_LOCK(true, "para_cp0250", LOCK_TYPE_FIELDER);
	CMND_BTL_SET_POS_LOCK(true, "para_cp0251", LOCK_TYPE_FIELDER);
	CMND_BTL_SET_POS_LOCK(true, "para_cp0243", LOCK_TYPE_FIELDER);
	CMND_BTL_SET_POS_LOCK(true, "para_cp0245", LOCK_TYPE_FIELDER);
	CMND_BTL_SET_SKILL_BAN(true, "para_cp0249", "whs0017");
};
ScBtlResult <- function ()
{
	local isWin = 0;
	isWin = CMND_BTL_GET_RESULT();

	if (isWin)
	{
		CMND_SET_GLOBAL_BIT_FLAG(1370, 1);
		CMND_SET_GLOBAL_BIT_FLAG(1748, 1);
		OPEN_CPU_BTL_FLAG(1659);
	}
	else
	{
		CMND_SET_GLOBAL_BIT_FLAG(1370, 0);
	}

};
CallMatchBeginMatch <- function ()
{
	CMND_BTL_SET_MATCH_EFFECT(0, 0);
};
CallMatchKickoffFirst <- function ()
{
	CMND_BTL_SET_DISABLE_AVATER("para_cp0249", true);
	CMND_BTL_SET_EVPARAM(44100010);
	suspend();
	CMND_BTL_SET_BALL_HAVE(1, "para_cp0250");
	CMND_BTL_SET_TIMER("timer", 0);
};
CallMatchEndResultFirst <- function ()
{
	CMND_BTL_SET_POS_LOCK(false, "para_cp0001", LOCK_TYPE_KEEPER);
	CMND_BTL_SET_POS_LOCK(true, "para_cp0001", LOCK_TYPE_FIELDER);
	CMND_BTL_SET_POS_LOCK(true, "para_cp0005", LOCK_TYPE_KEEPER);
	CMND_BTL_SET_EVPARAM(44100030);
	suspend();
};
CallMatchEndHalf <- function ( teamWin, id0, id1 )
{
};
CallMatchKickoffSecond <- function ()
{
	if (eventCounter == 3)
	{
		CMND_BTL_SET_EVPARAM(44100040);
		suspend();
		CMND_BTL_SET_TIMER("timer", 300);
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
	// Event at 01:00
	if (eventCounter == 0 && _timer == CMND_GET_HASH("timer"))
	{
		CMND_BTL_SET_EVPARAM(44100012);
		suspend();
		CMND_BTL_SET_SKILL_BAN(true, "para_cp0004", "whd0022");
		CMND_BTL_SET_DISABLE_AVATER("para_cp0249", false);
		CMND_BTL_SET_SKILL_BAN(false, "para_cp0249", "whs0017");
		local point = [
			0,
			1
		];
		CMND_BTL_ADD_POINT(point);
		CMND_BTL_SET_POINT_HISTORY(1, 0, 1, "para_cp0249");
		CMND_BTL_SET_MATCH_PHASE(0, 60);
		CMND_BTL_SET_MATCH_RESTART(0);
		CMND_BTL_SET_PURPOSE(0);
		CMND_BTL_SET_PURPOSETEXT(true, "purpose_080");
		CMND_BTL_SET_MATCH_EFFECT(1, 0);
		eventCounter++;
		return;
	}

		// Event at 05:00
		if (eventCounter == 2 && _timer == CMND_GET_HASH("timer"))
		{
			CMND_BTL_SET_EVPARAM(44100022);
			suspend();
			CMND_BTL_SET_BALL_HAVE(1, "para_cp0249");
			CMND_BTL_SET_CHARA_POS(1, "para_cp0249", [
				0.0,
				-0.2,
				0
			]);
			CMND_BTL_SET_CHARA_POS(0, "para_cp0008", [
				0.0,
				-0.5,
				0
			]);
			eventCounter++;
			return;
		}

		if (eventCounter == 4 && _timer == CMND_GET_HASH("timer"))
		{
			CMND_BTL_SET_EVPARAM(44100050);
			suspend();
			CMND_BTL_SET_BALL_HAVE(0, "para_cp0004");
			CMND_BTL_SET_FORCE_WIN(false, 0, 1, true);
			CMND_BTL_SET_FORCE_WIN(false, 0, 0, true);
			CMND_BTL_SET_SKILL_BAN(false, "para_cp0004", "whd0022");
			CMND_BTL_RESET_POS_LOCK();
			eventCounter++;
			return;
		}
};
CallMatchGoalEnd <- function ( teamInGoal, idSh, idKp )
{
	if (eventCounter == 1 && teamInGoal == 1)
	{
		CMND_BTL_SET_EVPARAM(44100020);
		suspend();
		CMND_BTL_SET_PURPOSE(0);
		CMND_BTL_SET_PURPOSETEXT(false);
		CMND_BTL_SET_MATCH_EFFECT(0, 0);
		CMND_BTL_SET_MATCH_PHASE(0, 900);
		CMND_BTL_SET_MATCH_RESTART(1);
		CMND_BTL_SET_TIMER("timer", 0);
		eventCounter++;
		return;
	}
};