#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void func_080D30C8(void *object, i32 arg);
u8 *func_080D32E0(u8 *dest, u8 *src);

void func_080DD8E8(u8 *arg0, u8 *arg1);

void func_080DD938(u8 *arg0);

i8 *func_080DD9F4(i8 *arg0) {
    i8 local[0x20];
    local[0] = 0;
    *arg0 = 0;
    func_080D32E0(arg0 + 4, local);
    return arg0;
}
