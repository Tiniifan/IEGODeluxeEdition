// Raimon II
darren <- "para_cp1761";
jack <- "para_cp1703";
hurley <- "para_cp1762";
scotty <- "para_cp1760";
bobby <- "para_cp1728";
tori <- "para_cp1758";
mark <- "para_cp1701";
jude <- "para_cp1729";
erik <- "para_cp1727";
axel <- "para_cp1710";
shawn <- "para_cp1759";
sue <- "para_cp1763";
william <- "para_cp1712";
eugene <- "para_cp0615";

// Dark Emperor
feldt <- "para_cp2037";
malcom <- "para_cp2038";
sam <- "para_cp2039";
jim <- "para_cp2040";
tod <- "para_cp2041";
steve <- "para_cp2042";
tim <- "para_cp2043";
max <- "para_cp2044";
shadow <- "para_cp2045";
nathan <- "para_cp2046";
kevin <- "para_cp2047";

darkEmperors <- [feldt, malcom, sam, jim, tod, steve, tim, max, shadow, nathan, kevin];

// Temp flags shared with mr24b01 and the events 620000XX
meet_dark_flag <- 12;
raimon_path_flag <- 14;
win_flag <- 15;
halftime_flag <- 30;
second_half_flag <- 31;
mark_keeper_flag <- 34;
resume_minute_flag <- 40; // 6 bits: 40 to 45, read by btl0320
raimon_point_flag <- 46; // 4 bits: 46 to 49, read by btl0320
dark_point_flag <- 50; // 4 bits: 50 to 53, read by btl0320

// Global flags: 1402 = no fighting spirit, 1413 = no special tactics
SPIRIT_LOCK_FLAG <- 1402;
TACTICS_LOCK_FLAG <- 1413;

// Match steps
STEP_FIRST_HALF <- 0;
STEP_FIRST_HALF_END <- 1;
STEP_SECOND_HALF <- 10;
STEP_WAIT_RAIMON <- 11;
STEP_DONE <- 12;

step <- STEP_FIRST_HALF;
pollTimer <- "timer";
pollDuration <- 20;

// Random scorers before Shadow and Kevin
randomScorers <- [steve, max, shadow, nathan, kevin];

GetPartyPlayer <- function (_handle)
{
    if (_handle == 0) return null;

    local pool = (_handle >> 12) & 0xF;
    if (pool >= 2) return null;

    local mgr = CMND_MEMORY_READ("i", CMND_MEMORY_READ("i", 0x5B0968) + 0x10);
    local header = mgr + 40 * pool + 4;
    local index = _handle & 0xFFF;

    if (index >= CMND_MEMORY_READ("H", header + 20)) return null;

    local rec = CMND_MEMORY_READ("i", header + 4) + index * CMND_MEMORY_READ("H", header + 22);
    if (CMND_MEMORY_READ("i", rec + 4) != _handle) return null;

    return rec;
};

AddFpAndTp <- function (_team, _id, _fp, _tp)
{
    local playerOffset = CMND_GET_BTL_PLAYER(_team, _id);
    if (playerOffset == null) {
        print("AddFpAndTp: no battle player " + _id + "\n");
        return false;
    }

    local handle = CMND_MEMORY_READ("i", playerOffset + 60);
    local partyOffset = GetPartyPlayer(handle);
    if (partyOffset == null) {
        print("AddFpAndTp: no party player " + _id + " (handle " + handle + ")\n");
        return false;
    }

    // Training FP/TP, what the game recomputes max FP/TP from
    CMND_MEMORY_WRITE("h", partyOffset + 32, CMND_MEMORY_READ("h", partyOffset + 32) + _fp);
    CMND_MEMORY_WRITE("h", partyOffset + 34, CMND_MEMORY_READ("h", partyOffset + 34) + _tp);

    local fpMax = CMND_MEMORY_READ("H", playerOffset + 0x6A) + _fp;
    local tpMax = CMND_MEMORY_READ("H", playerOffset + 0x6C) + _tp;

    CMND_MEMORY_WRITE("H", playerOffset + 0x6A, fpMax);
    CMND_MEMORY_WRITE("H", playerOffset + 0x6C, tpMax);
    CMND_MEMORY_WRITE("H", playerOffset + 0x66, fpMax);
    CMND_MEMORY_WRITE("H", playerOffset + 0x68, tpMax);

    CMND_MEMORY_WRITE("H", partyOffset + 16, fpMax);
    CMND_MEMORY_WRITE("H", partyOffset + 18, tpMax);

    return true;
}

