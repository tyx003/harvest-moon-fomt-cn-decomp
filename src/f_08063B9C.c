#include "prelude.h"
#undef EC
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_0809AF3C(i32);
i32 Animal_GetAgeFlag();

i32 func_08063BC4(i32 arg0);

i32 func_0809AC60(i32);
u32 func_080D0692(i32, i32);
static inline u32 *minptr(u32 *a, u32 *b) { return *a > *b ? b : a; }

u32 func_08063B9C(i32 a)
{
    u32 limit = 10, value;

    value = func_080D0692(func_0809AC60(a), 25);
    return *minptr(&limit, &value);
}
