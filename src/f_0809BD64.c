#include "prelude.h"
#undef EC
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

static inline i32 pair(u8 *a,u8*b){i32 x,y;x=-*a;y=-*b;y|=x;return y;} u32 func_0809BD64(u8*p){u32 r=0;if(pair(p+7,p+1)<0&&pair(p+6,p)<0&&pair(p+8,p+2)<0&&pair(p+9,p+3)<0&&pair(p+10,p+4)<0)r=(u32)pair(p+11,p+5)>>31;return r;}
