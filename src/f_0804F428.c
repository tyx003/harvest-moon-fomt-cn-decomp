#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_08000608(void *);
i32 func_0800718C(void *,i32);
i32 func_080073E8(void *,i32);
i32 func_080079F0(void *,i32);
i32 func_08007C30(void *,i32);
i32 func_080098B4(void *,i32);
i32 func_080098E4(void *,i32);
i32 func_080AD6BC(void *,i32);
i32 func_080E07FC(void *,i32);

void func_0804F428(u8 *p, i32 arg1) {
    u8 *t1;
    u8 *t2;
    u8 *t3;
    u8 *t4;
    u8 *lbase;
    u8 *lend;
    u8 *lcur;

    t1 = p + 0x548;
    func_080073E8(t1, *(i32 *)(t1 + 4));
    func_0800718C(t1, 2);
    *(i32 *)(p + 0x504) = 0x080E4E68;
    t2 = p + 0x1E8;
    func_080073E8(t2, *(i32 *)(t2 + 4));
    func_0800718C(t2, 2);
    func_080AD6BC(p + 0x1E4, 2);
    t3 = p + 0x1D4;
    func_08007C30(t3, *(i32 *)(t3 + 4));
    func_080079F0(t3, 2);
    *(i32 *)(p + 0x190) = 0x080E4E68;
    *(i32 *)(p + 0x160) = 0x080E4E68;
    func_080098B4(p + 0x148, 2);
    func_080098B4(p + 0x130, 2);
    func_080098B4(p + 0x120, 2);
    func_080E07FC(p + 0xD0, 2);
    func_080098B4(p + 0xC0, 2);
    lbase = p + 0x3C;
    lend = lbase + (*(i32 *)(p + 0x3C) * 0x10 + 4);
    lcur = p + 0x40;
    if (lcur != lend) {
        do {
            lcur += 0x10;
        } while (lcur != lend);
    }
    func_080098E4(p + 0x20, 2);
    t4 = p + 0x18;
    func_08007C30(t4, *(i32 *)(t4 + 4));
    func_080079F0(t4, 2);
    t4 -= 8;
    func_080073E8(t4, *(i32 *)(t4 + 4));
    func_0800718C(t4, 2);
    if (1 & arg1) {
        func_08000608(p);
    }
}
