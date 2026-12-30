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
};
ScBtlResult <- function ()
{
	local isWin = 0;
	isWin = CMND_BTL_GET_RESULT();

	if (isWin)
	{
		CMND_SET_GLOBAL_BIT_FLAG(412, 1);
	}
	else
	{
		CMND_SET_GLOBAL_BIT_FLAG(412, 0);
		CMND_SET_GLOBAL_BIT_FLAG(411, 1);
	}

};
CallMatchBeginMatch <- function ()
{
};
CallMatchKickoffFirst <- function ()
{
};
CallMatchTimer <- function ( timerID )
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

