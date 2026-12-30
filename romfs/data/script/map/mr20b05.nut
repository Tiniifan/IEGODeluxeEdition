SPrint("MapScript");
InitMap <- function ()
{
	SPrint("InitMap");

	if (CMND_GET_GLOBAL_BIT_FLAG(520) && !CMND_GET_GLOBAL_BIT_FLAG(521))
	{
		ReserveEvent(42210900);
	}


	if (CMND_GET_GLOBAL_BIT_FLAG(918) && !CMND_GET_GLOBAL_BIT_FLAG(919))
	{
		ReserveEvent(42211100);
	}


	if (CMND_GET_GAME_SUB_PHASE() < 130050050 && CMND_GET_GAME_SUB_PHASE() >= 130050040 && CMND_GET_GLOBAL_BIT_FLAG(1230) && !CMND_GET_GLOBAL_BIT_FLAG(1382))
	{
		ReserveEvent(42131800);
	}

};
InitNpc <- function ()
{
	SPrint("InitNpc");
};

