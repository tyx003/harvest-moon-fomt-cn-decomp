#include "prelude.h"
#undef EC

void func_080B925C(u8 *p,u8 b);
void func_080B9230(u8 *p,u8 b);
i32 func_080B8E98(void *p,u16 x,u16 y);
void func_08008B74(void *,i32);
void func_080B8E5C(u8 *p) { u8 *flag=p+0xd8; u32 zero=0; *flag=1; if(*(u32*)(p+0xac)<=1) { p[0xdc]=zero; p[0xc8]=zero; p[0xd9]=1; *(u32*)(p+0xac)=5; func_08008B74(p+0x70c,0xcc); } }
