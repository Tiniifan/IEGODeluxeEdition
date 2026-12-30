function SkillFunc( _success )
{
	SetupProduction(1, 10, 4, 5);
	SetupNum(4, 3, 0, 1, 1);
	SetupEnable(1, "bal", 0, 0, 0, 0);
	SetupEnable(2, "bal", 0, 0, 0, 0);
	SetupEnable(3, "bal", 0, 0, 0, 0);
	SetupEnable(4, "bal", 0, 0, 0, 0);
	SetupEnable(3, "map");
	SetupEnable(3, "map");
	SetupTrigger(4, 1);
}

