#include "prelude.h"
#undef EC

void func_080B2F10(u8 *p);

i32 func_080087D0(void *);
i16 *func_08008920();
i32 func_08008B74(void *, i32);
i32 func_080AF24C(void *);

void func_080B1768(u8 *p) {
    volatile i16 temp;
    i16 *q;
    i32 count = 0;
    q = func_08008920();
    temp = 0x1640;
    *q = 0x1640;
    func_080AF24C(p);
    func_08008B74(p + 0x814, 0xBB);
    if (*(i32 *)(p + 0x838) == 2) {
        do {
            func_080087D0(p);
            func_080AF24C(p);
            count++;
            if (count > 120) {
                *(i32 *)(p + 0x838) = 3;
            }
        } while (*(i32 *)(p + 0x838) == 2);
    }
}

void func_080B03A4(u8 *p);
