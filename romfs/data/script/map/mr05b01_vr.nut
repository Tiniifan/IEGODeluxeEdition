SPrint("MapScript");
InitMap <- function ()
{
	SPrint("InitMap");

	if (CMND_GET_GLOBAL_BIT_FLAG(2004) || BattleFrontier.BattleVictorySkipIntro == false)
	{
		//ReserveEvent(71000050);
	}
};
InitNpc <- function ()
{
	SPrint("InitNpc");
};