/* HMcn semantic names: generated ABI aliases */
#define ClockAndDaylight_ClassifyHour func_0801A654
#include "prelude.h"

i32 ClockAndDaylight_ClassifyHour(i32 arg0, u32 arg1) {
    if (arg1 <= 5) {
        return 3;
    }
    if (arg1 <= 11) {
        return 0;
    }
    if (arg1 > 17) {
        return 2;
    }
    return 1;
}
