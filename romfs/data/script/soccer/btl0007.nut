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
timeEv44060050 <- 600;
timeEv44060052 <- 300;
timeEv44060060 <- 600;
timeEv44060052_limit <- 0;
InitBtl <- function ()
{
};
BtlSetting <- function ()
{
	CMND_BTL_SET_PURPOSETEXT(false, 0, 0);
	CMND_BTL_SET_POS_LOCK(true, "para_cp0149", LOCK_TYPE_FIELDER);
	CMND_BTL_SET_POS_LOCK(true, "para_cp0142", LOCK_TYPE_FIELDER);
	CMND_BTL_SET_POS_LOCK(true, "para_cp0150", LOCK_TYPE_FIELDER);
	CMND_BTL_CHANGE_UNIFORM(0, "para_cp0008", 24, 0);
};
ScBtlResult <- function ()
{
	CMND_BTL_SET_DISABLE_AVATER("para_cp0142", false);
	CMND_BTL_SET_DISABLE_AVATER("para_cp0149", false);
	CMND_BTL_SET_DISABLE_AVATER("para_cp0150", false);
	local isWin = 0;
	isWin = CMND_BTL_GET_RESULT();

	if (isWin)
	{
		CMND_SET_GLOBAL_BIT_FLAG(1360, 1);
		CMND_SET_GLOBAL_BIT_FLAG(1748, 1);
		OPEN_CPU_BTL_FLAG(1655);
	}
	else
	{
		CMND_SET_GLOBAL_BIT_FLAG(1360, 0);
		CMND_SET_GLOBAL_BIT_FLAG(535, 1);
	}

};
CallMatchBeginMatch <- function ()
{
	CMND_BTL_SET_MATCH_EFFECT(0, 0);
};
CallMatchKickoffFirst <- function ()
{
	CMND_BTL_SET_DISABLE_AVATER("para_cp0142", true);
	CMND_BTL_SET_DISABLE_AVATER("para_cp0149", true);
	CMND_BTL_SET_DISABLE_AVATER("para_cp0150", true);
	CMND_BTL_SET_TIMER("timer", 300);
};
CallMatchKeeper <- function ( idSh, idKp )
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
};
CallMatchEndMatch <- function ( teamWin, id0, id1 )
{
};
CallMatchTimer <- function (_timer)
{
	// Event a 05:00
	if (eventCounter == 0 && _timer == CMND_GET_HASH("timer"))
	{
		CMND_BTL_SET_EVPARAM(44060050);
		suspend();
		CMND_BTL_SET_MATCH_RESTART(0);
		CMND_BTL_ADD_POINT([
			0,
			1
		]);
		CMND_BTL_SET_POINT_HISTORY(1, 0, 5, "para_cp0150");
		CMND_BTL_SET_DISABLE_AVATER("para_cp0150", false);
		CMND_BTL_SET_AVATER("para_cp0150", "ck0013", 1);
		CMND_BTL_SET_TIMER("timer", 600);
		eventCounter++;
		return;
	}

	// Event a 15:00
	if (eventCounter == 1 && _timer == CMND_GET_HASH("timer"))
	{
		CMND_BTL_SET_POS_LOCK(true, "para_cp0008", LOCK_TYPE_KEEPER);
		CMND_BTL_SET_POS_LOCK(false, "para_cp0001", LOCK_TYPE_KEEPER);
		CMND_BTL_SET_EVPARAM(44060052);
		suspend();
		CMND_BTL_SET_MATCH_RESTART(1, 1, [
			-1.0,
			0.0,
			-0.1
		]);
		CMND_BTL_SET_DISABLE_AVATER("para_cp0142", false);
		CMND_BTL_SET_DISABLE_AVATER("para_cp0149", false);
		CMND_BTL_SET_TIMER("timer", 300);
		eventCounter++;
		return;
	}

	// Event a 20:00
	if (eventCounter == 2 && _timer == CMND_GET_HASH("timer"))
	{
		CMND_BTL_RESET_POS_LOCK();
		CMND_BTL_SET_EVPARAM(44060060);
		suspend();
		CMND_BTL_SET_AVATER("para_cp0149", "ck0009", 1);
		CMND_BTL_SET_MATCH_RESTART(0, 3, [
			0.2,
			0.0,
			0.85000002
		]);
		CMND_BTL_SET_FORCE_WIN(false, 0, 1, true);
		CMND_BTL_SET_FORCE_WIN(false, 0, 0, true);
		CMND_BTL_SET_AVATER("para_cp0008", "ck0001", 0);
		CMND_BTL_SET_TIMER("timer", 1);
		eventCounter++;
		return;
	}
};
CallMatchGetBall <- function ( _chr_id, _team_id )
{
};
CallMatchEndCommandBattle <- function ( teamWin, tm0pl0, tm0pl1, tm0pl2, tm1pl0, tm1pl1, tm1pl2 )
{
};
CallMatchGetBall <- function ( _chr_id, _team_id )
{
};


