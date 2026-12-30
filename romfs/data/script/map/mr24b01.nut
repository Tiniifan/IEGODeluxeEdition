SPrint("MapScript");

meet_dark_flag <- 12;
dark_path_flag <- 13;
raimon_path_flag <- 14;
win_flag <- 15;
halftime_flag <- 30;
mark_keeper_flag <- 34;
freed_flag <- 36;
freed_draw_flag <- 37;

InitMap <- function ()
{
	SPrint("InitMap");

	// Raimon vs Dark Emperors
	if (CMND_GET_TEMP_BIT_FLAG(freed_flag))
	{
		CMND_MAP_BGM_OFF();

		if (CMND_GET_TEMP_BIT_FLAG(freed_draw_flag))
			ReserveEvent(62000007);
		else
			ReserveEvent(62000012);
	} else if (CMND_GET_TEMP_BIT_FLAG(halftime_flag))
	{
		CMND_MAP_BGM_OFF();
		ReserveEvent(62000003);
	} else if (CMND_GET_TEMP_BIT_FLAG(mark_keeper_flag))
	{
		CMND_MAP_BGM_OFF();
		ReserveEvent(62000006);
	} else if (CMND_GET_TEMP_BIT_FLAG(meet_dark_flag))
	{
		CMND_MAP_BGM_OFF();
		ReserveEvent(62000001);
	} else if (CMND_GET_TEMP_BIT_FLAG(dark_path_flag))
	{
		// Dark Emperors vs Raimon (btl0319): victory, or defeat and draw
		CMND_MAP_BGM_OFF();

		if (CMND_GET_TEMP_BIT_FLAG(win_flag))
			ReserveEvent(62000010);
		else
			ReserveEvent(62000011);
	} else if (CMND_GET_TEMP_BIT_FLAG(raimon_path_flag))
	{
		CMND_MAP_BGM_OFF();
		ReserveEvent(62000012);
	} else {
		ReserveMapJump("mr01b01", [
			0,
			0,
			0,
			0
		]);
	}
};

InitNpc <- function ()
{
	SPrint("InitNpc");
};
