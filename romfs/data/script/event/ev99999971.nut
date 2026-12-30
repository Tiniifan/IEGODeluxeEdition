Event <- function ()
{
	if (CMND_GET_GAME_SUB_PHASE() >= 130010010)
	{
		// The story is cleared
		CreateSpeech("ev10");
		local ret = CMND_MESWIN_GET_SEL();

		if (ret == 0)
		{
			ReserveMapJump("mr51i21", [
				-55, // X
				0, // Z
				-30, // Y
				-90 // Rot
			]);
		}
	} else
	{
		// The story isn't cleared
		CreateSpeech("ev20");
	}
}