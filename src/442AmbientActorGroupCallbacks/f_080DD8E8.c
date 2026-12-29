#include "prelude.h"
#undef EC
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void func_080D30C8(void *object, i32 arg);
u8 *func_080D32E0(u8 *dest, u8 *src);

void func_080DD8E8(u8 *arg0, u8 *arg1) {
    i32 a = *(i32 *)*(void **)arg0;
    i32 b = *(i32 *)(arg1 + 8);
    i32 c = *(i32 *)arg1;
    u8 *p = arg0 + 0xC;
    u8 *end = (u8 *)(*(u32 *)(arg0 + 8) * 4 + (u32)arg0 + 0xC);
    while (p != end) {
        u8 *e = *(u8 **)p;
        if (e) {
            void (*fn)(void *, i32, i32, i32) =
                *(void (**)(void *, i32, i32, i32))(*(u8 **)(e + 0x4C) + 0x10);
            fn(e, a, b, c);
        }
        p += 4;
    }
}

void func_080DD938(u8 *arg0);

i8 *func_080DD9F4(i8 *arg0);
