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

raimon <- [darren, jack, hurley, scotty, bobby, tori, mark, jude, erik, axel, shawn, sue, william, eugene];

DARK_LEVEL <- 42;
RAIMON_LEVEL <- 39;

// Temp flags shared with mr24b01 and the events 620000XX
meet_dark_flag <- 12;
dark_path_flag <- 13;
win_flag <- 15;
halftime_flag <- 30;
second_half_flag <- 31;

// Global flags: 1402 = no fighting spirit, 1413 = no special tactics
SPIRIT_LOCK_FLAG <- 1402;
TACTICS_LOCK_FLAG <- 1413;

// Match steps
STEP_FIRST_HALF <- 0;
STEP_DONE <- 1;

step <- STEP_FIRST_HALF;
pollTimer <- "timer";
pollDuration <- 20;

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
	// Dark Emperors for user team
	CMND_BTL_SET_FORMATIONID(0, "ifa0002");
	CMND_SET_DIRECTOR("iim0000");

	// Raimon II
	CMND_BTL_SET_SHOES_AND_GLOVE(1, "ssa0219", "sga0219");

	CMND_BTL_CLEAR_PLAYERS_FROM_TEAM(0);
	CMND_BTL_ADD_MEMBER(0, feldt, DARK_LEVEL, 1);
	CMND_BTL_ADD_MEMBER(0, malcom, DARK_LEVEL, 2);
	CMND_BTL_ADD_MEMBER(0, sam, DARK_LEVEL, 8);
	CMND_BTL_ADD_MEMBER(0, jim, DARK_LEVEL, 4);
	CMND_BTL_ADD_MEMBER(0, tod, DARK_LEVEL, 5);
	CMND_BTL_ADD_MEMBER(0, steve, DARK_LEVEL, 6);
	CMND_BTL_ADD_MEMBER(0, tim, DARK_LEVEL, 7);
	CMND_BTL_ADD_MEMBER(0, max, DARK_LEVEL, 9);
	CMND_BTL_ADD_MEMBER(0, shadow, DARK_LEVEL, 3);
	CMND_BTL_ADD_MEMBER(0, nathan, DARK_LEVEL, 10);
	CMND_BTL_ADD_MEMBER(0, kevin, DARK_LEVEL, 11);

	// darren
    BtlSetSpecialMove(1, darren, 0, CMND_GET_HASH("whk0065"), 2);
    BtlSetSpecialMove(1, darren, 1, CMND_GET_HASH("who0034"), 1);
    BtlSetSpecialMove(1, darren, 2, CMND_GET_HASH("whk0064"), 2);
    BtlSetSpecialMove(1, darren, 3, CMND_GET_HASH("whk0028"), 4);

	// jack
    BtlSetSpecialMove(1, jack, 0, CMND_GET_HASH("whd0001"), 1);
    BtlSetSpecialMove(1, jack, 1, CMND_GET_HASH("whp0011"), 4);
    BtlSetSpecialMove(1, jack, 2, CMND_GET_HASH("who0038"), 1);

	// hurley
    BtlSetSpecialMove(1, hurley, 0, CMND_GET_HASH("whp0027"), 1);
    BtlSetSpecialMove(1, hurley, 1, CMND_GET_HASH("whs0145"), 1);
    BtlSetSpecialMove(1, hurley, 2, CMND_GET_HASH("whd0050"), 1);

	// scotty
    BtlSetSpecialMove(1, scotty, 0, CMND_GET_HASH("whd0023"), 1);
    BtlSetSpecialMove(1, scotty, 1, CMND_GET_HASH("whp0023"), 1);
    BtlSetSpecialMove(1, scotty, 2, CMND_GET_HASH("who0034"), 1);
    BtlSetSpecialMove(1, scotty, 3, CMND_GET_HASH("whp0019"), 1);

	// bobby
    BtlSetSpecialMove(1, bobby, 0, CMND_GET_HASH("whd0033"), 1);
    BtlSetSpecialMove(1, bobby, 1, CMND_GET_HASH("whd0050"), 1);
    BtlSetSpecialMove(1, bobby, 2, CMND_GET_HASH("whp0011"), 1);

	// tori
    BtlSetSpecialMove(1, tori, 0, CMND_GET_HASH("whd0026"), 1);
    BtlSetSpecialMove(1, tori, 1, CMND_GET_HASH("whs0033"), 1);
    BtlSetSpecialMove(1, tori, 2, CMND_GET_HASH("whd0074"), 1);

	// mark
    BtlSetSpecialMove(1, mark, 0, CMND_GET_HASH("whk0012"), 2);
    BtlSetSpecialMove(1, mark, 1, CMND_GET_HASH("whk0063"), 2);
    BtlSetSpecialMove(1, mark, 2, CMND_GET_HASH("whk0069"), 2);
    BtlSetSpecialMove(1, mark, 3, CMND_GET_HASH("whs0144"), 1);
    BtlSetSpecialMove(1, mark, 4, CMND_GET_HASH("whs0146"), 1);

	// jude
    BtlSetSpecialMove(1, jude, 0, CMND_GET_HASH("who0002"), 1);
    BtlSetSpecialMove(1, jude, 1, CMND_GET_HASH("whs0005"), 1);
    BtlSetSpecialMove(1, jude, 2, CMND_GET_HASH("whs0065"), 1);
    BtlSetSpecialMove(1, jude, 3, CMND_GET_HASH("whs0147"), 1);
	BtlSetSpecialMove(1, jude, 4, CMND_GET_HASH("whp0040"), 1);
    BtlSetSpecialMove(1, jude, 5, CMND_GET_HASH("whp0024"), 1);

	// erik
    BtlSetSpecialMove(1, erik, 0, CMND_GET_HASH("whp0024"), 1);
    BtlSetSpecialMove(1, erik, 1, CMND_GET_HASH("who0002"), 1);
    BtlSetSpecialMove(1, erik, 2, CMND_GET_HASH("whd0075"), 1);

	// axel
    BtlSetSpecialMove(1, axel, 0, CMND_GET_HASH("whs0001"), 2);
    BtlSetSpecialMove(1, axel, 1, CMND_GET_HASH("whs0127"), 1);
    BtlSetSpecialMove(1, axel, 2, CMND_GET_HASH("whs0143"), 1);
    BtlSetSpecialMove(1, axel, 4, CMND_GET_HASH("whp0040"), 1);
    BtlSetSpecialMove(1, axel, 5, CMND_GET_HASH("whp0024"), 1);

	// shawn
    BtlSetSpecialMove(1, shawn, 0, CMND_GET_HASH("whs0002"), 1);
    BtlSetSpecialMove(1, shawn, 1, CMND_GET_HASH("whd0011"), 1);
    BtlSetSpecialMove(1, shawn, 2, CMND_GET_HASH("whs0043"), 1);
	BtlSetSpecialMove(1, shawn, 3, CMND_GET_HASH("whs0148"), 1);

	// Sue
    BtlSetSpecialMove(1, sue, 0, CMND_GET_HASH("whs0096"), 1);
    BtlSetSpecialMove(1, sue, 1, CMND_GET_HASH("whp0036"), 1);

	// william
    BtlSetSpecialMove(1, william, 0, CMND_GET_HASH("whp0023"), 1);
    BtlSetSpecialMove(1, william, 1, CMND_GET_HASH("who0008"), 1);
    BtlSetSpecialMove(1, william, 2, CMND_GET_HASH("whp0040"), 1);

	// eugene
    BtlSetSpecialMove(1, eugene, 0, CMND_GET_HASH("whs0098"), 1);
    BtlSetSpecialMove(1, eugene, 1, CMND_GET_HASH("whs0002"), 1);
    BtlSetSpecialMove(1, eugene, 2, CMND_GET_HASH("who0029"), 1);
    BtlSetSpecialMove(1, eugene, 3, CMND_GET_HASH("whp0040"), 5);

	// feldt
	BtlSetSpecialMove(0, feldt, 0, CMND_GET_HASH("whp0020"), 1);
    BtlSetSpecialMove(0, feldt, 1, CMND_GET_HASH("whk0072"), 1);
    BtlSetSpecialMove(0, feldt, 2, CMND_GET_HASH("whk0071"), 1);
    BtlSetSpecialMove(0, feldt, 3, CMND_GET_HASH("whk0026"), 1);

	// malcom
    BtlSetSpecialMove(0, malcom, 0, CMND_GET_HASH("whp0011"), 1);
    BtlSetSpecialMove(0, malcom, 1, CMND_GET_HASH("whd0050"), 1);
    BtlSetSpecialMove(0, malcom, 2, CMND_GET_HASH("whs0137"), 1);
    BtlSetSpecialMove(0, malcom, 3, CMND_GET_HASH("whp0040"), 1);	

	// sam
    BtlSetSpecialMove(0, sam, 0, CMND_GET_HASH("whp0038"), 1);
    BtlSetSpecialMove(0, sam, 1, CMND_GET_HASH("whs0135"), 1);
    BtlSetSpecialMove(0, sam, 2, CMND_GET_HASH("who0073"), 1);
    BtlSetSpecialMove(0, sam, 3, CMND_GET_HASH("whp0040"), 1);

	// jim
    BtlSetSpecialMove(0, jim, 0, CMND_GET_HASH("whp0011"), 1);
    BtlSetSpecialMove(0, jim, 1, CMND_GET_HASH("whd0072"), 1);
    BtlSetSpecialMove(0, jim, 2, CMND_GET_HASH("whd0019"), 1);	

	// tod
    BtlSetSpecialMove(0, tod, 0, CMND_GET_HASH("whp0029"), 1);
    BtlSetSpecialMove(0, tod, 1, CMND_GET_HASH("whs0056"), 1);
    BtlSetSpecialMove(0, tod, 2, CMND_GET_HASH("whs0137"), 1);
    BtlSetSpecialMove(0, tod, 3, CMND_GET_HASH("whp0040"), 1);

	// kevin
    BtlSetSpecialMove(0, kevin, 2, CMND_GET_HASH("whs0134"), 2);	
};

