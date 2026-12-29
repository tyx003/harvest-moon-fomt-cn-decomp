#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

u32 func_0809FA68(void *, u32);
u32 func_0809DD74(void);

u32 func_0809FF50(void *obj) {
    u32 r5 = 1;
    u32 r4;
    for (r4 = 1; r4 <= 0x2A; r4++) {
        switch (r4 - 0x17) {
            case 0:
            case 3:
            case 7:
            case 9:
            case 12:
                break;
            default:
                if (func_0809FA68(obj, r4) != 0) {
                    if (func_0809DD74() <= 0xF9) {
                        r5 = 0;
                    }
                }
                break;
        }
    }
    return r5;
}
