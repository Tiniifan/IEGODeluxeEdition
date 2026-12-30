SkillFunc <- function ( _success )
{

	if (_success)
	{
		SetupProduction(1, 10, 2, 110);
		SetupNum(2, 1, 2, 1, 1);
		SetupEnable(1, "bal", 0, 0, 0, 0);
		SetupEnable(2, "bal", 0, 0, 0, 0);
		SetupTrigger(2, 95);
	}
	else
	{
		SetupProduction(1, 20, -1, -1);
		SetupNum(2, 0, 2, 1, 1);
		SetupMotion(2, "02a");
		SetupEnable(1, "bal", 0, 0, 0, 0);
		SetupEnable(2, "bal", 0, 0, 0, 0);
		SetupTrigger(2, 95);
	}

};

