#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_080005D4(i32);
i32 func_08094594(i32, i32, u8);

void *func_08099F0C(void *p, i32 *q, i32 a, u8 b)
{
    i32 v;

    *(u32 *)p = 0x080E767C;
    *(i32 *)((u8 *)p + 4) = func_08094594(func_080005D4(0x33E0), a, b);
    v = *q;
    *q = 0;
    *(i32 *)((u8 *)p + 8) = v;
    return p;
}

i32 func_0809AF3C(i32);
i32 Animal_GetAgeFlag();

i32 func_08063BC4(i32 arg0);

i32 func_0809AC60();
u32 func_080D092E(i32, i32);
static inline u32 *minptr(u32 *a, u32 *b) { return *a > *b ? b : a; }

u32 func_08063B9C(void);
