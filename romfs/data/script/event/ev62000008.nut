SPrint("Event Raimon vs Dark Emperors - End of btl0320 -- ev62000008");

isEvUpperDisp <- 1;

Event <- function ()
{
	local scEvHdl = [
		0,
		0,
		0
	];
	StartBrightFade(SCREEN_A, -1.0, EV_FADE_QUICK);
	StartScEvent(isEvUpperDisp, scEvHdl);
	CamSettingBattlePosRef(0);

	// Raimon equalised: the screen stays black until ev62000007
	local hSnd = CMND_SND_GET_BGM_SNDID();
	CMND_SND_CLOSE(hSnd, 30);

	while (CMND_SND_IS_PLAYING(hSnd))
	{
		suspend();
	}

	EndScEvent(isEvUpperDisp, scEvHdl);
};
