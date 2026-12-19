#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

u32 func_0809CEA8(void *unused, u32 a) {
    u32 r;

    switch (a) {
    case 0x14:
        r = 0xC;
        break;
    case 0x1E:
        r = 0xE;
        break;
    case 0x28:
        r = 0x10;
        break;
    case 0x3C:
        r = 0x12;
        break;
    case 0x66:
        r = 0x12;
        break;
    case 0x7B:
        r = 0x12;
        break;
    case 0x98:
        r = 0x12;
        break;
    case 0x9B:
        r = 0x12;
        break;
    case 0xAB:
        r = 0x12;
        break;
    case 0xBE:
        r = 0x12;
        break;
    case 0xCA:
        r = 0x12;
        break;
    case 0xDE:
        r = 0x12;
        break;
    case 0xFF:
        r = 0x14;
        break;
    default:
        r = a;
        if (r > 0xA) {
            r = 0xB;
            if (a > 0x13) {
                r = 0xD;
                if (a > 0x1D) {
                    r = 0xF;
                    if (a > 0x27) {
                        r = 0x13;
                        if (a <= 0xE6) {
                            r = 0x11;
                        }
                    }
                }
            }
        }
    }
    return r;
}
