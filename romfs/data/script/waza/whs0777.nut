SkillFunc <- function ( _success )
{
	SetupProduction(2, 0, 5, 0);
	SetupNum(6, 2, 0, 1, 2);
	SetupEnable(1, "bal", 0, 0, 0, 0);
	SetupEnable(2, "bal", 0, 0, 0, 0);
	SetupEnable(3, "bal", 0, 0, 0, 0);
	SetupEnable(4, "bal", 0, 0, 0, 0);
	SetupEnable(5, "bal", 0, 0, 0, 0);
	SetupEnable(6, "bal", 0, 0, 0, 0);
	SetupEnable(2, "map", 0);
	SetupEnable(2, "map", 0);
	SetupEnable(4, "map", 0);
	SetupEnable(5, "map", 0);
	SetupEnable(5, "map", 0);
	SetupTrigger(4, 1);
};

