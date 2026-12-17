#include "prelude.h"
#undef EC
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_0800DF34(i8 *);
i32 func_08090F1C(i32 unused, i8 value) { i8 v=value; if(func_0800DF34(&v)==0x12 || func_0800DF34(&v)==0x13 || func_0800DF34(&v)==0x14 || func_0800DF34(&v)==0x15 || func_0800DF34(&v)==0x1c) return 1; return 0; }
