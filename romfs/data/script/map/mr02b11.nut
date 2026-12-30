SPrint("MapScript");
InitMap <- function ()
{
	SPrint("InitMap");
	CMND_SET_GLOBAL_BIT_FLAG(1448);

	if (CMND_GET_GLOBAL_BIT_FLAG(423) && !CMND_GET_GLOBAL_BIT_FLAG(422))
	{
		ReserveEvent(42051600);
	}
	else
	{

		if (CMND_GET_GLOBAL_BIT_FLAG(517) && !CMND_GET_GLOBAL_BIT_FLAG(515))
		{

			if (CMND_GET_GLOBAL_BIT_FLAG(518))
			{
				CMND_MAP_BGM_OFF();
			}

			ReserveEvent(42061300, true);
		}
		else
		{

			if (GetGameVersion() == GAME_VER_SH && CMND_GET_GLOBAL_BIT_FLAG(520) && !CMND_GET_GLOBAL_BIT_FLAG(521))
			{
				ReserveEvent(42200800);
			}
			else
			{

				if (CMND_GET_GLOBAL_BIT_FLAG(1122) && !CMND_GET_GLOBAL_BIT_FLAG(1118))
				{
					ReserveEvent(42121600);
				}
			}
		}
	}

	if (CMND_GET_GLOBAL_BIT_FLAG(1759)) {

		if (CMND_GET_TEMP_BIT_FLAG(12) || CMND_GET_TEMP_BIT_FLAG(14) || CMND_GET_TEMP_BIT_FLAG(15) || CMND_GET_TEMP_BIT_FLAG(30)) {

			ReserveEvent(62000027);

		}

	}

};
InitNpc <- function ()
{
	SPrint("InitNpc");
};

