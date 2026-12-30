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

raimon <- [darren, jack, hurley, scotty, bobby, tori, mark, jude, erik, axel, shawn, sue, william, eugene];

// Dark Emperors back to normal (ts0320)
feldt <- "para_cp0688";
malcom <- "para_cp2038";
sam <- "para_cp1708";
jim <- "para_cp1704";
tod <- "para_cp1705";
steve <- "para_cp1706";
tim <- "para_cp1707";
max <- "para_cp1709";
shadow <- "para_cp1730";
nathan <- "para_cp2048";
kevin <- "para_cp1711";

RAIMON_LEVEL <- 42;

// Temp flags shared with mr24b01 and the events 620000XX
meet_dark_flag <- 12;
raimon_path_flag <- 14;
win_flag <- 15;
halftime_flag <- 30;
second_half_flag <- 31;
mark_keeper_flag <- 34;
freed_flag <- 36;
freed_draw_flag <- 37;
resume_minute_flag <- 40; // 6 bits: 40 to 45
raimon_point_flag <- 46; // 4 bits: 46 to 49
dark_point_flag <- 50; // 4 bits: 50 to 53

// Global flags: 1402 = no fighting spirit, 1413 = no special tactics
SPIRIT_LOCK_FLAG <- 1402;
TACTICS_LOCK_FLAG <- 1413;

// Match steps
STEP_PLAY <- 0;
STEP_DONE <- 1;

step <- STEP_PLAY;
pollTimer <- "timer";
pollDuration <- 20;

// Talents nobody uses here: they fill the free slots and are then locked
fillerMoves <- ["whp0024", "whp0028", "whp0040", "whp0025"];

// Dark Emperors movesets: [player, [[move, level], ...]]
darkMovesets <- [
	[feldt, [["whp0021", 1], ["whk0026", 1], ["whk0071", 1], ["whd0007", 1]]],
	[malcom, [["who0034", 1], ["whd0050", 1], ["whs0135", 1]]],
	[sam, [["whp0008", 1], ["whp0017", 1], ["who0041", 1]]],
	[jim, [["whp0020", 1], ["whd0072", 1]]],
	[tod, [["whp0026", 1], ["whs0056", 1]]],
	[steve, [["who0029", 1], ["whd0073", 1], ["whp0013", 1]]],
	[tim, [["whd0071", 1], ["whp0022", 1]]],
	[max, [["who0002", 1], ["who0072", 1], ["whp0005", 1]]],
	[shadow, [["whs0099", 1], ["whd0072", 1], ["who0073", 1]]],
	[nathan, [["who0003", 2], ["whd0071", 1], ["whs0137", 1]]],
	[kevin, [["whs0092", 1], ["whs0132", 1], ["whs0134", 2]]]
];

OPEN_CPU_BTL_FLAG <- function ( _flag )
{
    CMND_SET_GLOBAL_BIT_FLAG(_flag, 1);

    for( local i = 1650; i <= 1678; i++ )
    {
        if (!CMND_GET_GLOBAL_BIT_FLAG(i)) return;
    }

    CMND_SET_GLOBAL_BIT_FLAG(1679, 1);
};

ReadFlagBits <- function ( _firstFlag, _bitCount )
{
	local value = 0;

	for (local i = 0; i < _bitCount; i++)
	{
		if (CMND_GET_TEMP_BIT_FLAG(_firstFlag + i))
			value = value | (1 << i);
	}

	return value;
};

InitBtl <- function ()
{
	// Set Raimon II for user team
	CMND_BTL_SET_SHOES_AND_GLOVE(0, "ssa0219", "sga0219");
	CMND_BTL_SET_FORMATIONID(0, "ifa0007");
	CMND_SET_DIRECTOR("iim0000");

	// Dark Emperors

	// Mark is in goal, Darren takes his place on the pitch
    CMND_BTL_CLEAR_PLAYERS_FROM_TEAM(0);
    CMND_BTL_ADD_MEMBER(0, mark, RAIMON_LEVEL, 1);
    CMND_BTL_ADD_MEMBER(0, darren, RAIMON_LEVEL, 15);
    CMND_BTL_ADD_MEMBER(0, jack, RAIMON_LEVEL, 3);
    CMND_BTL_ADD_MEMBER(0, hurley, RAIMON_LEVEL, 4);
    CMND_BTL_ADD_MEMBER(0, scotty, RAIMON_LEVEL, 6);
    CMND_BTL_ADD_MEMBER(0, bobby, RAIMON_LEVEL, 13);
    CMND_BTL_ADD_MEMBER(0, tori, RAIMON_LEVEL, 8);
    CMND_BTL_ADD_MEMBER(0, jude, RAIMON_LEVEL, 14);
    CMND_BTL_ADD_MEMBER(0, erik, RAIMON_LEVEL, 16);
    CMND_BTL_ADD_MEMBER(0, axel, RAIMON_LEVEL, 10);
    CMND_BTL_ADD_MEMBER(0, shawn, RAIMON_LEVEL, 9);
	CMND_BTL_ADD_MEMBER(0, sue, RAIMON_LEVEL, 7);
    CMND_BTL_ADD_MEMBER(0, william, RAIMON_LEVEL, 12);
    CMND_BTL_ADD_MEMBER(0, eugene, RAIMON_LEVEL, 76);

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

	// Dark Emperors: their moves, then filler talents up to 6 slots
	foreach (moveset in darkMovesets)
	{
		local player = moveset[0];
		local moves = moveset[1];

		for (local i = 0; i < 6; i++)
		{
			if (i < moves.len())
				BtlSetSpecialMove(1, player, i, CMND_GET_HASH(moves[i][0]), moves[i][1]);
			else
				BtlSetSpecialMove(1, player, i, CMND_GET_HASH(fillerMoves[i - moves.len()]), 1);
		}
	}
};

