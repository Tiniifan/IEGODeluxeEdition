SkillFunc <- function ( _success )
{
    if (_success) {
        SetupProduction(1, 10, 4, 10);
        SetupNum(4, 0, 2, 1, 1);
        SetupEnable(2, "map");
	    SetupEnable(2, "map");
        SetupTrigger(4, 18);
    }
    else {
        SetupProduction(1, 10, 4, 10);
        SetupNum(4, 0, 2, 1, 1);
        SetupMotion(4, "04a");
        SetupEnable(2, "map");
	    SetupEnable(2, "map");
        SetupTrigger(4, 18);
    }
}