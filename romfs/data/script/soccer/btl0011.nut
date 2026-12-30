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
	CMND_BTL_SET_POS_LOCK(true, "para_cp0230", LOCK_TYPE_FIELDER);
	CMND_BTL_SET_POS_LOCK(true, "para_cp0229", LOCK_TYPE_FIELDER);
	CMND_BTL_SET_POS_LOCK(true, "para_cp0233", LOCK_TYPE_BENCH);
	PITCHDOWN_GENERATE_ENABLE = 0;
};
ScBtlResult <- function ()
{
	local isWin = 0;
	isWin = CMND_BTL_GET_RESULT();

	if (isWin)
	{
		CMND_SET_GLOBAL_BIT_FLAG(1368, 1);
		CMND_SET_GLOBAL_BIT_FLAG(1748, 1);
		OPEN_CPU_BTL_FLAG(1658);
	}
	else
	{
		CMND_SET_GLOBAL_BIT_FLAG(1368, 0);
		CMND_SET_GLOBAL_BIT_FLAG(837, 1);
	}

	PITCHDOWN_GENERATE_ENABLE = 1;
};
CallMatchBeginMatch <- function ()
{
	CMND_BTL_SET_MATCH_EFFECT(0, 0);
};
CallMatchKickoffFirst <- function ()
{
	CMND_BTL_SET_DISABLE_AVATER("para_cp0230", true);
	CMND_BTL_SET_EVPARAM(44090010);
	suspend();
	CMND_BTL_SET_MATCH_RESTART(0, 1, [
		1.0,
		0.0,
		0.40000001
	]);
	CMND_BTL_SET_MATCH_PHASE(0, 60);
	CMND_BTL_SET_TIMER("timer", 4*60);
	PITCHDOWN_GENERATE_ENABLE = 1;
};
CallMatchEndResultFirst <- function ()
{
	CMND_BTL_SET_POS_LOCK(false, "para_cp0233", LOCK_TYPE_BENCH);
	CMND_BTL_SET_POS_LOCK(true, "para_cp0233", LOCK_TYPE_FIELDER);
	CMND_BTL_CHANGR_MEMBER_POS(1, "para_cp0233", 11);
	CMND_BTL_SET_EVPARAM(44090040);
	suspend();
};
CallMatchEndHalf <- function ( teamWin, id0, id1 )
{
};
CallMatchKickoffSecond <- function ()
{
	if (eventCounter == 2)
	{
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
	// Event at 05:00
	if (eventCounter == 0 && _timer == CMND_GET_HASH("timer"))
	{
		CMND_BTL_SET_EVPARAM(44090020);
		suspend();
		CMND_BTL_SET_MATCH_RESTART(1, 4, [
			0.80000001,
			0.0,
			0.60000002
		]);
		CMND_BTL_SET_TIMER("timer", 600);
		eventCounter++;
		return;
	}
	// Event at 15:00
	if (eventCounter == 1 && _timer == CMND_GET_HASH("timer"))
	{
		CMND_BTL_SET_EVPARAM(44090030);
		suspend();
		CMND_BTL_SET_MATCH_RESTART(0);
		local time = CMND_BTL_GET_MATCH_TIME();
		local point = [
			0,
			1
		];
		CMND_BTL_ADD_POINT(point);
		CMND_BTL_SET_POINT_HISTORY(1, 0, time / 60, "para_cp0230");
		CMND_BTL_SET_DISABLE_AVATER("para_cp0230", false);
		CMND_BTL_SET_AVATER("para_cp0230", "ck0019", 1);
		CMND_BTL_LEARNING_TACTICS(0, "wht0004");
		CMND_BTL_SET_TIMER("timer", 0);
		eventCounter++;
		return;
	}

	// Event at 05:00 2nd Mi Temps
	if (eventCounter == 3 && _timer == CMND_GET_HASH("timer"))
	{
		CMND_BTL_SET_EVPARAM(44090050);
		suspend();
		CMND_BTL_SET_BALL_HAVE(1, "para_cp0233");
		CMND_BTL_SET_CHARA_POS(1, "para_cp0233", [
			0.0,
			-0.69999999,
			0
		]);

		if (CMND_BTL_GET_AVATER_NUM(0) >= 3)
		{
			CMND_BTL_RESET_AVATER(0);
		}

		CMND_BTL_SET_AVATER("para_cp0016", "ck0005", 0);
		CMND_BTL_RESET_POS_LOCK();
		eventCounter++;
		return;
	}
};

