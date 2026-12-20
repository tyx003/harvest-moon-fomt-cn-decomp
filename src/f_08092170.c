#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct { u8 id; u8 count; } ItemStack;

i32 func_0800DBF0(ItemStack *p);
i32 func_0800DC14(void *p);
u16 func_0800DB40(void *p);
i32 func_0800DC28(u8 *p);
void *func_080D314C(void *dst, const void *src, u32 n);
i32 func_0800FDF8(i32 base, i32 i);
void func_080CAB14(i32 a, i32 b, i32 c, i32 d, i32 e);
void func_080CB300(i32 a, i32 b, i32 c, i32 d);
extern u8 D_083ED9FC[];

void func_08092170(u8 *arg0, u32 arg1) {
    u16 entry[2];
    u8 id1;
    u8 id2;
    u32 i;
    u32 *p;

    for (i = 0; i < arg1; i++) {
        func_080D314C(entry, (void *)func_0800FDF8(*(i32 *)(arg0 + 0x104), i), 2);
        if ((u8)func_0800DC14(entry) == 0) {
            id1 = (u8)func_0800DBF0((ItemStack *)entry);
            func_080CAB14(*(i32 *)(arg0 + 0x78), i, (i32)D_083ED9FC, (u16)func_0800DB40(&id1), func_0800DC28((void *)entry));
        }
    }
    p = (u32 *)(arg0 + 0xFC);
    if ((u8)func_0800DC14((ItemStack *)*p) == 0) {
        u16 v;
        id2 = (u8)func_0800DBF0((ItemStack *)*p);
        v = func_0800DB40(&id2);
        func_080CB300(*(i32 *)(arg0 + 0x78), (i32)D_083ED9FC, v, func_0800DC28((u8 *)*p));
    }
}
