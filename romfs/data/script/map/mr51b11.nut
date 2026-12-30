SPrint("MapScript");
InitMap <- function ()
{
	SPrint("InitMap");

	// Aphrodite reacts after each of his challenges (3 rounds of btl0323)
	for (local i = 59; i <= 65; i++)
	{
		if (CMND_GET_TEMP_BIT_FLAG(i))
		{
			ReserveEvent(62000043);
			break;
		}
	}

};
InitNpc <- function ()
{
	SPrint("InitNpc");
};
