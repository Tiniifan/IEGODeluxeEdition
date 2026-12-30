SPrint("MapScript");
InitMap <- function ()
{
	SPrint("InitMap");

	// If the user is in chapter 6 of the story
	if (!CMND_GET_GLOBAL_BIT_FLAG(512)) 
	{
		// Disable world map
		CMND_SET_GLOBAL_BIT_FLAG(1419, true);
	}

	// If the player has defeated Demon's Horn and Zero
	if (CMND_GET_GLOBAL_BIT_FLAG(1746) && CMND_GET_GLOBAL_BIT_FLAG(1228)) 
	{
		// Enable world map
		CMND_SET_GLOBAL_BIT_FLAG(1419, false);
	}	

	if (CMND_GET_GLOBAL_BIT_FLAG(538) && !CMND_GET_GLOBAL_BIT_FLAG(511))
	{
		ReserveEvent(42060900);
	}
	else
	{

		if (GetGameVersion() == GAME_VER_SH && CMND_GET_GLOBAL_BIT_FLAG(613) && !CMND_GET_GLOBAL_BIT_FLAG(618))
		{
			ReserveEvent(42071400);
		}
		else
		{

			if (GetGameVersion() == GAME_VER_SH && CMND_GET_GLOBAL_BIT_FLAG(702) && !CMND_GET_GLOBAL_BIT_FLAG(701))
			{
				ReserveEvent(42080100);
			}
			else
			{

				if (CMND_GET_GLOBAL_BIT_FLAG(613) && !CMND_GET_GLOBAL_BIT_FLAG(617))
				{
					ReserveEvent(42071400);
				}
				else
				{

					if (CMND_GET_GLOBAL_BIT_FLAG(702) && !CMND_GET_GLOBAL_BIT_FLAG(701))
					{
						ReserveEvent(42080100);
					}
				}
			}
		}
	}

};
InitNpc <- function ()
{
	SPrint("InitNpc");
};