BtlSetting <- function ()
{
	foreach (player in darkEmperors)
		AddFpAndTp(0, player, 67, 50);

	CMND_BTL_REMOVE_COACH(0);
	CMND_BTL_SET_EMBLEM(0, "emb0318");
	CMND_BTL_SET_TEAM_LEVEL(0, DARK_LEVEL);
	CMND_BTL_SET_TEAM_LEVEL(1, RAIMON_LEVEL);

	// Set team name
	CMND_BTL_SET_TEAM_NAME(0, 318, "name_ts0318"); // Dark Emperor
	CMND_BTL_SET_TEAM_NAME(1, 319, "name_ts0319"); // Raimon II

	// Remove extra slot
	CMND_BTL_FORGET_SKILL(1, axel, "whp0040", false);
	CMND_BTL_FORGET_SKILL(1, axel, "whp0024", false);
	CMND_BTL_FORGET_SKILL(1, jude, "whp0040", false);
	CMND_BTL_FORGET_SKILL(1, jude, "whp0024", false);
	CMND_BTL_FORGET_SKILL(1, william, "whp0040", false);
	CMND_BTL_FORGET_SKILL(1, eugene, "whp0040", false);
	CMND_BTL_FORGET_SKILL(0, malcom, "whp0040", false);
	CMND_BTL_FORGET_SKILL(0, sam, "whp0040", false);
	CMND_BTL_FORGET_SKILL(0, tod, "whp0040", false);

	// Shadow and Kevin learn them at 10:00 (ev62000009)
	CMND_BTL_FORGET_SKILL(0, shadow, "whs0139", false); // Tempete noire
	CMND_BTL_FORGET_SKILL(0, kevin, "whs0133", false); // Tornade du dragon

	// No fighting spirit and no special tactics for the user team
	CMND_SET_GLOBAL_BIT_FLAG(SPIRIT_LOCK_FLAG, 1);
	CMND_SET_GLOBAL_BIT_FLAG(TACTICS_LOCK_FLAG, 1);

	// No fighting spirit for Raimon either
	foreach (player in raimon)
		BtlRemoveAvatar(1, player);

	// Dark Emperors path: ev62000001 must not run again when we come back to mr24b01
	CMND_SET_TEMP_BIT_FLAG(meet_dark_flag, false);
	CMND_SET_TEMP_BIT_FLAG(dark_path_flag, true);
	CMND_SET_TEMP_BIT_FLAG(halftime_flag, false);
	CMND_SET_TEMP_BIT_FLAG(second_half_flag, false);

	// Dark Emperors and Raimon uniforms
	foreach (player in darkEmperors)
		CMND_BTL_CHANGE_UNIFORM(0, player, 401, 0, 0, 402);

	foreach (player in raimon)
		CMND_BTL_CHANGE_UNIFORM(1, player, 219, 0, 0, 219);

	CMND_BTL_SET_SHOES_AND_GLOVE(0, "ssa0402", "sga0402");
};

