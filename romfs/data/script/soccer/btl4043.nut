rogers <- "para_cp0081";
chewback <- "para_cp0082";
cylon <- "para_cp0083";
obrien <- "para_cp0084";
adarma <- "para_cp0085";
riker <- "para_cp0086";
dalekman <- "para_cp0087";
skywalk <- "para_cp0088";
kyrk <- "para_cp0089";
torchwood <- "para_cp0090";
janeway <- "para_cp0091";
sheridan <- "para_cp0092";
peon <- "para_cp0093";
binks <- "para_cp0094";
rissian <- "para_cp0095";
affett <- "para_cp0096";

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

	// rogers
    BtlSetSpecialMove(1, rogers, 0, CMND_GET_HASH("whk0005a"), 5);
    BtlSetSpecialMove(1, rogers, 1, CMND_GET_HASH("whk0011a"), 5);
    BtlSetSpecialMove(1, rogers, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, rogers, 3, CMND_GET_HASH("whp0032"), 1);

    // chewback
    BtlSetSpecialMove(1, chewback, 0, CMND_GET_HASH("whd0016a"), 4);
    BtlSetSpecialMove(1, chewback, 1, CMND_GET_HASH("whd0020a"), 5);
    BtlSetSpecialMove(1, chewback, 2, CMND_GET_HASH("who0007a"), 4);
    BtlSetSpecialMove(1, chewback, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, chewback, 4, CMND_GET_HASH("whp0029"), 1);

    // cylon
    BtlSetSpecialMove(1, cylon, 0, CMND_GET_HASH("whd0015a"), 5);
    BtlSetSpecialMove(1, cylon, 1, CMND_GET_HASH("whd0043a"), 5);
    BtlSetSpecialMove(1, cylon, 2, CMND_GET_HASH("who0007a"), 4);
    BtlSetSpecialMove(1, cylon, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, cylon, 4, CMND_GET_HASH("whp0029"), 1);

    // obrien
    BtlSetSpecialMove(1, obrien, 0, CMND_GET_HASH("whd0040a"), 4);
    BtlSetSpecialMove(1, obrien, 1, CMND_GET_HASH("whd0034a"), 5);
    BtlSetSpecialMove(1, obrien, 2, CMND_GET_HASH("who0007a"), 4);
    BtlSetSpecialMove(1, obrien, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, obrien, 4, CMND_GET_HASH("whp0029"), 1);

    // adarma
    BtlSetSpecialMove(1, adarma, 0, CMND_GET_HASH("who0007a"), 4);
    BtlSetSpecialMove(1, adarma, 1, CMND_GET_HASH("whd0014a"), 5);
    BtlSetSpecialMove(1, adarma, 2, CMND_GET_HASH("whs0010a"), 4);
    BtlSetSpecialMove(1, adarma, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, adarma, 4, CMND_GET_HASH("whp0029"), 1);

    // riker
    BtlSetSpecialMove(1, riker, 0, CMND_GET_HASH("who0064a"), 5);
    BtlSetSpecialMove(1, riker, 1, CMND_GET_HASH("who0007a"), 4);
    BtlSetSpecialMove(1, riker, 2, CMND_GET_HASH("whd0009a"), 5);
    BtlSetSpecialMove(1, riker, 3, CMND_GET_HASH("whs0039a"), 5);
    BtlSetSpecialMove(1, riker, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, riker, 5, CMND_GET_HASH("whp0029"), 1);

    // dalekman
    BtlSetSpecialMove(1, dalekman, 0, CMND_GET_HASH("who0018a"), 4);
    BtlSetSpecialMove(1, dalekman, 1, CMND_GET_HASH("who0007a"), 4);
    BtlSetSpecialMove(1, dalekman, 2, CMND_GET_HASH("whd0012a"), 5);
    BtlSetSpecialMove(1, dalekman, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, dalekman, 4, CMND_GET_HASH("whp0029"), 1);

    // skywalk
    BtlSetSpecialMove(1, skywalk, 0, CMND_GET_HASH("who0007a"), 4);
    BtlSetSpecialMove(1, skywalk, 1, CMND_GET_HASH("who0046a"), 5);
    BtlSetSpecialMove(1, skywalk, 2, CMND_GET_HASH("whd0014a"), 5);
    BtlSetSpecialMove(1, skywalk, 3, CMND_GET_HASH("whs0010a"), 4);
    BtlSetSpecialMove(1, skywalk, 4, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, skywalk, 5, CMND_GET_HASH("whp0034"), 1);

    // kyrk
    BtlSetSpecialMove(1, kyrk, 0, CMND_GET_HASH("whs0010a"), 4);
    BtlSetSpecialMove(1, kyrk, 1, CMND_GET_HASH("whs0115a"), 5);
    BtlSetSpecialMove(1, kyrk, 2, CMND_GET_HASH("who0007a"), 4);
    BtlSetSpecialMove(1, kyrk, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, kyrk, 4, CMND_GET_HASH("whp0032"), 1);

    // torchwood
    BtlSetSpecialMove(1, torchwood, 0, CMND_GET_HASH("whs0010a"), 4);
    BtlSetSpecialMove(1, torchwood, 1, CMND_GET_HASH("whs0097a"), 4);
    BtlSetSpecialMove(1, torchwood, 2, CMND_GET_HASH("who0007a"), 4);
    BtlSetSpecialMove(1, torchwood, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, torchwood, 4, CMND_GET_HASH("whp0034"), 1);

    // janeway
    BtlSetSpecialMove(1, janeway, 0, CMND_GET_HASH("whs0010a"), 4);
    BtlSetSpecialMove(1, janeway, 1, CMND_GET_HASH("who0007a"), 4);
    BtlSetSpecialMove(1, janeway, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, janeway, 3, CMND_GET_HASH("whp0034"), 1);

    // sheridan
    BtlSetSpecialMove(1, sheridan, 0, CMND_GET_HASH("whk0005a"), 5);
    BtlSetSpecialMove(1, sheridan, 1, CMND_GET_HASH("whk0011a"), 5);
    BtlSetSpecialMove(1, sheridan, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, sheridan, 3, CMND_GET_HASH("whp0029"), 1);

    // peon
    BtlSetSpecialMove(1, peon, 0, CMND_GET_HASH("whd0014a"), 4);
    BtlSetSpecialMove(1, peon, 1, CMND_GET_HASH("whd0020a"), 5);
    BtlSetSpecialMove(1, peon, 2, CMND_GET_HASH("who0007a"), 4);
    BtlSetSpecialMove(1, peon, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, peon, 4, CMND_GET_HASH("whp0029"), 1);

    // binks
    BtlSetSpecialMove(1, binks, 0, CMND_GET_HASH("whd0015a"), 5);
    BtlSetSpecialMove(1, binks, 1, CMND_GET_HASH("whd0043a"), 5);
    BtlSetSpecialMove(1, binks, 2, CMND_GET_HASH("who0007a"), 4);
    BtlSetSpecialMove(1, binks, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, binks, 4, CMND_GET_HASH("whp0029"), 1);

    // rissian
    BtlSetSpecialMove(1, rissian, 0, CMND_GET_HASH("who0018a"), 4);
    BtlSetSpecialMove(1, rissian, 1, CMND_GET_HASH("who0007a"), 4);
    BtlSetSpecialMove(1, rissian, 2, CMND_GET_HASH("whd0012a"), 5);
    BtlSetSpecialMove(1, rissian, 3, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, rissian, 4, CMND_GET_HASH("whp0029"), 1);

    // affett
    BtlSetSpecialMove(1, affett, 0, CMND_GET_HASH("whs0010a"), 4);
    BtlSetSpecialMove(1, affett, 1, CMND_GET_HASH("who0007a"), 4);
    BtlSetSpecialMove(1, affett, 2, CMND_GET_HASH("whp0021"), 1);
    BtlSetSpecialMove(1, affett, 3, CMND_GET_HASH("whp0034"), 1);

};

