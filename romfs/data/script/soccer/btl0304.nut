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
loseCnt <- 0;
InitBtl <- function ()
{
	CMND_BTL_ADD_MEMBER(0, "para_cp0032", 1, 2);
	CMND_BTL_ADD_MEMBER(0, "para_cp0033", 1, 3);
	CMND_BTL_ADD_MEMBER(0, "para_cp0034", 1, 4);
	CMND_BTL_CHANGR_MEMBER_POS(0, "para_cp0032", 1);
	CMND_BTL_CHANGR_MEMBER_POS(0, "para_cp0033", 5);
	CMND_BTL_CHANGR_MEMBER_POS(0, "para_cp0034", 3);
	CMND_BTL_CHANGR_MEMBER_POS(0, "para_cp0005", 4);
	CMND_BTL_CHANGR_MEMBER_POS(0, "para_cp0008", 2);
};
BtlSetting <- function ()
{
	CMND_BTL_SET_TEAM_NAME(0, 1, "name_te0997");
	CMND_BTL_CHANGE_UNIFORM(0, "para_cp0005", 1, 1);
	CMND_BTL_CHANGE_UNIFORM(0, "para_cp0032", 1, 1);
	CMND_BTL_CHANGE_UNIFORM(0, "para_cp0033", 1, 1);
	CMND_BTL_CHANGE_UNIFORM(0, "para_cp0034", 1, 1);
	CMND_BTL_CHANGE_UNIFORM(0, "para_cp0008", 1, 1);
	CMND_BTL_CHANGE_UNIFORM(1, "para_cp0001", 1, 0);
	CMND_BTL_CHANGE_UNIFORM(1, "para_cp0002", 1, 0);
	CMND_BTL_CHANGE_UNIFORM(1, "para_cp0004", 1, 0);
	CMND_BTL_CHANGE_UNIFORM(1, "para_cp0009", 1, 0);
	CMND_BTL_CHANGE_UNIFORM(1, "para_cp0011", 1, 0);
};
ScBtlResult <- function ()
{
	local isWin = 0;
	isWin = CMND_BTL_GET_RESULT();

	if (isWin)
	{
		CMND_SET_GLOBAL_BIT_FLAG(70, 1);
	}
	else
	{
		CMND_SET_GLOBAL_BIT_FLAG(70, 0);
	}

};
CallMatchBeginMatch <- function ()
{
	CMND_BTL_SET_TIMER("timer", 300);
	CMND_BTL_SET_FORCE_WIN(true, 0, 1, true);
	CMND_BTL_SET_FORCE_WIN(true, 0, 0, true);
	CMND_BTL_SET_FORBIT_GOAL_VIEW(1, true);
	CMND_BTL_SET_FORBIT_GOAL_VIEW(0, true);
};
CallMatchKickoffFirst <- function ()
{
	SPrint("\x0091O\x0094\x00bc\x008aJ\x008en");
};
evRun <- 0;
CallMatchTimer <- function ( timerID )
{

	if (evRun == 0)
	{
		evRun++;
		CMND_BTL_SET_EVPARAM(44010130);
		suspend();
		CMND_BTL_SET_FORCE_WIN(false, 0, 0, true);
	}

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

