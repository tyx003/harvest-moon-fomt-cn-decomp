#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_0809BC64();
u8 func_0809BD50(u8 *p){i32 i=func_0809BC64();p+=6;return *(u8 *)((u32)p+i);}
u32 func_0809BD64(u8 *p);
void func_0809BDF4(u8 *p);