LearnMove <- function ( _team, _player, _moveID, _level )
{
	local playerOffset = CMND_GET_BTL_PLAYER(_team, _player);
	local freeSlot = -1;

	// Same layout as BtlSetSpecialMove: 6 move IDs at +64, their levels at +88
	if (playerOffset)
	{
		for (local i = 0; i < 6 && freeSlot < 0; i++)
		{
			if (CMND_MEMORY_READ("i", playerOffset + 64 + i * 4) == 0)
				freeSlot = i;
		}
	}

	// LEARNING_SKILL writes the move in the first free slot with level 0, shown as a locked "????" move
	CMND_BTL_LEARNING_SKILL(_team, _player, _moveID, 0);

	// Write the move and its level ourselves in case LEARNING_SKILL left the team slot empty
	if (freeSlot >= 0)
		BtlSetSpecialMove(_team, _player, freeSlot, CMND_GET_HASH(_moveID), _level);
};

RestoreFpAndTp <- function ( _team, _player )
{
	local playerOffset = CMND_GET_BTL_PLAYER(_team, _player);

	if (!playerOffset)
		return;

	// Same layout as AddFpAndTp: current FP/TP at +0x66/+0x68, max at +0x6A/+0x6C
	CMND_MEMORY_WRITE("H", playerOffset + 0x66, CMND_MEMORY_READ("H", playerOffset + 0x6A));
	CMND_MEMORY_WRITE("H", playerOffset + 0x68, CMND_MEMORY_READ("H", playerOffset + 0x6C));
};

