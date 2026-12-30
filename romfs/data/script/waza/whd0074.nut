SkillFunc <- function ( _success )
{

	if (_success) {
		SetupProduction(1, 10, 3, 10);
		SetupNum(3, 1, 3, 1, 1);
		SetupEnable(1, "map", 0, 0, 0, 0);
		SetupEnable(2, "map", 0, 0, 0, 0);
		SetupEnable(1, "bal", 0, 0, 0, 0);
		SetupEnable(2, "bal", 0, 0, 0, 0);
		SetupEnable(3, "bal", 0, 0, 0, 0);
		SetupTrigger(3, 50);
	} else {
		SetupProduction(1, 10, 2, 10);
		SetupNum(2, 0, 3, 1, 1);
		SetupEnable(1, "map", 0, 0, 0, 0);
		SetupEnable(2, "map", 0, 0, 0, 0);
		SetupEnable(1, "bal", 0, 0, 0, 0);
		SetupEnable(2, "bal", 0, 0, 0, 0);
		SetupTrigger(2, 20);
	}
}
