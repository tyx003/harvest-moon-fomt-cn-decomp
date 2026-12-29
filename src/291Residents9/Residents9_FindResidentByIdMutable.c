#include "prelude.h"
#undef EC

void *func_080A043C(void*);
/* Return the NPC's roster entry, or NULL if the ID is invalid or absent. */
void *func_080A00E8(u8 *roster, u32 npcId)
{
    switch (npcId) {
    default: return 0;
    case 35: return func_080A043C(roster);
    case 1: return roster+112;
    case 2: return roster+132;
    case 3: return roster+152;
    case 4: return roster+176;
    case 5: return roster+196;
    case 6: return roster+216;
    case 7: return roster+240;
    case 8: return roster+260;
    case 9: return roster+280;
    case 10: return roster+300;
    case 11: return roster+320;
    case 12: return roster+340;
    case 13: return roster+364;
    case 14: return roster+384;
    case 15: return roster+404;
    case 16: return roster+424;
    case 17: return roster+444;
    case 18: return roster+464;
    case 19: return roster+484;
    case 20: return roster+508;
    case 21: return roster+528;
    case 22: return roster+552;
    case 23: return roster+572;
    case 24: return roster+592;
    case 25: return roster+612;
    case 26: return roster+636;
    case 27: return roster+656;
    case 28: return roster+680;
    case 29: return roster+700;
    case 30: return roster+720;
    case 31: return roster+740;
    case 32: return roster+764;
    case 33: return roster+784;
    case 34: return roster+808;

    case 36: return roster+828;
    case 37: return roster+864;
    case 38: return roster+900;
    case 39: return roster+936;
    case 40: return roster+972;
    case 41: return roster+1008;
    case 42: return roster+1044;
    }
}
