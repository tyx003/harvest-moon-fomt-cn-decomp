#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

struct Flags { u8 pad[0x1B8]; u8 a, b, c, d; };

void func_080E3234(struct Flags *p, i32 kind)
{
    switch (kind) {
    case 0:
        p->a = 0;
        break;
    case 1:
        p->a = 1;
        p->b = 0;
        break;
    case 2:
        p->a = 1;
        p->b = 1;
        p->c = 1;
        p->d = 0;
        break;
    case 3:
        p->a = 1;
        p->b = 1;
        p->c = 0;
        p->d = 1;
        break;
    case 4:
        p->a = 1;
        p->b = 1;
        p->c = 0;
        p->d = 0;
        break;
    }
}