OPEN_CPU_BTL_FLAG <- function ( _flag )
{
    CMND_SET_GLOBAL_BIT_FLAG(_flag, 1);

    for( local i = 1650; i <= 1678; i++ )
    {
        if (!CMND_GET_GLOBAL_BIT_FLAG(i)) return;
    }

    CMND_SET_GLOBAL_BIT_FLAG(1679, 1);
};

InitBtl <- function ()
{
	// Set Raimon II for user team
	CMND_BTL_SET_SHOES_AND_GLOVE(0, "ssa0219", "sga0219");
	CMND_BTL_SET_FORMATIONID(0, "ifa0007");
	CMND_SET_DIRECTOR("iim0000");

	// Dark Emperor
	
    CMND_BTL_CLEAR_PLAYERS_FROM_TEAM(0);
    CMND_BTL_ADD_MEMBER(0, darren, 39, 1);
    CMND_BTL_ADD_MEMBER(0, jack, 39, 3);
    CMND_BTL_ADD_MEMBER(0, hurley, 39, 4);
    CMND_BTL_ADD_MEMBER(0, scotty, 39, 6);
    CMND_BTL_ADD_MEMBER(0, bobby, 39, 13);
    CMND_BTL_ADD_MEMBER(0, tori, 39, 8);
    CMND_BTL_ADD_MEMBER(0, mark, 39, 15);
    CMND_BTL_ADD_MEMBER(0, jude, 39, 14);
    CMND_BTL_ADD_MEMBER(0, erik, 39, 16);
    CMND_BTL_ADD_MEMBER(0, axel, 39, 10);
    CMND_BTL_ADD_MEMBER(0, shawn, 39, 9);
	CMND_BTL_ADD_MEMBER(0, sue, 39, 7);
    CMND_BTL_ADD_MEMBER(0, william, 39, 12);
    CMND_BTL_ADD_MEMBER(0, eugene, 39, 76);

	// darren
    BtlSetSpecialMove(0, darren, 0, CMND_GET_HASH("whk0065"), 2);
    BtlSetSpecialMove(0, darren, 1, CMND_GET_HASH("who0034"), 1);
    BtlSetSpecialMove(0, darren, 2, CMND_GET_HASH("whk0064"), 2);
    BtlSetSpecialMove(0, darren, 3, CMND_GET_HASH("whk0028"), 4);

	// jack
    BtlSetSpecialMove(0, jack, 0, CMND_GET_HASH("whd0001"), 1);
    BtlSetSpecialMove(0, jack, 1, CMND_GET_HASH("whp0011"), 4);
    BtlSetSpecialMove(0, jack, 2, CMND_GET_HASH("who0038"), 1);

	// hurley
    BtlSetSpecialMove(0, hurley, 0, CMND_GET_HASH("whp0027"), 1);
    BtlSetSpecialMove(0, hurley, 1, CMND_GET_HASH("whs0145"), 1);
    BtlSetSpecialMove(0, hurley, 2, CMND_GET_HASH("whd0050"), 1);

	// scotty
    BtlSetSpecialMove(0, scotty, 0, CMND_GET_HASH("whd0023"), 1);
    BtlSetSpecialMove(0, scotty, 1, CMND_GET_HASH("whp0023"), 1);
    BtlSetSpecialMove(0, scotty, 2, CMND_GET_HASH("who0034"), 1);
    BtlSetSpecialMove(0, scotty, 3, CMND_GET_HASH("whp0019"), 1);

	// bobby
    BtlSetSpecialMove(0, bobby, 0, CMND_GET_HASH("whd0033"), 1);
    BtlSetSpecialMove(0, bobby, 1, CMND_GET_HASH("whd0050"), 1);
    BtlSetSpecialMove(0, bobby, 2, CMND_GET_HASH("whp0011"), 1);

	// tori
    BtlSetSpecialMove(0, tori, 0, CMND_GET_HASH("whd0026"), 1);
    BtlSetSpecialMove(0, tori, 1, CMND_GET_HASH("whs0033"), 1);
    BtlSetSpecialMove(0, tori, 2, CMND_GET_HASH("whd0074"), 1);

	// mark
    BtlSetSpecialMove(0, mark, 0, CMND_GET_HASH("whk0012"), 2);
    BtlSetSpecialMove(0, mark, 1, CMND_GET_HASH("whk0063"), 2);
    BtlSetSpecialMove(0, mark, 2, CMND_GET_HASH("whk0069"), 2);
    BtlSetSpecialMove(0, mark, 3, CMND_GET_HASH("whs0144"), 1);
    BtlSetSpecialMove(0, mark, 4, CMND_GET_HASH("whs0146"), 1);

	// jude
    BtlSetSpecialMove(0, jude, 0, CMND_GET_HASH("who0002"), 1);
    BtlSetSpecialMove(0, jude, 1, CMND_GET_HASH("whs0005"), 1);
    BtlSetSpecialMove(0, jude, 2, CMND_GET_HASH("whs0065"), 1);
    BtlSetSpecialMove(0, jude, 3, CMND_GET_HASH("whs0147"), 1);
	BtlSetSpecialMove(0, jude, 4, CMND_GET_HASH("whp0040"), 1);
    BtlSetSpecialMove(0, jude, 5, CMND_GET_HASH("whp0024"), 1);

	// erik
    BtlSetSpecialMove(0, erik, 0, CMND_GET_HASH("whp0024"), 1);
    BtlSetSpecialMove(0, erik, 1, CMND_GET_HASH("who0002"), 1);
    BtlSetSpecialMove(0, erik, 2, CMND_GET_HASH("whd0075"), 1);

	// axel
    BtlSetSpecialMove(0, axel, 0, CMND_GET_HASH("whs0001"), 2);
    BtlSetSpecialMove(0, axel, 1, CMND_GET_HASH("whs0127"), 1);
    BtlSetSpecialMove(0, axel, 2, CMND_GET_HASH("whs0143"), 1);
    BtlSetSpecialMove(0, axel, 4, CMND_GET_HASH("whp0040"), 1);
    BtlSetSpecialMove(0, axel, 5, CMND_GET_HASH("whp0024"), 1);

	// shawn
    BtlSetSpecialMove(0, shawn, 0, CMND_GET_HASH("whs0002"), 1);
    BtlSetSpecialMove(0, shawn, 1, CMND_GET_HASH("whd0011"), 1);
    BtlSetSpecialMove(0, shawn, 2, CMND_GET_HASH("whs0043"), 1);
	BtlSetSpecialMove(0, shawn, 3, CMND_GET_HASH("whs0148"), 1);

	// Sue
    BtlSetSpecialMove(0, sue, 0, CMND_GET_HASH("whs0096"), 1);
    BtlSetSpecialMove(0, sue, 1, CMND_GET_HASH("whp0036"), 1);

	// william
    BtlSetSpecialMove(0, william, 0, CMND_GET_HASH("whp0023"), 1);
    BtlSetSpecialMove(0, william, 1, CMND_GET_HASH("who0008"), 1);
    BtlSetSpecialMove(0, william, 2, CMND_GET_HASH("whp0040"), 1);

	// eugene
    BtlSetSpecialMove(0, eugene, 0, CMND_GET_HASH("whs0098"), 1);
    BtlSetSpecialMove(0, eugene, 1, CMND_GET_HASH("whs0002"), 1);
    BtlSetSpecialMove(0, eugene, 2, CMND_GET_HASH("who0029"), 1);
    BtlSetSpecialMove(0, eugene, 3, CMND_GET_HASH("whp0040"), 5);

	// feldt
	BtlSetSpecialMove(1, feldt, 0, CMND_GET_HASH("whp0020"), 1);
    BtlSetSpecialMove(1, feldt, 1, CMND_GET_HASH("whk0072"), 1);
    BtlSetSpecialMove(1, feldt, 2, CMND_GET_HASH("whk0071"), 1);
    BtlSetSpecialMove(1, feldt, 3, CMND_GET_HASH("whk0026"), 1);

	// malcom
    BtlSetSpecialMove(1, malcom, 0, CMND_GET_HASH("whp0011"), 1);
    BtlSetSpecialMove(1, malcom, 1, CMND_GET_HASH("whd0050"), 1);
    BtlSetSpecialMove(1, malcom, 2, CMND_GET_HASH("whs0137"), 1);
    BtlSetSpecialMove(1, malcom, 3, CMND_GET_HASH("whp0040"), 1);	

	// sam
    BtlSetSpecialMove(1, sam, 0, CMND_GET_HASH("whp0038"), 1);
    BtlSetSpecialMove(1, sam, 1, CMND_GET_HASH("whs0135"), 1);
    BtlSetSpecialMove(1, sam, 2, CMND_GET_HASH("who0073"), 1);
    BtlSetSpecialMove(1, sam, 3, CMND_GET_HASH("whp0040"), 1);

	// jim
    BtlSetSpecialMove(1, jim, 0, CMND_GET_HASH("whp0011"), 1);
    BtlSetSpecialMove(1, jim, 1, CMND_GET_HASH("whd0072"), 1);
    BtlSetSpecialMove(1, jim, 2, CMND_GET_HASH("whd0019"), 1);	

	// tod
    BtlSetSpecialMove(1, tod, 0, CMND_GET_HASH("whp0029"), 1);
    BtlSetSpecialMove(1, tod, 1, CMND_GET_HASH("whs0056"), 1);
    BtlSetSpecialMove(1, tod, 2, CMND_GET_HASH("whs0137"), 1);
    BtlSetSpecialMove(1, tod, 3, CMND_GET_HASH("whp0040"), 1);

	// kevin
    BtlSetSpecialMove(1, kevin, 2, CMND_GET_HASH("whs0134"), 2);	
};

