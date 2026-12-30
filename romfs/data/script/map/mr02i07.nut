SPrint("MapScript");
InitMap <- function ()
{
	SPrint("InitMap");

	if (CMND_GET_GLOBAL_BIT_FLAG(520) && !CMND_GET_GLOBAL_BIT_FLAG(521))
	{
		ReserveEvent(42061600);
	}


	if (CMND_GET_GLOBAL_BIT_FLAG(645) && !CMND_GET_GLOBAL_BIT_FLAG(646))
	{
		ReserveEvent(42073700);
	}


	if (CMND_GET_GLOBAL_BIT_FLAG(1332) && !CMND_GET_GLOBAL_BIT_FLAG(325))
	{
		ReserveEvent(42042400);
	}


	if (CMND_GET_GLOBAL_BIT_FLAG(723) && CMND_GET_GLOBAL_BIT_FLAG(1335) && !CMND_GET_GLOBAL_BIT_FLAG(1334))
	{
		ReserveEvent(42211000);
	}


	if (CMND_GET_GLOBAL_BIT_FLAG(940) && !CMND_GET_GLOBAL_BIT_FLAG(1001))
	{
		CMND_MAP_BGM_OFF();
		ReserveEvent(42110100);
	}


	if (CMND_GET_GLOBAL_BIT_FLAG(1126) && !CMND_GET_GLOBAL_BIT_FLAG(1127))
	{
		ReserveEvent(42121900);
	}

};
InitNpc <- function ()
{
	SPrint("InitNpc");
};

