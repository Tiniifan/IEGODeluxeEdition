function OPEN_CPU_BTL_FLAG( _flag )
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
}

eventCounter <- 0;
function InitBtl()
{
}

function BtlSetting()
{
	CMND_BTL_SET_POS_LOCK(true, "para_cp0081", LOCK_TYPE_KEEPER);
	CMND_BTL_SET_POS_LOCK(true, "para_cp0086", LOCK_TYPE_FIELDER);
	CMND_BTL_SET_POS_LOCK(true, "para_cp0088", LOCK_TYPE_FIELDER);
	CMND_BTL_SET_SKILL_BAN(true, "para_cp0088", "whs0014");
	CMND_BTL_SET_SKILL_BAN(true, "para_cp0089", "whs0010");
	CMND_BTL_SET_SKILL_BAN(true, "para_cp0090", "whs0010");
	CMND_BTL_SET_SKILL_BAN(true, "para_cp0090", "whs0014");
	CMND_BTL_SET_SKILL_BAN(true, "para_cp0091", "whs0010");
	CMND_BTL_SET_SKILL_BAN(true, "para_cp0091", "whs0032");
	CMND_BTL_SET_SKILL_BAN(true, "para_cp0094", "whs0020");
	CMND_BTL_SET_SKILL_BAN(true, "para_cp0096", "whs0010");
	CMND_BTL_SET_SKILL_BAN(true, "para_cp0096", "whs0014");
	CMND_BTL_SET_DISABLE_AVATER("para_cp0086", true);
}

function ScBtlResult()
{
	CMND_BTL_SET_DISABLE_AVATER("para_cp0086", false);
	CMND_BTL_SET_SKILL_BAN(false, "para_cp0088", "whs0014");
	CMND_BTL_SET_SKILL_BAN(false, "para_cp0089", "whs0010");
	CMND_BTL_SET_SKILL_BAN(false, "para_cp0090", "whs0010");
	CMND_BTL_SET_SKILL_BAN(false, "para_cp0090", "whs0014");
	CMND_BTL_SET_SKILL_BAN(false, "para_cp0091", "whs0010");
	CMND_BTL_SET_SKILL_BAN(false, "para_cp0091", "whs0032");
	CMND_BTL_SET_SKILL_BAN(false, "para_cp0094", "whs0020");
	CMND_BTL_SET_SKILL_BAN(false, "para_cp0096", "whs0010");
	CMND_BTL_SET_SKILL_BAN(false, "para_cp0096", "whs0014");
	local isWin = 0;
	isWin = CMND_BTL_GET_RESULT();

	if (isWin)
	{
		CMND_SET_GLOBAL_BIT_FLAG(1354, 1);
		CMND_SET_GLOBAL_BIT_FLAG(1748, 1);
		OPEN_CPU_BTL_FLAG(1652);
	}
	else
	{
		CMND_SET_GLOBAL_BIT_FLAG(1354, 0);
		CMND_SET_GLOBAL_BIT_FLAG(250, 1);
	}

	CMND_BTL_RESET_FORCE_WIN();
	CMND_BTL_RESET_FORCE_LOSE();
}

function CallMatchBeginMatch()
{
	CMND_BTL_SET_DISABLE_AVATER("para_cp0086", true);
}

function CallMatchKickoffFirst()
{
	CMND_BTL_SET_EVPARAM(44030010);
	suspend();
	CMND_BTL_SET_TIMER("timer", 0);
}

function CallMatchEndResultFirst()
{
	if (eventCounter == 5)
	{
		CMND_BTL_SET_EVPARAM(44030030);
		suspend();
		eventCounter++;
	}
}

function CallMatchEndHalf( teamWin, id0, id1 )
{
}

function CallMatchKickoffSecond()
{
	CMND_BTL_SET_TIMER("timer", 15 * 60);
}

function CallMatchEndMatch( teamWin, id0, id1 )
{
}

