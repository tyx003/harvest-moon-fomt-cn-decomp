#include "prelude.h"
#undef EC
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_08050CE0(u8 *object);

i32 func_0803BDBC(i32, i32, i32, i32, i32, i32, i32);

i32 func_0803BD84(i32 a, i32 b, i32 c, i32 d, i32 e, i32 f) {
    return func_0803BDBC(a, b, c, d, e, f, 0);
}
