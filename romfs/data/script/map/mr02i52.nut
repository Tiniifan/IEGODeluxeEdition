SPrint("MapScript");
InitMap <- function ()
{
	SPrint("InitMap");

	if (CMND_GET_GLOBAL_BIT_FLAG(326) && !CMND_GET_GLOBAL_BIT_FLAG(325))
	{
		ReserveEvent(42042400);
	}


	if (CMND_GET_GLOBAL_BIT_FLAG(432) && CMND_GET_GLOBAL_BIT_FLAG(434) && !CMND_GET_GLOBAL_BIT_FLAG(438))
	{
		ReserveEvent(42052700);
	}


	if (CMND_GET_GLOBAL_BIT_FLAG(438) && !CMND_GET_GLOBAL_BIT_FLAG(437))
	{
		ReserveEvent(42052700);
	}


	if (CMND_GET_GLOBAL_BIT_FLAG(501) && !CMND_GET_GLOBAL_BIT_FLAG(502))
	{
		ReserveEvent(42060200);
	}


	if (CMND_GET_GLOBAL_BIT_FLAG(941) && !CMND_GET_GLOBAL_BIT_FLAG(935))
	{
		ReserveEvent(42102700);
	}


	if (CMND_GET_GLOBAL_BIT_FLAG(1045) && !CMND_GET_GLOBAL_BIT_FLAG(1044))
	{
		ReserveEvent(42113200);
	}

	if (CMND_GET_GLOBAL_BIT_FLAG(1045) && !CMND_GET_GLOBAL_BIT_FLAG(1044))
	{
		ReserveEvent(42113200);
	}

	if (CMND_GET_GAME_SUB_PHASE() >= 130010010 && !CMND_GET_GLOBAL_BIT_FLAG(1753))
    {
		if (CMND_GET_PT_TOP_CHARA_CRC() == CMND_GET_HASH("para_cp0010")) {

			local levelVictor = CMND_GET_LV(CMND_GET_PARTY_HANDLE("para_cp0010")); 
			if (levelVictor == 99) {
				ReserveEvent(62000014);
			}

		}
    }

};
InitNpc <- function ()
{
	SPrint("InitNpc");
};

