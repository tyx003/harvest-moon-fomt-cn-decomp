#include "prelude.h"
#undef EC
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

u32 func_0809BF24(u32 *p,u32 i){u32 r=0,v,a;if(i<=13){v=*p&(1<<(i&31));r=((0-v)|v)>>31;}a=1;a^=r;return a;}
