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
	CMND_BTL_SET_POS_LOCK(true, "para_cp0131", LOCK_TYPE_FIELDER);
	CMND_BTL_SET_POS_LOCK(true, "para_cp0130", LOCK_TYPE_FIELDER);
	CMND_BTL_SET_POS_LOCK(true, "para_cp0121", LOCK_TYPE_KEEPER);
	CMND_BTL_SET_FORCE_WIN(true, 0, 0, true);
	CMND_BTL_SET_FORCE_WIN(true, 0, 1, true);
};
ScBtlResult <- function ()
{
	local isWin = 0;
	isWin = CMND_BTL_GET_RESULT();

	if (isWin)
	{
		CMND_SET_GLOBAL_BIT_FLAG(1358, 1);
		CMND_SET_GLOBAL_BIT_FLAG(1748, 1);
		OPEN_CPU_BTL_FLAG(1654);
	}
	else
	{
		CMND_SET_GLOBAL_BIT_FLAG(1358, 0);
		CMND_SET_GLOBAL_BIT_FLAG(440, 1);
	}

	CMND_BTL_RESET_FORCE_WIN();
	CMND_BTL_RESET_FORCE_LOSE();
};
CallMatchBeginMatch <- function ()
{
};
CallMatchKickoffFirst <- function ()
{
	CMND_BTL_SET_EVPARAM(44050050);
	suspend();
	CMND_BTL_SET_BALL_HAVE(0, 0);
	CMND_BTL_SET_CHARA_POS(0, 0, [
		0.0,
		0.89999998,
		3.1400001
	]);
	CMND_BTL_SET_TIMER("timer", 300);
	eventCounter++;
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
};
CallPurposeMarker <- function ()
{
};
CallMatchTimer <- function ( _timer )
{
	// Event a 5:00
	if (eventCounter == 1 && _timer == CMND_GET_HASH("timer"))
	{
		CMND_BTL_SET_EVPARAM(44050052);
		suspend();
		CMND_BTL_ADD_POINT([
			0,
			1
		]);
		CMND_BTL_SET_POINT_HISTORY(1, 0, 5, "para_cp0131");
		CMND_BTL_SET_MATCH_RESTART(0);
		CMND_BTL_SET_TIMER("timer", 300)
		eventCounter++;
		return;
	}

	// Event à 10:00
	if (eventCounter == 2 && _timer == CMND_GET_HASH("timer"))
	{
		CMND_BTL_SET_POS_LOCK(true, "para_cp0010", LOCK_TYPE_FIELDER);
		CMND_BTL_SET_EVPARAM(44050060);
		suspend();
		CMND_BTL_SET_MATCH_RESTART(1);
		CMND_BTL_SET_MATCH_PHASE(1, 0);
		CMND_BTL_SET_FORCE_WIN(false, 0, 0, true);
		CMND_BTL_SET_FORCE_WIN(false, 0, 1, true);
		CMND_BTL_SET_TIMER("timer", 60);
		eventCounter++;
		return;
	}

	// Event à 1:00 MI-Temps 2
	if (eventCounter == 3 && _timer == CMND_GET_HASH("timer"))
	{
		CMND_BTL_SET_EVPARAM(44050090);
		suspend();
		local posXZRotY1 = [
			0.0,
			0.75,
			3.1400001
		];
		CMND_BTL_SET_CHARA_POS(0, "para_cp0010", posXZRotY1);
		local posXZRotY2 = [
			0.0,
			0.2,
			3.1400001
		];
		CMND_BTL_SET_CHARA_POS(0, "para_cp0009", posXZRotY2);
		CMND_BTL_SET_CHARA_POS(1, "para_cp0131", [
			0.0,
			-0.30000001,
			0.0
		]);
		CMND_BTL_SET_BALL_HAVE(1, "para_cp0131");

		if ("CMND_CHARA_RESET_ACT" in getroottable())
		{
			CMND_CHARA_RESET_ACT(1, "para_cp0131");
		}

		CMND_BTL_SET_TIMER("timer", 4*60);
		eventCounter++;
		return;
	}

	// Event à 5:00 MI-Temps 2
	if (eventCounter == 4 && _timer == CMND_GET_HASH("timer"))
	{
		CMND_BTL_SET_EVPARAM(44050120);
		suspend();
		CMND_BTL_ADD_POINT([
			1,
			0
		]);
		CMND_BTL_SET_POINT_HISTORY(0, 1, 10, "para_cp0008");
		CMND_BTL_SET_MATCH_RESTART(1);
		CMND_BTL_LEARNING_TACTICS(0, "wht0002");
		CMND_BTL_LEARNING_SKILL(0, "para_cp0008", "whs0003", 0);
		CMND_BTL_SET_MATCH_PHASE(1, 6*60);
		CMND_BTL_RESET_POS_LOCK();
		eventCounter++;
		return;
	}
};

