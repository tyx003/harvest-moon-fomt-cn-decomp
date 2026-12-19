#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

u32 __umodsi3(u32, u32);

u32 func_0809D210(void *unused, u32 a) {
    u32 r;

    switch (a) {
    case 0xFF:
        r = 0x37;
        break;
    case 0x1E:
    case 0x46:
    case 0x5A:
        r = 0x1E;
        break;
    case 0x28:
    case 0x3C:
    case 0x50:
        r = 0x1F;
        break;
    case 0x32:
    case 0x64:
    case 0x96:
    case 0xC8:
        r = 0x20;
        break;
    case 0x6E:
    case 0x82:
    case 0xAA:
    case 0xBE:
        r = 0x2A;
        break;
    case 0x78:
    case 0x8C:
    case 0xA0:
    case 0xB4:
        r = 0x2B;
        break;
    default:
        r = a;
        if (r > 0x14) {
            if (r > 0xFA) {
                r = 0x36;
            } else if (r <= 0x63) {
                r = __umodsi3(r, 0xA) + 0x14;
            } else if (r <= 0xC7) {
                r = __umodsi3(r, 0xA) + 0x20;
            } else {
                r = __umodsi3(r, 0xA) + 0x2B;
            }
        }
        break;
    }
    return r;
}
