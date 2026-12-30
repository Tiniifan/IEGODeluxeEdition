SkillFunc <- function ( _success )
{
	SetupProduction(1, 10, 4, 60);
	SetupNum(4, 1, 0, 1, 1);
	SetupEnable(2, "map", 0, 0, 0, 0);
	SetupEnable(3, "bal", 0, 0, 0, 0);
	SetupEnable(3, "map", 0, 0, 0, 0);
	SetupEnable(4, "map", 0, 0, 0, 0);
	SetupTrigger(4, 10);
};
