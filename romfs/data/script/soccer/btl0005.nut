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
ev40070 <- 0;
eventCounter <- 0;
InitBtl <- function ()
{
};
BtlSetting <- function ()
{
	CMND_BTL_SET_POS_LOCK(true, "para_cp0111", LOCK_TYPE_FIELDER);
	CMND_BTL_SET_POS_LOCK(true, "para_cp0110", LOCK_TYPE_FIELDER);
};
ScBtlResult <- function ()
{
	CMND_BTL_SET_DISABLE_AVATER("para_cp0101", false);
	CMND_BTL_SET_DISABLE_AVATER("para_cp0110", false);
	local isWin = 0;
	isWin = CMND_BTL_GET_RESULT();

	if (isWin)
	{
		CMND_SET_GLOBAL_BIT_FLAG(1356, 1);
		CMND_SET_GLOBAL_BIT_FLAG(1748, 1);
		OPEN_CPU_BTL_FLAG(1653);
	}
	else
	{
		CMND_SET_GLOBAL_BIT_FLAG(1356, 0);
		CMND_SET_GLOBAL_BIT_FLAG(355, 1);
	}

	CMND_BTL_RESET_FORCE_WIN();
	CMND_BTL_RESET_FORCE_LOSE();
};
CallMatchBeginMatch <- function ()
{
	CMND_BTL_SET_MATCH_EFFECT(0, 0);
};
CallMatchKickoffFirst <- function ()
{
	CMND_BTL_SET_DISABLE_AVATER("para_cp0101", true);
	CMND_BTL_SET_DISABLE_AVATER("para_cp0110", true);
	CMND_BTL_SET_EVPARAM(44040010);
	suspend();
	CMND_BTL_ADD_POINT([
		0,
		1
	]);
	CMND_BTL_SET_POINT_HISTORY(1, 0, 1, "para_cp0010", true);
	CMND_BTL_SET_MATCH_RESTART(0);
	CMND_BTL_SET_MATCH_PHASE(0, 60);
	CMND_BTL_SET_TIMER("timer", 4*60);
};
CallMatchEndResultFirst <- function ()
{
	RunEv44040080();
	eventCounter++;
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
CallMatchGoalEnd <- function ( teamInGoal, idSh, idKp )
{

	if (teamInGoal == 1)
	{

		if (eventCounter == 3)
		{
			RunEv44040070();
			eventCounter++;
		}
	}

};
CallMatchTimer <- function ( _timer)
{
	// Event a 05:00
	if (eventCounter == 0 && _timer == CMND_GET_HASH("timer"))
	{
		CMND_BTL_SET_EVPARAM(44040012);
		suspend();
		CMND_BTL_SET_BALL_HAVE(1, "para_cp0111");
		local posXZRotY = [
			0.0,
			0.30000001,
			0.0
		];
		CMND_BTL_SET_TIMER("timer", 300);
		eventCounter++;
		return;
	}

	// Event a 10:00
	if (eventCounter == 1 && _timer == CMND_GET_HASH("timer"))
	{
		CMND_BTL_SET_EVPARAM(44040014);
		suspend();
		CMND_BTL_SET_BALL_HAVE(1, "para_cp0111");
		local posXZRotY = [
			0.0,
			0.0,
			0.0
		];
		CMND_BTL_SET_CHARA_POS(1, "para_cp0111", posXZRotY);
		local posXZRotY = [
			0.5,
			0.15000001,
			0.0
		];
		CMND_BTL_SET_CHARA_POS(1, "para_cp0111", posXZRotY);
		CMND_BTL_SET_MATCH_PHASE(0, 600);
		CMND_BTL_SET_TIMER("timer", 0);
		eventCounter++;
		return;
	}
	if (eventCounter == 2 && _timer == CMND_GET_HASH("timer"))
	{
		CMND_BTL_SET_EVPARAM(44040016);
		suspend();
		CMND_BTL_SET_BALL_HAVE(0, "para_cp0010");
		local posXZRotY = [
			0.0,
			-0.64999998,
			0.0
		];
		CMND_BTL_SET_CHARA_POS(0, "para_cp0010", posXZRotY);
		CMND_BTL_SET_PURPOSE(0);
		CMND_BTL_SET_PURPOSETEXT(true, "purpose_080");
		CMND_BTL_SET_MATCH_PHASE(0, 900);
		CMND_BTL_SET_FORCE_WIN(false, 0, 1, true);
		CMND_BTL_SET_FORCE_WIN(false, 0, 0, true);
		CMND_BTL_SET_FORCE_LOSE(true, 0, 1, true);
		CMND_BTL_SET_MATCH_EFFECT(1, 0);
		CMND_BTL_SET_DISABLE_AVATER("para_cp0101", false);
		CMND_BTL_SET_DISABLE_AVATER("para_cp0110", false);
		eventCounter++;
		return;
	}
};

RunEv44040070 <- function ()
{
	CMND_BTL_SET_EVPARAM(44040070);
	suspend();
	CMND_BTL_SET_FORCE_LOSE(false, 0, 1, true);
	CMND_BTL_SET_PURPOSE(0);
	CMND_BTL_SET_PURPOSETEXT(false);
	CMND_BTL_SET_MATCH_EFFECT(0, 0);
};
RunEv44040080 <- function ()
{
	CMND_BTL_SET_EVPARAM(44040080);
	suspend();
	CMND_BTL_RESET_POS_LOCK();
};

