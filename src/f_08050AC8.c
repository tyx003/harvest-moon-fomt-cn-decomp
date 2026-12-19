#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_0804F530(void *a,i32 b,i32 c,i32 d,i32 e,i32 f,i32 g);
i32 func_08050AC8(void **p,i32 a,i32 b,i32 c,i32 d,i32 e,i32 f){return func_0804F530(*p,a,b,c,d,e,f);}