BtlSetting <- function () 
{
	foreach (player in darkEmperors)
    	AddFpAndTp(1, player, 67, 50);

	CMND_BTL_REMOVE_COACH(0);
    CMND_BTL_SET_EMBLEM(0, "emb1016");
	CMND_BTL_SET_TEAM_LEVEL(0, 39);

	// Remove extra slot
	CMND_BTL_FORGET_SKILL(0, axel, "whp0040", false);
	CMND_BTL_FORGET_SKILL(0, axel, "whp0024", false);
	CMND_BTL_FORGET_SKILL(0, jude, "whp0040", false);
	CMND_BTL_FORGET_SKILL(0, jude, "whp0024", false);
	CMND_BTL_FORGET_SKILL(0, william, "whp0040", false);
	CMND_BTL_FORGET_SKILL(0, eugene, "whp0040", false);
	CMND_BTL_FORGET_SKILL(1, malcom, "whp0040", false);
	CMND_BTL_FORGET_SKILL(1, sam, "whp0040", false);
	CMND_BTL_FORGET_SKILL(1, tod, "whp0040", false);
	CMND_BTL_FORGET_SKILL(1, shadow, "whs0139", false); // Tempete noire
	CMND_BTL_FORGET_SKILL(1, kevin, "whs0133", false); // Tornade du dragon

	// No fighting spirit and no special tactics for the user team
	CMND_SET_GLOBAL_BIT_FLAG(SPIRIT_LOCK_FLAG, 1);
	CMND_SET_GLOBAL_BIT_FLAG(TACTICS_LOCK_FLAG, 1);

	// Raimon path: ev62000001 must not run again when we come back to mr24b01
	CMND_SET_TEMP_BIT_FLAG(meet_dark_flag, false);
	CMND_SET_TEMP_BIT_FLAG(raimon_path_flag, true);
	CMND_SET_TEMP_BIT_FLAG(halftime_flag, false);
	CMND_SET_TEMP_BIT_FLAG(mark_keeper_flag, false);

	// The Dark Emperors kick off the second half
	if (IsSecondHalfMatch())
		CMND_BTL_SET_RESTART_BALL(1);

	// Lock raimon users
	CMND_BTL_SET_POS_LOCK(true, darren, LOCK_TYPE_KEEPER);
	CMND_BTL_SET_POS_LOCK(true, mark, LOCK_TYPE_FIELDER);
	CMND_BTL_SET_POS_LOCK(true, axel, LOCK_TYPE_FIELDER);
	CMND_BTL_SET_POS_LOCK(true, shawn, LOCK_TYPE_FIELDER);
	CMND_BTL_SET_POS_LOCK(true, hurley, LOCK_TYPE_FIELDER);
	CMND_BTL_SET_POS_LOCK(true, jack, LOCK_TYPE_FIELDER);

	// Take raimon uniform
    CMND_BTL_CHANGE_UNIFORM(0, darren, 219, 0, 0, 219);
    CMND_BTL_CHANGE_UNIFORM(0, jack, 219, 0, 0, 219);
    CMND_BTL_CHANGE_UNIFORM(0, hurley, 219, 0, 0, 219);
    CMND_BTL_CHANGE_UNIFORM(0, scotty, 219, 0, 0, 219);
    CMND_BTL_CHANGE_UNIFORM(0, bobby, 219, 0, 0, 219);
    CMND_BTL_CHANGE_UNIFORM(0, tori, 219, 0, 0, 219);
    CMND_BTL_CHANGE_UNIFORM(0, mark, 219, 0, 0, 219);
    CMND_BTL_CHANGE_UNIFORM(0, jude, 219, 0, 0, 219);
    CMND_BTL_CHANGE_UNIFORM(0, erik, 219, 0, 0, 219);
    CMND_BTL_CHANGE_UNIFORM(0, axel, 219, 0, 0, 219);
    CMND_BTL_CHANGE_UNIFORM(0, shawn, 219, 0, 0, 219);
	CMND_BTL_CHANGE_UNIFORM(0, sue, 219, 0, 0, 219);
    CMND_BTL_CHANGE_UNIFORM(0, william, 219, 0, 0, 219);
    CMND_BTL_CHANGE_UNIFORM(0, eugene, 219, 0, 0, 219);

	CMND_BTL_SET_SHOES_AND_GLOVE(1, "ssa0402", "sga0402");
};

