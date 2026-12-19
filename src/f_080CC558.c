#include "prelude.h"
#include "gbaio.h"
#undef EC

extern u32 D_08118A48[];
void func_080CA520(void *, i32);
void func_080CA670(void *, void *, int, int, int, int, int);
void func_080CA6FC(void *, i32, void *, int, int, int);

static inline void *tile(u8 *pos, int base) {
    int y;
    int x;
    y = pos[1] << 6;
    x = pos[0] * 2;
    x += base;
    return (void *)(y + x);
}

void func_080CC558(void *p, i32 index, u32 arg2) {
    u32 v;
    u32 pos;
    u8 lo;
    int addr;
    addr = (((index * 3) << 2)) + (int)p + 0x218;
    func_080CA520((void *)addr, arg2);
    index = index << 2;
    v = *(u32 *)((u8 *)D_08118A48 + index);
    lo = v + 0xF;
    v &= 0xFFFFFF00;
    pos = v | lo;
    func_080CA670(p, tile((u8 *)&pos, (MEM_VRAM + 0xF080)), 0x54, 2, 1, 0, 0x20);
    if (arg2 > 1) {
        func_080CA6FC(p, arg2, tile((u8 *)&pos, (MEM_VRAM + 0xF082)), 0x20, 0, 0x20);
    }
}
