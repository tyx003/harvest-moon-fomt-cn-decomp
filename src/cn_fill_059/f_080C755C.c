#include "prelude.h"
#undef EC

#define F(p,t,o) (*(t *)((u8 *)(p)+(o)))

extern u16 D_08107D8A[];
extern u8 D_08107D94[];
extern u8 D_08107D9E[];
extern u8 D_08107DBE[];

u16 func_080C755C(u8 *p) {
    return D_08107D8A[F(p, u32, 0x8BC)] + 0x54 * F(p, u32, 0x980);
}

u16 func_080BB2B4(u8 *p, i32 a, i32 b, i32 c);

void func_080B9CA8(u8 *p);
