SPrint("Event \x0083Q\x0081[\x0083\x0080\x0083R\x0083C\x0083\x0093\x0095\x00cf\x008a\x00b7NPC -- ev44030000");
Event <- function ()
{
	local hNPC;
	hNPC = CMND_GET_CHARA_HANDLE(GET_HANDLE_TYPE_NPC, "npc1001");
	WaitLoading(hNPC);

	local autoLevel = CMND_GET_GLOBAL_BIT_FLAG(1749);

	CMND_MESWIN_LOCK();

	if (autoLevel) 
	{
		CreateSpeech("tlk_disabled");
	} else 
	{
		CreateSpeech("tlk_enabled");
	}

	local ret = CMND_MESWIN_GET_SEL();

	if (ret == 0)
	{
		if (autoLevel) 
		{
			CreateSpeech("tlk_disabled_confirm");
		} else 
		{
			CreateSpeech("tlk_enabled_confirm");
		}

		CMND_SET_GLOBAL_BIT_FLAG(1749, !autoLevel);
	} else 
	{
		CreateSpeech("tlk_cancel");
	}

	CMND_MESWIN_UNLOCK();
};

