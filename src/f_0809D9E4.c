#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct __attribute__((packed)) { u8 pad:5; u8 a:1; i8 b:1; u8 c:1; } Byte625;
typedef struct __attribute__((packed)) { i8 a:1; i8 b:1; i8 c:1; i8 d:1; i8 e:1; i8 f:1; } Byte626;

u8 func_0809D9E4(void *arg0) {
    u8 *p = (u8 *)arg0;
    Byte625 *f1 = (Byte625 *)(p + 0x625);
    Byte626 *f2;
    u8 n;

    n = f1->a;
    if (f1->b < 0) n++;
    if (p[0x625] >> 7) n++;
    f2 = (Byte626 *)(p + 0x626);
    if (p[0x626] << 31) n++;
    if (f2->b < 0) n++;
    if (f2->c < 0) n++;
    if (f2->d < 0) n++;
    if (f2->e < 0) n++;
    if (f2->f < 0) n++;
    return n;
}
