#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct { u16 a; u8 pad[2]; u8 b; u8 pad2[0x1F]; i32 c; u8 d; u8 pad3[3]; } E2C;
extern int func_0807685C(void *, i32, i32, i32, i32);
void *func_08070880(u8 *p, i32 a1, i32 a2, i32 a3, i32 a4) {
    i32 j;
    i32 i;
    E2C *e;
    func_0807685C(p, a1, a2, a3, a4);
    *(u32 *)(p + 0x5B4) = 0x080E6F5C;
    e = (E2C *)(p + 0x5B8);
    i = 0x77;
    do {
        e->a |= 0xFFFF;
        e->b = 0;
        e->c = 0;
        e->d = 0;
        e++;
    } while (--i != -1);
    j = 7;
    do {
        j--;
    } while (j != -1);
    return p;
}
