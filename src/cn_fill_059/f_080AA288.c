#include "prelude.h"
#undef EC

i32 GetSeason(i32);
void func_0809BF48(void *, i32, i32, i32);
void func_080A5610(void *, i32, i32, i32);
extern u32 D_080E6868[];
i32 func_080A40E4(void *, i32, i32, i32, i32);
i32 sub_0805E838(void *, i32, i32, i32);

void func_080AA288(void *p, i32 a) {
    i32 v[3];
    i32 r;
    u8 *f = (u8 *)p + 0x94;
    r = GetSeason(*(i32 *)f + 0x10);
    func_0809BF48(v, *(i32 *)f + 0x34D8, a, r == 3);
    func_080A5610(p, v[0], v[1], v[2]);
    *(u8 *)((u8 *)p + 0x29) = 1;
}

typedef struct { u8 b; } B8;

void *func_080A43D8(void *p, i32 a1, i32 a2, i32 a3, i32 a4, i32 a5, i32 a6, B8 a7);