IsSecondHalfMatch <- function ()
{
	return CMND_GET_TEMP_BIT_FLAG(second_half_flag);
};

SetSecondHalfInvincible <- function ( _enable )
{
	foreach (player in darkEmperors)
		CMND_BTL_SET_FORCE_WIN(_enable, player);

	CMND_BTL_SET_FORCE_WIN(_enable, darren);
};

AddDarkEmperorsGoals <- function ()
{
	local raimonPoint = CMND_BTL_GET_POINT(0);
	local darkPoint = CMND_BTL_GET_POINT(1);
	local goalCount = raimonPoint + 2 - darkPoint;

	if (goalCount < 2)
		goalCount = 2;

	local scorers = [];
	local minutes = [];

	for (local i = 0; i < goalCount - 2; i++)
	{
		scorers.append(randomScorers[CMND_RANDOM(randomScorers.len())]);
		minutes.append(25 + CMND_RANDOM(3));
	}

	minutes.sort();
	scorers.append(shadow);
	minutes.append(28);
	scorers.append(kevin);
	minutes.append(29);

	CMND_BTL_ADD_POINT([0, goalCount]);

	for (local i = 0; i < goalCount; i++)
		CMND_BTL_SET_POINT_HISTORY(1, 0, minutes[i], scorers[i]);
};

