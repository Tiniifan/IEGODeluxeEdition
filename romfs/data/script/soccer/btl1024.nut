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
	GiveChronoStonesGalaxyUniform(0);
	if (CMND_GET_GLOBAL_BIT_FLAG(1750)) {
		SwapUniform(0);
	}
	GiveSpecialUniformToPlayer(0);

	for( local i = 0; i < 11; i++ )
	{
		CMND_BTL_SET_FORCE_TOUGH_ONLY_TP(true, i, 1, true);
	}
};
ScBtlResult <- function ()
{
	local isWin = 0;
	isWin = CMND_BTL_GET_RESULT();

	if (isWin)
	{
		OPEN_CPU_BTL_FLAG(1674);
	}
	else
	{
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

