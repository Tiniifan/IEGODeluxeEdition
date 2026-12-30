Event <- function ()
{
	// The story is cleared
	CreateSpeech("ev10");
	local ret = CMND_MESWIN_GET_SEL();

	if (ret == 0)
	{
		ReserveMapJump("mr02i20", [
			21, // X
			0, // Z
			-10, // Y
			180 // Rot
		]);
	}
}