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
	CMND_BTL_SET_POS_LOCK(true, "para_cp0321", LOCK_TYPE_KEEPER, 1);
};
ScBtlResult <- function ()
{
	local isWin = 0;
	isWin = CMND_BTL_GET_RESULT();

	if (isWin)
	{
		CMND_SET_GLOBAL_BIT_FLAG(1374, 1);
		CMND_SET_GLOBAL_BIT_FLAG(1748, 1);
		CMND_SET_GLOBAL_BIT_FLAG(1920);
		OPEN_CPU_BTL_FLAG(1662);
	}
	else
	{
		CMND_SET_GLOBAL_BIT_FLAG(1374, 0);
	}

};
CallMatchBeginMatch <- function ()
{
	CMND_BTL_SET_MATCH_PHASE(1, 300);
	CMND_BTL_LOAD_HISTORY();
	CMND_BTL_SET_EVPARAM(44120026);
	suspend();
	local my_point = CMND_BTL_GET_POINT(0);
	local enemy_point = CMND_BTL_GET_POINT(1);
	CMND_BTL_SET_POINT([
		my_point,
		my_point + 1
	]);
	local delta = my_point - enemy_point + 1;
	local loop = 0;

	while (delta > 0)
	{

		if (delta > 5)
		{
			delta -= 5;
			loop += 1;
		}
		else
		{
			break;
		}
	}

	local charaid_tbl = [
		"para_cp0327",
		"para_cp0328",
		"para_cp0330",
		"para_cp0331",
		"para_cp0327"
	];

	for( local idx = 0; idx < 5; idx++ )
	{

		if (delta > idx)
		{
			local r = CMND_BTL_GET_RAND(0, 5);
			CMND_BTL_SET_POINT_HISTORY(1, 1, idx, charaid_tbl[r]);
		}


		for( local loop_idx = 0; loop_idx < loop; loop_idx++ )
		{
			local r = CMND_BTL_GET_RAND(0, 5);
			CMND_BTL_SET_POINT_HISTORY(1, 1, idx, charaid_tbl[r]);
		}
	}

};
CallMatchKickoffFirst <- function ()
{
};
CallMatchEndResultFirst <- function ()
{
};
CallMatchEndHalf <- function ( teamWin, id0, id1 )
{
};
CallMatchKickoffSecond <- function ()
{
	CMND_BTL_SET_EVPARAM(44120030);
	CMND_BTL_SET_BALL_HAVE(1, "para_cp0321");
	CMND_BTL_SET_AVATER("para_cp0321", "ck0023", 1);
	CMND_BTL_SET_DISABLE_AVATER("para_cp0321", false);
	CMND_BTL_SET_TIMER("timer", 5*60);
	eventCounter++;
};
CallPurposeMarker <- function ()
{
};
CallMatchTimer <- function ( _timer )
{

	if (eventCounter == 1 && _timer == CMND_GET_HASH("timer"))
	{
		CMND_BTL_SET_EVPARAM(44120040);
		local point = [
			1,
			0
		];
		CMND_BTL_ADD_POINT(point);
		CMND_BTL_SET_POINT_HISTORY(0, 1, 10, "para_cp0008");
		CMND_BTL_SET_MATCH_RESTART(1);
		CMND_BTL_SET_MATCH_PHASE(1, 600);

		if (!CMND_GET_GLOBAL_BIT_FLAG(2000))
		{
			CMND_BTL_LEARNING_SKILL(0, "para_cp0010", "whs0035", 0);
		}

		CMND_BTL_RESET_POS_LOCK();
		CMND_BTL_SET_POS_LOCK(true, "para_cp0009", LOCK_TYPE_BENCH);
		CMND_BTL_SET_FORCE_TOUGH(false, "para_cp0321");
		CMND_BTL_SET_TIMER("timer", 10*60);
		eventCounter++;
		return;
	}

	if (eventCounter == 2 && _timer == CMND_GET_HASH("timer"))
	{
		CMND_BTL_SET_EVPARAM(44120042);
		suspend();
		eventCounter++;
		return;
	}
};
CallMatchEndMatch <- function ( teamWin, id0, id1 )
{
};
