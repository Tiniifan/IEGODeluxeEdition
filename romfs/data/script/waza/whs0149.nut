SkillFunc <- function ( _success )
{

	SetupProduction(1, 10, 5, 1);
	SetupNum(5, 2, 0, 1, 3);
	SetupEnable(2, "map", 0, 0, 0, 0);
	SetupEnable(3, "map", 0, 0, 0, 0);
	SetupEnable(4, "map", 0, 0, 0, 0);
	SetupEnable(5, "bal", 0, 0, 0, 0);
	SetupTrigger(5, 2);

}
