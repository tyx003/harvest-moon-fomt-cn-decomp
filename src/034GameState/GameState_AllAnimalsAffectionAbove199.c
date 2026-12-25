/* HMcn semantic names: generated ABI aliases */
#define GameState_AllAnimalsAffectionAbove199 func_08010E48
#include "prelude.h"
/* ABI: D_0800CE54 is an absolute/C++/asm alias; keep the original implicit-int call ABI. */
extern i32 D_0800CE54();
/* ABI: D_0800CEF0 is an absolute/C++/asm alias; keep the original implicit-int call ABI. */
extern i32 D_0800CEF0();

u32 D_0809AC60(void *object);
void *D_08009B08(u8 *object);
i32 CoopGetChickenConst(u8 *object, u32 index);
u32 GetCapacity__C4Coop(u8 *object);
i32 D_0800CF18(u8 *object, u32 index);

i32 GameState_AllAnimalsAffectionAbove199(u8 *arg0) {
    i32 result = 1;
    u32 i;
    void *q;

    if (D_0809AC60(arg0 + 0x1C70) <= 0xC7) {
        result = 0;
    }
    q = D_08009B08(arg0 + 0x14);
    if (q != 0) {
        if (D_0809AC60(q) <= 0xC7) {
            result = 0;
        }
    }
    i = 0;
    while (i < GetCapacity__C4Coop(arg0 + 0x410)) {
        q = (void *)CoopGetChickenConst(arg0 + 0x410, i);
        if (q != 0) {
            if (D_0809AC60(q) <= 0xC7) {
                result = 0;
            }
        }
        i++;
    }
    i = 0;
    while (i < D_0800CE54(arg0 + 0x5F0)) {
        q = (void *)D_0800CEF0(arg0 + 0x5F0, i);
        if (q == 0) {
            q = (void *)D_0800CF18(arg0 + 0x5F0, i);
        }
        if (q != 0) {
            if (D_0809AC60(q) <= 0xC7) {
                result = 0;
            }
        }
        i++;
    }
    return result;
}
