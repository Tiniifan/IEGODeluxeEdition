SkillFunc <- function ( _success )
{
    if (_success) {
        SetupProduction(1, 10, 3, 5);
        SetupNum(3, 0, 1, 1, 1);
        SetupTrigger(3, 1);
    }
    else {
        SetupProduction(1, 10, 3, 5);
        SetupNum(3, 0, 1, 1, 1);
        SetupMotion(3, "03a");
        SetupTrigger(3, 1);
    }
}