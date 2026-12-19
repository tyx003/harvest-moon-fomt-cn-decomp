#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void func_08000608(void *);
void func_080D62B8(void *, i32);
void func_080D63C0(void *, i32);

void func_080D3C38(u8 *p, i32 flags) {
    u8 *base = p + 0x1CA0;
    u8 *end = base + (*(i32 *)base + 4);
    u8 *q = p + 0x1CA4;
    while (q != end)
        q++;
    func_080D62B8(p + 0x1C38, 2);
    func_080D63C0(p + 0x1AA8, 2);
    if (flags & 1)
        func_08000608(p);
}

typedef struct { u16 a:10; u8 b:6; u16 c:10; u8 d:6; u16 e:10; } Bits417C;
typedef struct { u8 f:2; u16 a:10; u8 b:6; u16 c:10; u8 d:6; u16 e:10; } Obj417C;

Obj417C *func_080D38E8(Obj417C *o);

void func_080D2B7C(u8 *p);