WriteFlagBits <- function ( _firstFlag, _bitCount, _value )
{
	for (local i = 0; i < _bitCount; i++)
		CMND_SET_TEMP_BIT_FLAG(_firstFlag + i, ((_value >> i) & 1) == 1);
};

RunRaimonComeback <- function ()
{
	step = STEP_DONE;

	CMND_BTL_SET_EVPARAM(62000005);
	suspend();

	// Dark Phoenix: Nathan scores
	local minute = CMND_BTL_GET_MATCH_TIME() / 60;
	CMND_BTL_ADD_POINT([0, 1]);
	CMND_BTL_SET_POINT_HISTORY(1, 1, minute, nathan);
	CMND_BTL_SAVE_HISTORY();

	// btl0320 goes on from this minute and this score
	WriteFlagBits(resume_minute_flag, 6, minute);
	WriteFlagBits(raimon_point_flag, 4, CMND_BTL_GET_POINT(0));
	WriteFlagBits(dark_point_flag, 4, CMND_BTL_GET_POINT(1));

	CMND_SET_TEMP_BIT_FLAG(second_half_flag, false);
	CMND_SET_TEMP_BIT_FLAG(mark_keeper_flag, true);
	CMND_BTL_RESET_FORCE_WIN();
	CMND_BTL_RESET_FORCE_LOSE();
	CMND_BTL_END_MATCH();
};

