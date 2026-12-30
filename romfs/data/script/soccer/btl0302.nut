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
battleCnt <- 0;
InitBtl <- function ()
{
	CMND_BTL_SET_FORMATIONID(0, "ifb0301");
};
BtlSetting <- function ()
{
	CMND_BTL_SET_TEAM_NAME(0, 1, "name_te0998");
	CMND_BTL_CHANGE_UNIFORM(1, "para_cp0010", 903, 0, 0, 903);
	CMND_BTL_CHANGE_UNIFORM(0, "para_cp0008", 901, 0, 0);
	CMND_BTL_SET_RESTART_BALL(1);
};
ScBtlResult <- function ()
{
};
CallMatchBeginMatch <- function ()
{
	CMND_BTL_SET_EVPARAM(44010020);
	suspend();
	CMND_BTL_STOP_CHARA_AI(true, 1, "para_cp0010");
	CMND_BTL_SET_MATCH_EFFECT(1, 0);
};
ScBtlCalc_CMDBTL <- function ( _cmdAtk, _cmdDef, _avtAtk, _avtDef )
{
	local trg = CMND_BTL_GET_RAND(50, 99);
	local tnm = CMND_BTL_GET_RAND(1, 19);
	CMND_BTL_SET_RESULT(true, trg, tnm, false);
};
CallMatchEndCommandBattle <- function ( teamWin, tm0pl0, tm0pl1, tm0pl2, tm1pl0, tm1pl1, tm1pl2 )
{
	battleCnt += 1;

	if (battleCnt == 1)
	{
		CMND_BTL_SET_EVPARAM(44010030);
		suspend();
	}
	else
	{

		if (battleCnt == 2)
		{
			CMND_BTL_SET_EVPARAM(44010040);
			suspend();
			CMND_SET_GLOBAL_BIT_FLAG(59);
			CMND_BTL_END_MATCH();
		}
	}

	local posXZRotY = [
		0,
		0.40000001,
		3.1400001
	];
	CMND_BTL_SET_CHARA_POS(0, "para_cp0008", posXZRotY);
	posXZRotY = [
		0,
		-0.1,
		0
	];
	CMND_BTL_SET_CHARA_POS(1, "para_cp0010", posXZRotY);
};

