/* HMcn semantic names: generated ABI aliases */
#define DmaTransfer_FillMemoryDma3 func_08008EC0
#include "prelude.h"
#undef EC

i32 func_080A40D0(i32);
i32 func_080D07E4(i32, i32);
i32 DmaTransfer_FillMemoryDma3(i32, i32, i32);
void *func_080A5324(void *, void *, i32, i32);
i32 func_080A4178(void *, i32, i32, i32);
i32 sub_0805E838(void *, i32, i32, i32);

typedef struct { u8 pad[0xC]; i32 slots[4]; } TS5;
typedef struct { u8 pad[0x20]; u16 a; u16 b; } TB5;

void func_080A56F8(void *p) {
    u8 *t;
    u8 *q;
    u32 i;
    t = (u8 *)func_080A40D0(*(i32 *)((u8 *)p + 4));
    i = 0;
    q = (u8 *)p + 0x10;
    while (i <= 2) {
        if (((TS5 *)t)->slots[i] != 0) {
            func_080D07E4(((TS5 *)t)->slots[i], *(i32 *)q);
        } else {
            DmaTransfer_FillMemoryDma3(0x03FF03FF, *(i32 *)q, ((TB5 *)t)->a * (((TB5 *)t)->b << 1));
        }
        q += 4;
        i++;
    }
    *(u8 *)((u8 *)p + 0x29) = 1;
}

typedef struct { i16 x, y; } Pair;
typedef struct { Pair a; Pair b; } Res2;

void func_080A5398(void *p, i32 a1, i32 a2);

typedef struct { u8 pad[0x3C]; u8 f1; u8 f2; u8 f3; } TA4;

void *func_080A4438(void *p, i32 a1, i32 a2, i32 a3, i32 a4, i32 a5, u8 a6);
