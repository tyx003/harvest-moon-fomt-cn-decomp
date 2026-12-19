#include "prelude.h"
#undef EC
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_08008AE8(i32);
u32 __umodsi3(u32,u32);
i32 func_08008968(i32 *p);
i32 func_08008974(i32 *p) { return func_08008AE8(*p+0x490); }
i32 GetSceneEvents(i32 *p);
i32 func_08008B2C(u32 n);
