SPrint("MapScript");
InitMap <- function ()
{
	SPrint("InitMap");

	// The pirates react after their challenge (btl0322)
	if (CMND_GET_TEMP_BIT_FLAG(56))
	{
		ReserveEvent(62000041);
	}

};
InitNpc <- function ()
{
	SPrint("InitNpc");
};
