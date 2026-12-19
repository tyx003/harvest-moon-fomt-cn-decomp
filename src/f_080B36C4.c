#include "prelude.h"
#undef EC

u32 func_080D3330(void*); void func_080D314C(void*,void*,u32);typedef struct{u8 a[16];u8 x,y;} T;u8 *func_080B36C4(u8*p){u32 n;n=func_080D3330((void*)0x081073B8);if(n>12)n=12;func_080D314C(p,(void*)0x081073B8,n);p[n]=0;((T*)p)->x=0;((T*)p)->y=0;return p;}
