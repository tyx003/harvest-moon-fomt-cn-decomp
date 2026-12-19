#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_080D099C(void);
i32 func_080D0688(i32 a, i32 b);
u8 func_080D0680(i32 a, i32 b);

i32 func_08024374(i32 arg0) {
    switch (arg0 - 0x32) {
    case 0: return 0;
    case 1: return 1;
    case 2: return 2;
    case 3: return 3;
    case 4: return 4;
    case 5: return 5;
    case 6: return 6;
    case 7: return 7;
    case 8: return 8;
    case 9: return 9;
    case 10: return 10;
    case 11: return 11;
    case 12: return 12;
    case 13: return 13;
    case 14: return 14;
    case 15: return 20;
    case 16: return 15;
    case 17: return 16;
    case 18:
        if (func_080D0680(func_080D0688(func_080D099C(), 1000), 10) <= 4) {
            return 18;
        }
        return 17;
    case 19: return 19;
    }
    return 0x15;
}
