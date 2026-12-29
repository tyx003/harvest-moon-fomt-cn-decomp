#include "prelude.h"
#include "gbaio.h"
#undef EC

extern u32 D_08118A48[];
void func_080CA5B8(void *);
void func_080CA670(void *, void *, int, int, int, int, int);

static inline void *tile(u8 *pos, int base) {
    int y;
    int x;
    y = pos[1] << 6;
    x = pos[0] * 2;
    x += base;
    return (void *)(y + x);
}

void func_080CB270(void *p, int index) {
    u32 pos;
    int addr = (((index * 3) << 2)) + (int)p + 0x218;
    func_080CA5B8((void *)addr);
    index = index << 2;
    pos = *(u32 *)((u8 *)D_08118A48 + index);
    func_080CA670(p, tile((u8 *)&pos, (MEM_VRAM + 0xF000)), 0x54, 2, 2, 0, 0x20);
    func_080CA670(p, tile((u8 *)&pos, (MEM_VRAM + 0xF080)), 0x54, 2, 1, 0, 0x20);
}
