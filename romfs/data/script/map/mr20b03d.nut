SPrint("MapScript");
InitMap <- function ()
{
	SPrint("InitMap");

	if (CMND_GET_GLOBAL_BIT_FLAG(1330) && !CMND_GET_GLOBAL_BIT_FLAG(249))
	{
		ReserveEvent(42034000);
	}


	if (CMND_GET_GLOBAL_BIT_FLAG(1331) && !CMND_GET_GLOBAL_BIT_FLAG(325))
	{
		ReserveEvent(42042400);
	}


	if (CMND_GET_GLOBAL_BIT_FLAG(723) && !CMND_GET_GLOBAL_BIT_FLAG(1334))
	{
		ReserveEvent(42211000);
	}

};
InitNpc <- function ()
{
	SPrint("InitNpc");
};

