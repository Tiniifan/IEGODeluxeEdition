Event <- function ()
{
	// if (!CMND_GET_GLOBAL_BIT_FLAG(1746) && !CMND_GET_GLOBAL_BIT_FLAG(1228)) 
	if (CMND_GET_GLOBAL_BIT_FLAG(1746) && CMND_GET_GLOBAL_BIT_FLAG(1228)) 
	{
		// Create npc mark for bustup image
		local markEvansRPG = CreateEvLowMdlForCharaNo_NPCOnly("markEvansRPG", 1);
			
		// Wait
		WaitLoading(markEvansRPG);

		CreateSpeech("ev20");

		local ret = CMND_MESWIN_GET_SEL();

		if (ret == 0)
		{
			CreateSpeech("ev30");

			ReserveMapJump("me01i04s", [
				6, // X
				0, // Z
				-25, // Y
				0 // Rot
			]);
		}

		// Delete resource used
		CMND_DELETE_CHARA(markEvansRPG);		
	} else 
	{
		// The user didn't beat Demon's Horn and zero 
		CreateSpeech("ev10");
	}
}