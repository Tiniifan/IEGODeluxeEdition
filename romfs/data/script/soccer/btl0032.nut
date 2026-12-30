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
	CMND_BTL_SET_POS_LOCK(true, "para_cp0121", LOCK_TYPE_KEEPER);
};
ScBtlResult <- function ()
{
	local isWin = 0;
	isWin = CMND_BTL_GET_RESULT();

	if (isWin)
	{
		CMND_SET_GLOBAL_BIT_FLAG(625, 1);
	}
	else
	{
		CMND_SET_GLOBAL_BIT_FLAG(625, 0);
		CMND_SET_GLOBAL_BIT_FLAG(623, 1);
	}

};
CallMatchBeginMatch <- function ()
{
};
CallMatchKickoffFirst <- function ()
{
	RunEv44070030();
};
CallMatchEndHalf <- function ( teamWin, id0, id1 )
{
};
CallMatchKickoffSecond <- function ()
{
	RunEv44070040();
};
CallMatchEndMatch <- function ( teamWin, id0, id1 )
{
};
CallPurposeMarker <- function ()
{
};
RunEv44070030 <- function ()
{
	CMND_BTL_SET_EVPARAM(44070030);
	suspend();
};
RunEv44070040 <- function ()
{
	CMND_BTL_SET_EVPARAM(44070040);
	suspend();
	CMND_BTL_SET_BALL_HAVE(1, 9);
	CMND_BTL_SET_FORCE_WIN(false, 0, 1, true);
	CMND_BTL_SET_FORCE_WIN(false, 0, 0, true);
	CMND_BTL_SET_MATCH_PHASE(1, 300);
	CMND_BTL_SET_MATCH_EFFECT(0, 0);
	CMND_BTL_RESET_POS_LOCK();
};

