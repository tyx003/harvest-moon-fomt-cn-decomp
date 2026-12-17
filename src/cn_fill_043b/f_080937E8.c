#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 InputGetPressedKeys(void);
void func_08050B54(i32, i32, i32, i32);
void func_08050BDC(i32, i32);

void func_08093850(void);

i32 func_08093810(void);

void func_080937E8(i32 arg0) {
    i32 temp = arg0 + 0x1D0;

    func_08050B54(temp, 0x080FFEBC, 0, 0);
    func_08050BDC(temp, 0x38);
}

void func_080937C0(i32 arg0);
