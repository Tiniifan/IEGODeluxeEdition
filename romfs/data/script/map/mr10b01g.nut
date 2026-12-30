SPrint("MapScript");
InitMap <- function ()
{
	SPrint("InitMap");

	if (GachaSummon.Status == true) 
	{
		ReserveEvent(99999982);
		GachaSummon.Status = false;
	}
};
InitNpc <- function ()
{
	SPrint("InitNpc");
};