BtlSetting <- function () {

    GiveChronoStonesGalaxyUniform(0);
    if (CMND_GET_GLOBAL_BIT_FLAG(1750)) {
		SwapUniform(0);
	}
	GiveSpecialUniformToPlayer(0);

    BtlSetAvatarLevel(1, riker, 6);
    BtlSetAvatar(1, rogers, CMND_GET_HASH("ck0043"), 6);
    BtlSetAvatar(1, kyrk, CMND_GET_HASH("ck0045"), 6);
    BtlSetAvatar(1, skywalk, CMND_GET_HASH("ck0091"), 6);

    CMND_TRAIN_RIVAL_PLAYER(rogers, [90, 40, 40, 50, 36, 46, 110, 64], ["Catch", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(chewback, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(cylon, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(obrien, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(adarma, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(riker, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(dalekman, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(skywalk, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(kyrk, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(torchwood, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(janeway, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);

    CMND_TRAIN_RIVAL_PLAYER(sheridan, [90, 40, 40, 50, 36, 46, 110, 64], ["Catch", "Dribble", "Speed", "Luck"]);
    CMND_TRAIN_RIVAL_PLAYER(peon, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(binks, [90, 40, 40, 50, 36, 46, 110, 64], ["Block", "Catch", "Dribble", "Speed"]);
    CMND_TRAIN_RIVAL_PLAYER(rissian, [90, 40, 40, 50, 36, 46, 110, 64], ["Dribble", "Block", "Speed", "Catch"]);
    CMND_TRAIN_RIVAL_PLAYER(affett, [90, 40, 40, 50, 36, 46, 110, 64], ["Kick", "Dribble", "Speed", "Luck"]);
};

ScBtlResult <- function () {
    local isWin = 0;
    isWin = CMND_BTL_GET_RESULT();
    if (isWin) { } else { }
};

CallMatchBeginMatch <- function () {

    CMND_BTL_SET_DISABLE_AVATER(riker, true);

};

CallMatchKickoffFirst <- function () { };

CallMatchEndResultFirst <- function () { };

CallMatchEndHalf <- function ( teamWin, id0, id1 ) { };

CallMatchKickoffSecond <- function () {

    CMND_BTL_SET_DISABLE_AVATER(riker, false);

 };

CallMatchEndMatch <- function ( teamWin, id0, id1 ) { };
