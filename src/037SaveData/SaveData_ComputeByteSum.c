/* HMcn semantic names: generated ABI aliases */
#define SaveData_ComputeByteSum func_08011568
#include "prelude.h"

i32 SaveData_ComputeByteSum(u8 *arg0, i32 arg1) {
    i32 sum = 0;
    if (arg0 && arg1) {
        u8 *p = arg0;
        do {
            sum += *p;
            p++;
        } while (--arg1);
    }
    return sum;
}