BtlSetting <- function ()
{
	CMND_BTL_REMOVE_COACH(0);
    CMND_BTL_SET_EMBLEM(0, "emb1016");
	CMND_BTL_SET_TEAM_LEVEL(0, RAIMON_LEVEL);

	// Remove extra slot
	CMND_BTL_FORGET_SKILL(0, axel, "whp0040", false);
	CMND_BTL_FORGET_SKILL(0, axel, "whp0024", false);
	CMND_BTL_FORGET_SKILL(0, jude, "whp0040", false);
	CMND_BTL_FORGET_SKILL(0, jude, "whp0024", false);
	CMND_BTL_FORGET_SKILL(0, william, "whp0040", false);
	CMND_BTL_FORGET_SKILL(0, eugene, "whp0040", false);

	foreach (moveset in darkMovesets)
	{
		for (local i = moveset[1].len(); i < 6; i++)
			CMND_BTL_FORGET_SKILL(1, moveset[0], fillerMoves[i - moveset[1].len()], false);
	}

	// The freed Dark Emperors have no fighting spirit
	foreach (moveset in darkMovesets)
		BtlRemoveAvatar(1, moveset[0]);

	// No fighting spirit and no special tactics for the user team
	CMND_SET_GLOBAL_BIT_FLAG(SPIRIT_LOCK_FLAG, 1);
	CMND_SET_GLOBAL_BIT_FLAG(TACTICS_LOCK_FLAG, 1);

	// Raimon kicks off
	CMND_BTL_SET_RESTART_BALL(0);

	CMND_SET_TEMP_BIT_FLAG(freed_flag, true);
	CMND_SET_TEMP_BIT_FLAG(freed_draw_flag, false);

	// Mark is the only locked player, in goal
	CMND_BTL_SET_POS_LOCK(true, mark, LOCK_TYPE_KEEPER);

	// Take raimon uniform
	foreach (player in raimon)
		CMND_BTL_CHANGE_UNIFORM(0, player, 219, 0, 0, 219);

	CMND_BTL_SET_SHOES_AND_GLOVE(1, "ssa0402", "sga0402");
};

ScBtlResult <- function ()
{
	CMND_BTL_RESET_FORCE_WIN();
	CMND_BTL_RESET_FORCE_LOSE();

	// Raimon equalised: the story ended the match itself
	if (step == STEP_DONE)
		return;

	CMND_SET_TEMP_BIT_FLAG(freed_draw_flag, false);
};

CallMatchBeginMatch <- function ()
{
	// The second half goes on where ev62000005 stopped it
	// (no LOAD_HISTORY: its scorers are the Dark Emperors of ts0318, not in this team)
	local minute = ReadFlagBits(resume_minute_flag, 6);
	CMND_BTL_SET_POINT([ReadFlagBits(raimon_point_flag, 4), ReadFlagBits(dark_point_flag, 4)], true);
	CMND_BTL_SET_POINT_HISTORY(1, 0, 28, shadow);
	CMND_BTL_SET_POINT_HISTORY(1, 0, 29, kevin);
	CMND_BTL_SET_POINT_HISTORY(0, 1, 5, shawn);
	CMND_BTL_SET_POINT_HISTORY(1, 1, minute, nathan);
	CMND_BTL_SET_MATCH_PHASE(1, minute * 60);
	step = STEP_PLAY;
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

};

CallMatchKickoffSecond <- function ()
{

};

CallMatchEndMatch <- function ( teamWin, id0, id1 )
{

};

CallMatchTimer <- function ( _timer )
{
	if (_timer != CMND_GET_HASH(pollTimer) || step != STEP_PLAY)
		return;

	// Raimon equalises
	if (CMND_BTL_GET_POINT(0) < CMND_BTL_GET_POINT(1))
	{
		CMND_BTL_SET_TIMER(pollTimer, pollDuration);
		return;
	}

	step = STEP_DONE;

	// Black screen before leaving the match, or the map shows up blue
	CMND_BTL_SET_EVPARAM(62000008);
	suspend();

	CMND_SET_TEMP_BIT_FLAG(freed_draw_flag, true);
	CMND_BTL_RESET_FORCE_WIN();
	CMND_BTL_RESET_FORCE_LOSE();
	CMND_BTL_END_MATCH();
};
