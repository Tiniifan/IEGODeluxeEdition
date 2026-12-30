SkillFunc <- function ( _success )
{
	SetupProduction(1, 20, 3, 10);
	SetupNum(3, 2, 0, 1, 1);
	SetupEnable(1, "bal", 0, 0, 0, 0);
	SetupEnable(2, "bal", 0, 0, 0, 0);
	SetupEnable(3, "bal", 0, 0, 0, 0);
	SetupTrigger(2, 120);
}
