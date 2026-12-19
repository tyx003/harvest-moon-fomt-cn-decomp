#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct { u16 a:10; u8 b:6; u16 c:10; u8 d:6; u16 e:10; } Bits417C;
typedef struct { u8 f:2; u8 x:6; u8 y; u16 a:10; u8 b:6; u16 c:10; u8 d:6; u16 e:10; } Obj417C;

Obj417C *func_080D38E8(Obj417C *o) {
    Bits417C *p;
    o->f = 0;
    p = (Bits417C *)((u8 *)o + 2);
    { u32 v = 0x234; o->a = v; }
    p->b = 0;
    p->c = 0;
    p->d = 0;
    p->e = 0;
    return o;
}

void func_080D2B7C(u8 *p);
