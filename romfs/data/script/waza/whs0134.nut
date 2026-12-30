SkillFunc <- function ( _success )
{
	SetupProduction(1, 20, 4, 20);
	SetupNum(4, 1, 0, 1, 1);
	SetupEnable(1, "bal", 0, 0, 0, 0);
	SetupEnable(2, "map");
	SetupEnable(4, "map");
	SetupTrigger(3, 1);
}