#include "cn_tables.h"

const struct IdleAnimationEntry gIdleAnimations[4] SECTION(".cn_idle") = {
    {50, 0, 12},
    {20, 0,  8},
    {20, 0,  4},
    {10, 0,  0},
};

// Four physical pairs before the next symbol. Only the first three are
// selected by the random-index path in func_08039ED8.
const struct CoordinatePair gCoordinateTable[4] SECTION(".cn_coords") = {
    {180, 428},
    {164, 652},
    {420, 668},
    {252, 628},
};