function CallMatchTimer( _timer )
{
	if (eventCounter == 0 && _timer == CMND_GET_HASH("timer"))
	{
		CMND_BTL_SET_EVPARAM(44030011);
		suspend();
		CMND_BTL_SET_BALL_HAVE(1, "para_cp0086");
		CMND_BTL_SET_CHARA_POS(1, "para_cp0086", [
			0.0,
			-0.40000001,
			0.0
		]);
		CMND_BTL_SET_CHARA_POS(0, "para_cp0009", [
			0.0,
			-0.60000002,
			3.1400001
		]);
		CMND_BTL_SET_TIMER("timer", 0);
		eventCounter++;
		return;
	}

	if (eventCounter == 1 && _timer == CMND_GET_HASH("timer"))
	{
		CMND_BTL_SET_EVPARAM(44030012);
		suspend();
		CMND_BTL_SET_TIMER("timer", 10 * 60);
		eventCounter++;
		return;
	}

	if (eventCounter == 2 && _timer == CMND_GET_HASH("timer"))
	{
		CMND_BTL_SET_EVPARAM(44030014);
		suspend();
		local posXZRotY = [
			0.0,
			0.0,
			0.0
		];
		CMND_BTL_SET_CHARA_POS(1, "para_cp0088", posXZRotY);
		posXZRotY = [
			0.0,
			-0.1,
			3.1400001
		];
		CMND_BTL_SET_CHARA_POS(0, "para_cp0008", posXZRotY);
		posXZRotY = [
			0.0,
			0.30000001,
			3.1400001
		];
		CMND_BTL_SET_CHARA_POS(0, "para_cp0009", posXZRotY);
		CMND_BTL_SET_BALL_HAVE(1, "para_cp0088");
		CMND_BTL_SET_TIMER("timer", 2 * 60);
		eventCounter++;
		return;
	}

	if (eventCounter == 3 && _timer == CMND_GET_HASH("timer"))
	{
		CMND_BTL_SET_EVPARAM(44030016);
		suspend();
		CMND_BTL_LEARNING_TACTICS(0, "wht0001");
		CMND_BTL_ADD_POINT([
			1,
			0
		]);
		CMND_BTL_SET_POINT_HISTORY(0, 0, 15, "para_cp0009");
		CMND_BTL_SET_MATCH_RESTART(1);
		CMND_BTL_SET_POS_LOCK(false, "para_cp0081", LOCK_TYPE_KEEPER);
		CMND_BTL_SET_POS_LOCK(false, "para_cp0088", LOCK_TYPE_FIELDER);
		CMND_BTL_SET_MATCH_PHASE(0, 15 * 60);
		CMND_BTL_SET_TIMER("timer", 2 * 60);
		eventCounter++;
		return;
	}

	if (eventCounter == 4 && _timer == CMND_GET_HASH("timer"))
	{
		CMND_BTL_SET_EVPARAM(44030018);
		suspend();
		CMND_BTL_ADD_POINT([
			0,
			1
		]);
		CMND_BTL_SET_POINT_HISTORY(1, 0, 20, "para_cp0086");
		CMND_BTL_SET_MATCH_RESTART(0);
		CMND_BTL_SET_MATCH_PHASE(0, 1200);
		CMND_BTL_SET_DISABLE_AVATER("para_cp0086", false);
		CMND_BTL_SET_SKILL_BAN(false, "para_cp0088", "whs0014");
		CMND_BTL_SET_SKILL_BAN(false, "para_cp0089", "whs0010");
		CMND_BTL_SET_SKILL_BAN(false, "para_cp0090", "whs0010");
		CMND_BTL_SET_SKILL_BAN(false, "para_cp0090", "whs0014");
		CMND_BTL_SET_SKILL_BAN(false, "para_cp0091", "whs0010");
		CMND_BTL_SET_SKILL_BAN(false, "para_cp0091", "whs0032");
		CMND_BTL_SET_SKILL_BAN(false, "para_cp0094", "whs0020");
		CMND_BTL_SET_SKILL_BAN(false, "para_cp0096", "whs0010");
		CMND_BTL_SET_SKILL_BAN(false, "para_cp0096", "whs0014");
		CMND_BTL_SET_AVATER("para_cp0086", "ck0012", 1);
		eventCounter++;
		return;
	}

	if (eventCounter == 6 && _timer == CMND_GET_HASH("timer"))
	{
		CMND_BTL_SET_EVPARAM(44030040);
		suspend();
		CMND_BTL_SET_BALL_HAVE(0, 0, true);
		CMND_BTL_SET_AVATER("para_cp0009", "ck0003", 0);
		CMND_BTL_SET_AVATER("para_cp0086", "ck0012", 1);
		CMND_BTL_SET_FORCE_WIN(false, 0, 0, true);
		CMND_BTL_SET_FORCE_WIN(false, 0, 1, true);
		CMND_BTL_SET_MATCH_EFFECT(0, 0);
		CMND_SET_GLOBAL_BIT_FLAG(1402, 0);
		CMND_BTL_RESET_POS_LOCK();
		local shindo_handle = CMND_GET_PARTY_HANDLE("para_cp0009");
		CMND_SET_AVATAR_ENABLE(shindo_handle, true);
		CMND_BTL_SET_POS_LOCK(false, "para_cp0086", LOCK_TYPE_FIELDER);
		eventCounter++;
		return;
	}
}

