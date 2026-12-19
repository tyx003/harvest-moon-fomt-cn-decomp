#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

u32 func_0800E4D0(void*);i32 func_080256D8(u8*);i32 func_08025890(void*);i32 func_080258A4(void *p){i32 n;u32 v;n=0;if((u8)func_08025890(p)&&(u32)(*(i32*)(*(u8**)((u8*)p+52)+8)-1)<=1)n=1;v=*(u16*)(*(u8**)((u8*)p+52)+18)<<27;if((v>>27)>21)n++;if(((u32)((i32)v>>27)&31)<=5)n+=2;if(!func_0800E4D0(*(void**)((u8*)p+56)))n+=2;if((u8)func_080256D8(p))n+=10;return n;}
