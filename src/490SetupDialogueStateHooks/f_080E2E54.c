#include "prelude.h"
#undef EC
extern u8 D_080FFF24[];
extern u8 D_080FFF2C[];
extern u8 D_080FFF34[];
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_08050AC0(void *);
i32 func_08050B7C(void *);
i32 func_08050BBC(void *, i32, i32, i32, i32, i32, i32);

i32 func_080E2E54(void *arg0) {
    i32 v;
    i32 result;
    i32 *sp;
    u8 *t0;
    u8 *t1;

    result = 0;
    v = 0x3DC;
    sp = (i32 *)((u8 *)arg0 + v);
    v = *sp;
    switch (v) {
    case 0:
        v = 0x1C8;
        t0 = (u8 *)arg0 + v;
        if (func_08050AC0(t0) == 3) {
            *sp = 1;
            func_08050BBC(t0, (i32)D_080FFF24, (i32)D_080FFF2C, (i32)D_080FFF34, 0, 0, 0);
        }
        break;
    case 1:
        v = 0x1C8;
        t1 = (u8 *)arg0 + v;
        if (func_08050AC0(t1) == 3) {
            switch (func_08050B7C(t1)) {
            case 1:
                result = 2;
                break;
            case 2:
                result = 3;
                break;
            }
        }
        break;
    }
    return result;
}
