#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern i32 func_08039F14(void *, void *, i32);

void func_0805E5A4(void *, i32);

static inline void reset_anim(u8 *q, u32 value) {
    u32 zero = 0, one = 1;
    *q = one;
    q += 2;
    *q = value;
    q++;
    *q = one;
}

void func_080DD860(u8 *p) {
    i32 flag;
    i32 anim;

    if (func_08039F14(p, p + 0x50, 0x8000) == 0)
        return;
    flag = *(i8 *)(p + 0x62);
    if (flag == 0) {
        anim = *(i32 *)(p + 0x50) + 0x9B6;
        if (*(u16 *)(p + 4) != anim) {
            func_0805E5A4(p + 0x30, anim);
            reset_anim(p + 0x44, flag);
            *(u16 *)(p + 4) = anim;
        }
    } else {
        anim = *(i32 *)(p + 0x50) + 0x9BA;
        if (*(u16 *)(p + 4) != anim) {
            func_0805E5A4(p + 0x30, anim);
            reset_anim(p + 0x44, 0);
            *(u16 *)(p + 4) = anim;
        }
    }
}
