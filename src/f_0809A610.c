#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct { u32 a; u32 b; } Ent;

void func_0809A610(u8 *obj, u32 amount) {
    u32 d, old, total;
    u32 *base;
    u32 cnt;
    i32 empty;
    volatile Ent zeroA;
    volatile Ent zeroB;
    Ent *p;
    u32 off;
    u32 offB;
    u32 offA;
    u32 v;
    u32 *slotB;
    u32 *slotA;
    u32 *pA;

    base = (u32 *)(obj + 0xFC);
    empty = 0;
    cnt = *base;
    if (cnt == 0)
        empty = 1;
    if (empty) {
        zeroA.a = 0;
        zeroA.b = 0;
        if (cnt <= 3) {
            off = cnt * 8;
            off += 4;
            p = (Ent *)((u8 *)base + off);
            if (p != NULL)
                *p = zeroA;
            (*base)++;
        }
    }

    empty = 0;
    cnt = *(u32 *)(obj + 8);
    base = (u32 *)(obj + 8);
    if (cnt == 0)
        empty = 1;
    if (empty) {
        zeroB.a = 0;
        zeroB.b = 0;
        if (cnt <= 0x1D) {
            off = cnt * 8;
            off += 4;
            p = (Ent *)((u8 *)base + off);
            if (p != NULL)
                *p = zeroB;
            (*base)++;
        }
    }

    old=*(u32*)obj; total=old;
 d=0x3B9ACA00-old; if(d>amount)d=amount;
 *(u32*)obj=total+d;
    if (*(u32 *)obj > 0x05F5E0FF)
        obj[4] |= 2;

    offB = *(u32 *)(obj + 8);
    offB -= 1;
    offB *= 8;
    offB += 4;
    slotB = (u32 *)((u8 *)base + offB);

    pA = (u32 *)(obj + 0xFC);
    offA = *pA;
    offA -= 1;
    offA *= 8;
    offA += 4;
    slotA = (u32 *)((u8 *)pA + offA);

    v = *slotB;
    d = 0x3B9ACA00 - v;
    if (d > amount)
        d = amount;
    *slotB = v + d;

    v = *slotA;
    d = 0x3B9ACA00 - v;
    if (d > amount)
        d = amount;
    *slotA = v + d;

    if (*slotB > 0x1869F)
        obj[4] |= 1;
}
