#include "prelude.h"
#define ActorMotion_SelectAnimation func_0802B9DC
#undef EC
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 sub_08017420(u32 *p);

i32 sub_08017480(u32 *p);

u32 ActorMotion_SelectAnimation(u8 *obj) {
    u32 v = 0x192;
    switch (obj[0x34]) {
    case 0: {
        u8 b = obj[0x59];
        v = 0x152;
        if (b == 0) v = 0x192;
        break;
    }
    case 1:
    case 2:
        v = 0x19E;
        break;
    case 3:
        v = 0x146;
        break;
    case 4:
        v = 0x42;
        break;
    }
    return v;
}

typedef struct { i32 a, b; } Rect21610;
Rect21610 func_08021390(i16 *in);
