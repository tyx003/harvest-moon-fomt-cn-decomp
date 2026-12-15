#include "prelude.h"
#undef EC

i32 func_080088D4(void *);
void func_08008B74(void *, i32);

void func_080C06D0(void *arg0) {
    i32 *field;
    i32 r;
    if (!(func_080088D4(arg0) & 8)) {
        return;
    }
    func_08008B74((u8 *)arg0 + 0x584, 0xB8);
    field = (i32 *)((u8 *)arg0 + 0x5A4);
    switch (*field) {
    case 0:
        r = 2;
        goto commons;
    case 1:
        *field = 3;
        *(u16 *)((u8 *)*(void **)((u8 *)arg0 + 0x4D8) + 0x10) = 0;
        return;
    case 3:
        *field = 1;
        *(u16 *)((u8 *)*(void **)((u8 *)arg0 + 0x4D8) + 0x10) = (u16)(*field << 8);
        return;
    case 2:
        r = 0;
    commons:
        *field = r;
        return;
    }
}
