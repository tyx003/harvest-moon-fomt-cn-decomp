#include "prelude.h"
#undef EC

extern u8 *D_03000420; i32 func_080CFE60(void);
void func_080CFEC8(u32 n,i32 arg){u8 *p;u8 v;D_03000420[0x28]=n;p=D_03000420;v=n>>8;p[0x29]=v;p=D_03000420;v=n>>16;p[0x2a]=v;p=D_03000420;n>>=24;p[0x2b]=n;*(i32*)(D_03000420+0x30)=arg;func_080CFE60();}
