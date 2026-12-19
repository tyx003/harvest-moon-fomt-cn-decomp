#include "prelude.h"
#undef EC

void func_080D0298(void) {
u32 *p=*(u32 **)0x0300041C;
if(p[0]==1 && p[1]<=2){
(void)*(volatile u32 *)0x04000150;
*(volatile u32 *)0x04000154=(*(u32 **)0x03000420)[1];
*(volatile u16 *)0x04000158=0x20;
p[1]++;
}
}
