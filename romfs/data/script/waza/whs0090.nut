SkillFunc <- function ( _success )
{
	SetupProduction(1, 20, 4, 15);
	SetupNum(4, 3, 0, 1, 1);
	SetupEnable(2, "map", 0, 0, 0, 0);
	SetupEnable(3, "map", 0, 0, 0, 0);
	SetupEnable(2, "atk_sdw", 0, 0, 0, 0);
	SetupEnable(3, "atk_sdw", 0, 0, 0, 0);
	SetupEnable(3, "atk", 1, 0, 0, 0);
	SetupEnable(4, "atk", 0, 0, 0, 0);
	SetupEnable(2, "bal_sdw", 0, 0, 0, 0);
	SetupEnable(3, "bal_sdw", 0, 0, 0, 0);
	SetupEnable(4, "bal_sdw", 0, 0, 0, 0);
	SetupTrigger(1, 60);
	SetupEnable(1, "lgt", 1, 0, 0, 0);
	SetupEnable(2, "lgt", 1, 0, 0, 0);
	SetupEnable(3, "lgt", 0, 1, 0, 0);
	SetupEnable(4, "lgt", 1, 0, 0, 0);
};