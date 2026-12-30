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
InitBtl <- function ()
{
};
BtlSetting <- function ()
{
	CMND_BTL_SET_POS_LOCK(true, "para_cp0370", LOCK_TYPE_FIELDER, 1);
};
ScBtlResult <- function ()
{
	local isWin = 0;
	isWin = CMND_BTL_GET_RESULT();

	if (isWin)
	{
		CMND_SET_GLOBAL_BIT_FLAG(1217, 1);
		CMND_SET_GLOBAL_BIT_FLAG(1952, 1);
		OPEN_CPU_BTL_FLAG(1663);
	}
	else
	{
		CMND_SET_GLOBAL_BIT_FLAG(1217, 0);
		CMND_SET_GLOBAL_BIT_FLAG(1215, 1);
	}

};
CallMatchBeginMatch <- function ()
{
};
CallMatchKickoffFirst <- function ()
{
};
CallMatchEndResultFirst <- function ()
{
	CMND_BTL_SET_EVPARAM(44130050);
	suspend();
	CMND_BTL_RESET_POS_LOCK();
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

