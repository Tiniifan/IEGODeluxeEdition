SkillFunc <- function ( _success )
{
	SetupProduction(1, 10, 3, 20);
	SetupNum(3, 1, 1, 1, 1);
	SetupEnable(1, "bal", 0, 0, 0, 0);
	SetupEnable(2, "bal", 0, 0, 0, 0);
	SetupEnable(3, "bal", 0, 0, 0, 0);
	SetupTrigger(3, 15);
}
