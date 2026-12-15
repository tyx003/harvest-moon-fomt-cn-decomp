#include "prelude.h"
#undef EC

void func_080B03B4(void*p){i32 i;struct X {u8 a[16];u16 v;}; struct X *q; q=*(struct X **)((u8*)p+0x500); q->v=256; for(i=0;i<5;i++){*(u16*)(*(u32*)((u8*)p+(((u32)(i<<2)>>2)*4)+0x618)+16)=256;*(u16*)(*(u32*)((u8*)p+(((u32)(i<<2)>>1)*2)+0x6F4)+16)=256;}}
