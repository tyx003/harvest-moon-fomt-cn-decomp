#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct {
    u8 pad[0x1DC];
    u8 flag : 1;
    u8 rest : 7;
} Object08050B50;

void func_080508C8(Object08050B50 *p);

void func_0804F530(void *a, i32 b, i32 c, i32 d, i32 e, i32 f);

void func_08050AC8(void **p, i32 a, i32 b, i32 c, i32 d, i32 e);

void *func_08050B7C(void **arg0) {
    u8 *o;
    o = *arg0;
    if (*(i32 *)(o + 8) == 6) {
        return 0;
    }
    return *(void **)(o + 0x158);
}

void func_08050204(void *a, i32 b, i32 c, i32 d, i32 e, i32 f, i32 g);

void func_08050B98(void **p, i32 a, i32 b, i32 c, i32 d, i32 e, i32 f);
