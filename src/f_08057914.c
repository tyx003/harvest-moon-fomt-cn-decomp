#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern void func_08057A40(u8 *p, i32 a, i32 b, i16 c, i32 d);
extern void func_08057AC4(u8 *p, i32 a, i32 b, i32 c);

/* Draw the animal's clothes, cycling the optional pieces on a timer. */
void func_08057914(u8 *actor) {
    u8 *timer;
    i32 nextTimer;
    func_08057A40(actor, 8, 0xC, *(i16 *)(actor + 0x22C4), 0);
    func_08057AC4(actor, 0x40, 0x14, 0xB);
    if (*(u8 *)(actor + 0x2324) == 0) {
        if (*(u8 *)(actor + 0x22CC) & 1) {
            func_08057AC4(actor, 0xA0, 0x10, 0x1A);
            func_08057A40(actor, 0xC0, 0x10, *(i16 *)(actor + 0x22C6), 1);
            func_08057AC4(actor, 0xE0, 0x10, 0x17);
        }
    } else {
        if (*(u8 *)(actor + 0x22CC) & 2) {
            func_08057AC4(actor, 0xA0, 8, 0x18);
            func_08057A40(actor, 0xC0, 8, *(i16 *)(actor + 0x22C8), 1);
            func_08057AC4(actor, 0xE0, 8, 0x17);
        }
        if (*(u8 *)(actor + 0x22CC) & 4) {
            func_08057AC4(actor, 0xA0, 0x18, 0x19);
            func_08057A40(actor, 0xC0, 0x16, *(i16 *)(actor + 0x22CA), 1);
            func_08057AC4(actor, 0xE0, 0x16, 0x17);
        }
    }
    timer = actor + 0x22CE;
    nextTimer = *timer + 1;
    *timer = nextTimer;
    if ((nextTimer & 0xF) == 0) {
        *(u8 *)(actor + 0x22CC) ^= *(u8 *)(actor + 0x22CD);
    }
}