ScBtlResult <- function () 
{
	CMND_BTL_RESET_FORCE_WIN();
	CMND_BTL_RESET_FORCE_LOSE();

	// The story ended the match itself
	if (step == STEP_FIRST_HALF_END || step == STEP_DONE)
		return;

	// Raimon did not equalise before the end of the match
	CMND_SET_TEMP_BIT_FLAG(second_half_flag, false);
	CMND_SET_TEMP_BIT_FLAG(win_flag, CMND_BTL_GET_RESULT());
};

CallMatchBeginMatch <- function () 
{
	if (IsSecondHalfMatch())
	{
		step = STEP_SECOND_HALF;
		CMND_BTL_LOAD_HISTORY();
		CMND_BTL_SET_POINT([CMND_BTL_GET_POINT(0), CMND_BTL_GET_POINT(1)], true);
		CMND_BTL_SET_MATCH_PHASE(1, 0);
		SetSecondHalfInvincible(true);
	}
	else
	{
		step = STEP_FIRST_HALF;
	}

	CMND_BTL_SET_TIMER(pollTimer, pollDuration);
};

CallMatchKickoffFirst <- function () 
{ 

};

CallMatchEndResultFirst <- function () 
{ 

};

CallMatchEndHalf <- function ( teamWin, id0, id1 ) 
{ 
	if (step != STEP_FIRST_HALF_END)
		return;

	CMND_BTL_SAVE_HISTORY();
	CMND_SET_TEMP_BIT_FLAG(halftime_flag, true);
	CMND_BTL_END_MATCH();
};

CallMatchKickoffSecond <- function () 
{ 

};

CallMatchEndMatch <- function ( teamWin, id0, id1 ) 
{ 

};

CallMatchTimer <- function ( _timer )
{
	if (_timer != CMND_GET_HASH(pollTimer))
		return;

	local time = CMND_BTL_GET_MATCH_TIME();

	// 25:00 (first half)
	if (step == STEP_FIRST_HALF)
	{
		if (time < 25 * 60)
		{
			CMND_BTL_SET_TIMER(pollTimer, pollDuration);
			return;
		}

		CMND_BTL_SET_EVPARAM(62000002);
		suspend();
		AddDarkEmperorsGoals();
		CMND_BTL_SET_MATCH_RESTART(0);
		CMND_BTL_SET_MATCH_PHASE(0, 35 * 60);
		step = STEP_FIRST_HALF_END;
		return;
	}

	// 5:00 (second half)
	if (step == STEP_SECOND_HALF)
	{
		if (time < 5 * 60)
		{
			CMND_BTL_SET_TIMER(pollTimer, pollDuration);
			return;
		}

		SetSecondHalfInvincible(false);
		CMND_BTL_RESET_FORCE_WIN();
		CMND_BTL_SET_EVPARAM(62000004);
		suspend();
		CMND_BTL_ADD_POINT([1, 0]);
		CMND_BTL_SET_POINT_HISTORY(0, 1, 5, shawn);
		CMND_BTL_SAVE_HISTORY();
		CMND_BTL_SET_MATCH_RESTART(1);
		CMND_BTL_SET_MATCH_PHASE(1, 6 * 60);
		step = STEP_WAIT_RAIMON;
		CMND_BTL_SET_TIMER(pollTimer, pollDuration);
		return;
	}

	// Raimon equalises
	if (step == STEP_WAIT_RAIMON)
	{
		if (CMND_BTL_GET_POINT(0) < CMND_BTL_GET_POINT(1))
		{
			CMND_BTL_SET_TIMER(pollTimer, pollDuration);
			return;
		}

		RunRaimonComeback();
	}
};
