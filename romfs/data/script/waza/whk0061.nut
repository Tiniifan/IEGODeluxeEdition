SkillFunc <- function ( _success )
{
    if (_success) {
        SetupProduction(1, 10, 2, 40);
        SetupNum(2, 0, 1, 1, 1);
        SetupTrigger(2, 31);
    }
    else {
        SetupProduction(1, 10, 2, 40);
        SetupNum(2, 0, 1, 1, 1);
        SetupMotion(2, "02a");
        SetupTrigger(2, 31);
    }
}