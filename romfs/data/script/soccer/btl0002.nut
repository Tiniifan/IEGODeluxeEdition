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
	CMND_BTL_SET_SHOES_AND_GLOVE(0, "ssa0001", "sga0001");
	CMND_BTL_ADD_MEMBER(0, "para_cp0001", 1, 1);
	CMND_BTL_ADD_MEMBER(0, "para_cp0002", 1, 2);
	CMND_BTL_ADD_MEMBER(0, "para_cp0003", 1, 3);
	CMND_BTL_ADD_MEMBER(0, "para_cp0004", 1, 4);
	CMND_BTL_ADD_MEMBER(0, "para_cp0014", 1, 5);
	CMND_BTL_ADD_MEMBER(0, "para_cp0006", 1, 6);
	CMND_BTL_ADD_MEMBER(0, "para_cp0007", 1, 7);
	CMND_BTL_ADD_MEMBER(0, "para_cp0012", 1, 8);
	CMND_BTL_ADD_MEMBER(0, "para_cp0009", 1, 9);
	CMND_BTL_ADD_MEMBER(0, "para_cp0011", 1, 11);
	CMND_BTL_ADD_MEMBER(0, "para_cp0013", 1, 10);
	CMND_BTL_CHANGR_MEMBER_POS(0, "para_cp0001", 1);
	CMND_BTL_CHANGR_MEMBER_POS(0, "para_cp0003", 2);
	CMND_BTL_CHANGR_MEMBER_POS(0, "para_cp0004", 3);
	CMND_BTL_CHANGR_MEMBER_POS(0, "para_cp0002", 4);
	CMND_BTL_CHANGR_MEMBER_POS(0, "para_cp0014", 5);
	CMND_BTL_CHANGR_MEMBER_POS(0, "para_cp0012", 6);
	CMND_BTL_CHANGR_MEMBER_POS(0, "para_cp0006", 7);
	CMND_BTL_CHANGR_MEMBER_POS(0, "para_cp0007", 8);
	CMND_BTL_CHANGR_MEMBER_POS(0, "para_cp0009", 9);
	CMND_BTL_CHANGR_MEMBER_POS(0, "para_cp0008", 11);
	CMND_BTL_CHANGR_MEMBER_POS(0, "para_cp0011", 10);
	CMND_BTL_CHANGR_MEMBER_POS(0, "para_cp0013", 12);
	CMND_BTL_SET_POS_LOCK(true, "para_cp0013", LOCK_TYPE_BENCH);
	CMND_BTL_SET_POS_LOCK(true, "para_cp0001", LOCK_TYPE_KEEPER);
	CMND_BTL_SET_POS_LOCK(true, "para_cp0010", LOCK_TYPE_FIELDER);

	if ("CMND_BTL_SET_MATCH_PHASE" in getroottable())
	{
		CMND_BTL_SET_MATCH_PHASE(1, 0);
	}

	CMND_BTL_SET_FORCE_TOUGH(true, "para_cp0008");
};
BtlSetting <- function ()
{
	CMND_BTL_CHANGE_UNIFORM(1, "para_cp0010", 903, 0, 0, 903);
	CMND_BTL_CHANGE_UNIFORM(0, "para_cp0008", 1, 0, 18);

	CMND_BTL_SET_FORCE_WIN(true, "para_cp0010");
	CMND_BTL_SET_FORCE_WIN(true, "para_cp0041");

	CMND_BTL_FORGET_SKILL(1, "para_cp0010", "whs0035", false);
};
ScBtlResult <- function ()
{
	CMND_SET_GLOBAL_BIT_FLAG(62);
	OPEN_CPU_BTL_FLAG(1650);
};
CallMatchBeginMatch <- function ()
{
	CMND_BTL_LEARNING_SKILL(1, "para_cp0010", "whs0004", 0);
	local point = [
		0,
		10
	];

	if ("CMND_BTL_SET_POINT" in getroottable())
	{
		CMND_BTL_SET_POINT(point, true);
	}

	if ("CMND_BTL_SET_POINT_HISTORY" in getroottable())
	{
		CMND_BTL_SET_POINT_HISTORY(1, 0, 15, "para_cp0010");
		CMND_BTL_SET_POINT_HISTORY(1, 0, 18, "para_cp0010");
		CMND_BTL_SET_POINT_HISTORY(1, 0, 22, "para_cp0010");
		CMND_BTL_SET_POINT_HISTORY(1, 0, 25, "para_cp0010");
		CMND_BTL_SET_POINT_HISTORY(1, 0, 28, "para_cp0010");
	}

	CMND_BTL_SET_DISABLE_AVATER("para_cp0010", true);
};
CallMatchCommandBattle <- function ( teamAtk, tm0pl0, tm0pl1, tm0pl2, tm1pl0, tm1pl1, tm1pl2 )
{
};
CallMatchKickoffFirst <- function ()
{
};
CallMatchEndResultFirst <- function ()
{
};
CallMatchEndHalf <- function ( teamWin, id0, id1 )
{
};
EventCount <- 0;
CallMatchKickoffSecond <- function ()
{
	CMND_BTL_SET_TIMER("timer", 0);
};
CallMatchTimer <- function ( _timer )
{
	// Event at 00:00
	if (EventCount == 0 && _timer == CMND_GET_HASH("timer"))
	{
		CMND_BTL_SET_EVPARAM(44010065, true);
		suspend();
		CMND_BTL_SET_TIMER("timer", 60);
		EventCount++;
		return;
	}

	// Event at 01:00
	if (EventCount == 1 && _timer == CMND_GET_HASH("timer"))
	{
		CMND_BTL_SET_EVPARAM(44010070, true);
		suspend();
		local time = CMND_BTL_GET_MATCH_TIME();
		local point = [
			0,
			1
		];
		CMND_BTL_ADD_POINT(point);
		CMND_BTL_SET_POINT_HISTORY(1, 1, time / 60, "para_cp0010");
		CMND_BTL_SET_MATCH_RESTART(0);
		CMND_BTL_SET_TIMER("timer", 360);
		EventCount++;
		return;
	}

	// Event at 07:00
	if (EventCount == 2 && _timer == CMND_GET_HASH("timer"))
	{
		CMND_BTL_SET_EVPARAM(44010090);
		suspend();

		CMND_BTL_SET_FORCE_WIN(true, "para_cp0008");
		CMND_BTL_SET_BALL_HAVE(0, "para_cp0008");
		CMND_BTL_SET_CHARA_POS(0, "para_cp0008", [
			-0.2,
			-0.34999999,
			3.1400001
		]);

		CMND_BTL_SET_TIMER("timer", 180);
		EventCount++;
		return;
	}

	// Event at 10:00
	if (EventCount == 3 && _timer == CMND_GET_HASH("timer"))
	{
		CMND_BTL_SET_EVPARAM(44010100);
		suspend();
		CMND_BTL_SET_TIMER("timer", 0);
		EventCount++;
		return;
	}

	// Event at 10:01
	if (EventCount == 4 && _timer == CMND_GET_HASH("timer"))
	{
		CMND_BTL_SET_EVPARAM(44010101);
		suspend();
		CMND_BTL_SET_TIMER("timer", 0);
		EventCount++;
		return;
	}

	// Event at 10:02
	if (EventCount == 5 && _timer == CMND_GET_HASH("timer"))
	{
		CMND_BTL_SET_EVPARAM(44010110);
		suspend();
		CMND_BTL_SET_BALL_HAVE(0, "para_cp0009");
		CMND_BTL_SET_AVATER("para_cp0009", "ck0003", 1);
		CMND_BTL_SET_AVATER("para_cp0010", "ck0002", 1);
		CMND_BTL_SET_KESHIN_INVINCIBLE(true, "para_cp0010");
		CMND_BTL_SET_TIMER("timer", 0);
		EventCount++;
		return;
	}

	// Event at 10:03
	if (EventCount == 6 && _timer == CMND_GET_HASH("timer"))
	{
		CMND_BTL_SET_EVPARAM(44010120);
		suspend();
		ScBtlResult();
		CMND_BTL_END_MATCH();
		CMND_BTL_SET_TIMER("timer", 0);
		EventCount++;
		return;
	}		
};
CallPurposeMarker <- function ()
{
};
CallMatchAvatar <- function ()
{
	SPrint("keshin!!");

	if (eventCounter == 4)
	{
		eventCounter++;
		CMND_BTL_DISABLE_RETURN_MENU("KsnBtlMenu");
		CMND_BTL_SET_EVPARAM(44010110);
		suspend();
		CMND_SET_GLOBAL_BIT_FLAG(1402, 1);
		CMND_BTL_STOP_AI(0);
		CMND_BTL_SET_PURPOSE(1, 9, true, 0, 10);
		CMND_BTL_SET_PURPOSETEXT(true, "purpose_120", "para_cp0009");
		CMND_BTL_SET_KESHIN_INVINCIBLE(true, "para_cp0009");
	}

};
CallMatchEndMatch <- function ( teamWin, id0, id1 )
{
};

