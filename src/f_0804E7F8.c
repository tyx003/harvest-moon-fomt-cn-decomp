#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern u8 D_080E78B4[];
void func_08009520(void *,i32);
void func_080D2F04(i32,i32,u32);
i32 func_080D0C9E(i32,i32);
void func_0804E8A8(void *p,i32 a);
void *func_0804E880(void *p,i32 a,i16 b,i32 c,i32 d,i32 e,i32 f);
void func_0804E7F8(u32 a,i32 b,i32 c) { func_080D2F04(c,b,(((u32)((u16)a*(a>>16))<<5)>>2)&0x1FFFFF); }
void func_0804EB50(i32 n,i16 *p,u16 base,i32 pal,i32 stride);
