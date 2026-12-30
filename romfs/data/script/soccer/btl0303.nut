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
	CMND_BTL_SET_TEAM_NAME(0, 1, "name_te0999");
	CMND_BTL_CHANGE_UNIFORM(0, 0, 902, 0, 0);
	CMND_BTL_CHANGE_UNIFORM(0, 1, 902, 0);
	CMND_BTL_CHANGE_UNIFORM(0, 2, 902, 0);
	CMND_BTL_CHANGE_UNIFORM(0, 3, 902, 0);
	CMND_BTL_CHANGE_UNIFORM(0, 4, 902, 0);
};
ScBtlResult <- function ()
{
	local isWin = 0;
	isWin = CMND_BTL_GET_RESULT();

	if (isWin)
	{
		CMND_SET_GLOBAL_BIT_FLAG(67, 1);
	}
	else
	{
	}

};
CallMatchBeginMatch <- function ()
{
	CMND_BTL_SET_EVPARAM(44040100);
	suspend();
};

