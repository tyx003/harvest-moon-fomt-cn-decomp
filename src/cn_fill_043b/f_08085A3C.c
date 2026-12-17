#include "prelude.h"
#undef EC
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

u32 func_080D0692(i32,i32);
static inline u32 *mp(u32*a,u32*b,u32 x){return x>*b?b:a;}
u32 func_08085A3C(i32 unused,i32 a){u32 limit,value,x=10;limit=x;value=func_080D0692(a,25);return *mp(&limit,&value,x);}
