#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern u32 D_080E7160[];
extern u8 D_080FF618[];
void func_080C797C(void *, i32);
u32 func_080D3330(u8 *);
void func_080D314C(void *, const void *, u32);
void *func_080850FC(void *object, i32 arg1, i32 arg2) {
    i32 *field;
    i32 i;
    i32 j;
    i32 zero;
    u32 len;
    u8 *p;
    u8 *buf;
    func_080C797C(object, arg1);
    *(i32 *)((u8 *)object + 4) = (i32)D_080E7160;
    field = (i32 *)((u8 *)object + 0x6A4);
    if (arg2 != 0) {
        if (arg2 != 1) *field = 6;
        else *field = 5;
    } else { *field = arg2; }
    *(u8 *)((u8 *)object + 0x6A8) = (zero = 0);
    *(i32 *)((u8 *)object + 0x72C) = zero;
    j = 0x10;
    do { j--; } while (j != zero - 1);
    buf = (u8 *)object + 0x3AB4;
    len = func_080D3330(D_080FF618);
    if (len > 0x7F) len = 0x7F;
    func_080D314C(buf, D_080FF618, len);
    buf[len] = 0;
    ((struct __attribute__((packed)) { u32 empty:8; } *)((u8 *)object + 0x3B34))->empty = 0;
    p = (u8 *)object + 0x3B98;
    for (i = 0xF; i != -1; i--) {
        *(u8 *)(p + 4) = 0;
        p += 0x84;
    }
    return object;
}
