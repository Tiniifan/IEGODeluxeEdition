SkillFunc <- function ( _success )
{
	SetupProduction(1, 10, 3, 10);
	SetupNum(3, 1, 0, 1, 2);
	SetupEnable(1, "bal", 0, 0, 0, 0);
	SetupEnable(2, "bal", 0, 0, 0, 0);
	SetupEnable(3, "bal", 0, 0, 0, 0);
	SetupEnable(1, "map");
	SetupEnable(2, "map");
	SetupTrigger(3, 5);
}
