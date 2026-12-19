#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void func_080D32E0();
void func_080D314C(void *dst, void *src, u32 size);
void func_080D5E5C(void *dst, void *src);
void func_080D5D34(void *dst, void *src);
u8 *func_080D5C80(u8 *dst, u8 *src) {
    i32 *dw; i32 i; i32 *sw; i32 w; i32 v; i32 t; i32 s16v; i32 s8v;
    func_080D32E0();
    s16v = (u32)(*(u16 *)(src + 0x10) << 22) >> 22;
    w = (*(volatile u16 *)(dst + 0x10) & 0xFFFFFC00) | s16v;
    *(u16 *)(dst + 0x10) = w;
    s8v = *(volatile u8 *)(src + 0x11);
    t = s8v & 4;
    v = (*(volatile u8 *)(dst + 0x11) & ~4) | t;
    t = s8v & 8;
    v = (v & ~8) | t;
    w = -9;
    t = 16; t &= s8v;
    v = (v & (w - 8)) | t;
    *(u8 *)(dst + 0x11) = v;
    dw = (i32 *)(dst + 0x14);
    i = 0xA;
    sw = (i32 *)(src + 0x14);
    do { *dw++ = *sw++; } while (--i != -1);
    func_080D314C(dst + 0x40, src + 0x40, 0x1A0);
    func_080D314C(dst + 0x1E0, src + 0x1E0, 0x21C);
    func_080D5E5C(dst + 0x3FC, src + 0x3FC);
    func_080D5D34(dst + 0x5DC, src + 0x5DC);
    func_080D314C(dst + 0x9C8, src + 0x9C8, 0x10CC);
    return dst;
}
