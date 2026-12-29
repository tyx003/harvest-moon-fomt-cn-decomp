#include "prelude.h"
#undef EC
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern u8 D_080F9798[]; u8 func_0805055C(u32 a,u32 b){u32 i=a;if(i>7)i=0;if(b-1>5)b=1;return *(volatile u8*)(D_080F9798+i*6+b);}
