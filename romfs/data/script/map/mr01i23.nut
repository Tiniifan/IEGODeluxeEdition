SPrint("MapScript");
InitMap <- function ()
{
	SPrint("InitMap");

	if (CMND_GET_GAME_SUB_PHASE() >= 10020040 && CMND_GET_GAME_SUB_PHASE() <= 10020050)
	{
		CMND_SET_MAP_BGM("M_07");
	}
	else
	{

		if (CMND_GET_GAME_SUB_PHASE() >= 10030010 && CMND_GET_GAME_SUB_PHASE() <= 10030020)
		{
			CMND_SET_MAP_BGM("M_13");
		}
		else
		{

			if (CMND_GET_GAME_SUB_PHASE() >= 10030030 && CMND_GET_GAME_SUB_PHASE() <= 10030040)
			{
				CMND_SET_MAP_BGM("M_36");
			}
		}
	}


	if (CMND_GET_GLOBAL_BIT_FLAG(215) && !CMND_GET_GLOBAL_BIT_FLAG(216))
	{
		ReserveEvent(42031500);
	}
	else
	{

		if (CMND_GET_GLOBAL_BIT_FLAG(228) && !CMND_GET_GLOBAL_BIT_FLAG(229))
		{
			ReserveEvent(42032500);
		}
		else
		{

			if (CMND_GET_GLOBAL_BIT_FLAG(229) && !CMND_GET_GLOBAL_BIT_FLAG(1381) && CMND_GET_GAME_SUB_PHASE() == 30030060)
			{
				ReserveEvent(42032500);
			}
			else
			{

				if (CMND_GET_GLOBAL_BIT_FLAG(233) && !CMND_GET_GLOBAL_BIT_FLAG(231))
				{
					ReserveEvent(42032600);
				}
				else
				{

					if (CMND_GET_GLOBAL_BIT_FLAG(311) && !CMND_GET_GLOBAL_BIT_FLAG(312))
					{
						ReserveEvent(42041100);
					}
					else
					{

						if (CMND_GET_GLOBAL_BIT_FLAG(801) && !CMND_GET_GLOBAL_BIT_FLAG(802))
						{
							ReserveEvent(42090200);
						}
						else
						{

							if (CMND_GET_GLOBAL_BIT_FLAG(1014) && !CMND_GET_GLOBAL_BIT_FLAG(1016))
							{
								ReserveEvent(42111000);
							}
						}
					}
				}
			}
		}
	}

	if (CMND_GET_TEMP_BIT_FLAG(15) && CMND_GET_GAME_SUB_PHASE() >= 130010010 && !CMND_GET_GLOBAL_BIT_FLAG(1753))
	{
		ReserveEvent(62000015);
	}

};
InitNpc <- function ()
{
	SPrint("InitNpc");
};

