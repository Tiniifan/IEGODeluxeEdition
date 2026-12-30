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
BtlSetting <- function ()
{
	GiveChronoStonesGalaxyUniform(0);
	if (CMND_GET_GLOBAL_BIT_FLAG(1750)) {
		SwapUniform(0);
	}
	GiveSpecialUniformToPlayer(0);
	GiveSpecialUniformToPlayer(1);

	local cpu_team_id = 0;

	if (CMND_BTL_IS_CPU(1))
	{
		cpu_team_id = 1;
	}

	CMND_BTL_FORGET_SKILL(cpu_team_id, "para_cp0010", "whs0035", false);
};

