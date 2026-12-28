#include "prelude.h"
#define PlayerSpriteController_Update func_0802B148
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

static inline i32 isOne(u8 *p){i32 cond;cond=0;if(*p==1)cond=1;return cond;}
void func_080323A0(void *object);
i32 func_0805E634(void *object);

void PlayerSpriteController_Update(u8 *obj) {
    u8 *base;
    u8 flag;
    u32 mask;
    u32 v;
    i32 cond;
    u8 *p;
    u8 *q;
    u8 *r;
    u8 *s;
    u32 i;
    i32 res;
    i32 tmp;
    u8 zero;

    func_080323A0(obj);
    base = *(u8 **)obj;
    flag = obj[0x44];
    v = *(u16 *)(base + 0x7C);
    mask = 0xFFFF;
    if (v != mask && flag == 0) {
        mask |= v; *(u16 *)(base + 0x7C) = mask;
    }
    cond=isOne(base+0x88);
    if (cond != 0) {
        p = obj + 0xCB;
        if (*p == 0) {
            if ((func_0805E634(obj + 0xB4) << 30) < 0) {
                p = obj + 0xC8;
                *p = 1;
            }
        } else {
            *p = 0;
        }
    }
    i = 0;
    zero = 0;
    q = obj + 0xFC;
    r = obj + 0x113;
    s = obj + 0xD0;
    do {
        if (*s != 0) {
            if (q[0x17] == 0) {
                tmp = func_0805E634(q);
                if ((tmp << 30) < 0) {
                    q[0x14] = 1;
                }
                res = tmp;
            } else {
                *r = zero;
                res = 2;
            }
            if ((res << 29) < 0) {
                *s = zero;
            }
        }
        q += 0x48;
        r += 0x48;
        s += 0x48;
        i++;
    } while (i <= 5);
}
