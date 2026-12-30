OPEN_CPU_BTL_FLAG <- function ( _flag )
{
	CMND_SET_GLOBAL_BIT_FLAG(_flag, 1);

	for( local i = 1650; i <= 1678; i++ )
	{

		if (!CMND_GET_GLOBAL_BIT_FLAG(i))
		{
			return;
		}
	}

	CMND_SET_GLOBAL_BIT_FLAG(1679, 1);
};
InitBtl <- function ()
{
	CMND_BTL_SET_SHOES_AND_GLOVE(0, "ssa0023", "sga0023");
	CMND_BTL_ADD_MEMBER(0, "para_cp0421", 1, 1);
	CMND_BTL_ADD_MEMBER(0, "para_cp0422", 1, 2);
	CMND_BTL_ADD_MEMBER(0, "para_cp0428", 1, 3);
	CMND_BTL_ADD_MEMBER(0, "para_cp0429", 1, 4);
	CMND_BTL_CHANGR_MEMBER_POS(0, "para_cp0421", 1);
	CMND_BTL_CHANGR_MEMBER_POS(0, "para_cp0422", 2);
	CMND_BTL_CHANGR_MEMBER_POS(0, "para_cp0428", 3);
	CMND_BTL_CHANGR_MEMBER_POS(0, "para_cp0429", 4);
	CMND_BTL_CHANGR_MEMBER_POS(0, "para_cp0008", 5);
};
BtlSetting <- function ()
{
	CMND_BTL_SET_TEAM_NAME(0, 1, "name_te0998");
	CMND_BTL_CHANGE_UNIFORM(0, "para_cp0008", 901, 0, 0);
	CMND_BTL_CHANGE_UNIFORM(0, "para_cp0421", 23, 0, 1, 23);
	CMND_BTL_CHANGE_UNIFORM(0, "para_cp0422", 23, 0, 2, 23);
	CMND_BTL_CHANGE_UNIFORM(0, "para_cp0428", 23, 0, 3, 23);
	CMND_BTL_CHANGE_UNIFORM(0, "para_cp0429", 23, 0, 4, 23);
};
ScBtlResult <- function ()
{
	local isWin = 0;
	isWin = CMND_BTL_GET_RESULT();

	if (isWin)
	{
		CMND_SET_GLOBAL_BIT_FLAG(54, 1);
		CMND_SET_GLOBAL_BIT_FLAG(21, 1);
	}
	else
	{
		CMND_SET_GLOBAL_BIT_FLAG(54, 0);
		CMND_SET_GLOBAL_BIT_FLAG(21, 1);
	}

};
CallMatchGoalEnd <- function ( teamInGoal, idSh, idKp )
{
};
CallMatchOwnGoalEnd <- function ( teamInGoal, idSh, idKp )
{
};
CallMatchGetPassBall <- function ( idGet, idPass )
{
};
CallMatchBeginMatch <- function ()
{

	if (!CMND_GET_GLOBAL_BIT_FLAG(21))
	{
		CMND_BTL_SET_EVPARAM(44010000);
		suspend();
	}

};

