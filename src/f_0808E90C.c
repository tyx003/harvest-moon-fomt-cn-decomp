#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct { u8 id; u8 count; } ItemStack;

i32 func_0800DC14(ItemStack *p);
i32 func_0800DBF0(ItemStack *p);
u32 func_0800DC28(ItemStack *p);
u16 func_0800DB40(u8 *p);
i8 func_0800E530(i32 base, u32 id);
void *func_080D314C(void *dst, const void *src, u32 n);
i32 func_0800FDF8(i32 base, i32 i);
void func_080CAB14(i32 a, i32 b, i32 c, u16 d, i32 e);
void func_080CB300(i32 a, i32 b, u16 c, i32 d);

void func_0808E90C(u8 *arg0, u32 arg1) {
    u16 entry[2];
    u8 id1;
    u8 id2;
    u32 i;
    u16 v;
    u32 k;
    i32 tmp;
    i32 obj78;
    u32 *p;

    i = 0;
    if (arg1 != 0) {
        do {
            func_080D314C(entry, (void *)func_0800FDF8(*(i32 *)(arg0 + 0x100), i), 2);
            if ((u8)func_0800DC14((ItemStack *)entry) == 0) {
                k = func_0800DBF0((ItemStack *)entry);
                id1 = func_0800E530(*(i32 *)(arg0 + 8) + 0x1BD8, k);
                v = func_0800DB40(&id1);
                obj78 = *(i32 *)(arg0 + 0x78);
                tmp = func_0800DC28((ItemStack *)entry);
                func_080CAB14(obj78, i, 0x083ED9FC, v, tmp);
            }
            i++;
        } while (i < arg1);
    }
    p = (u32 *)(arg0 + 0xFC);
    if ((u8)func_0800DC14((ItemStack *)*p) == 0) {
        k = func_0800DBF0((ItemStack *)*p);
        id2 = func_0800E530(*(i32 *)(arg0 + 8) + 0x1BD8, k);
        v = func_0800DB40(&id2);
        func_080CB300(*(i32 *)(arg0 + 0x78), 0x083ED9FC, v, func_0800DC28((ItemStack *)*p));
    }
}