PutMarkInGoal <- function ()
{
	// Mark swaps places with Darren (position 1 = goalkeeper)
	CMND_BTL_CHANGR_MEMBER_POS(1, mark, 1);
};

ScBtlResult <- function ()
{
	CMND_BTL_RESET_FORCE_WIN();
	CMND_BTL_RESET_FORCE_LOSE();

	// A draw counts as a defeat
	CMND_SET_TEMP_BIT_FLAG(win_flag, CMND_BTL_GET_RESULT());
};

CallMatchBeginMatch <- function ()
{
	step = STEP_FIRST_HALF;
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
	PutMarkInGoal();
};

CallMatchKickoffSecond <- function ()
{
	PutMarkInGoal();
};

CallMatchEndMatch <- function ( teamWin, id0, id1 )
{

};

CallMatchTimer <- function ( _timer )
{
	if (_timer != CMND_GET_HASH(pollTimer) || step != STEP_FIRST_HALF)
		return;

	// 10:00
	if (CMND_BTL_GET_MATCH_TIME() < 10 * 60)
	{
		CMND_BTL_SET_TIMER(pollTimer, pollDuration);
		return;
	}

	step = STEP_DONE;
	CMND_BTL_SET_EVPARAM(62000009);
	suspend();
	LearnMove(0, shadow, "whs0139", 1);
	LearnMove(0, kevin, "whs0133", 1);

	// Shadow and Kevin are back in full shape
	RestoreFpAndTp(0, shadow);
	RestoreFpAndTp(0, kevin);
};
