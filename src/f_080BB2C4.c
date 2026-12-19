#include "prelude.h"
#undef EC

extern u16 D_08107844[],D_0810784E[][4],D_0810786E[];
u16 func_080BB2C4(u8 *p,i32 a,i32 b,i32 c){u16 result=0;switch(a){case 0:result=D_08107844[b];break;case 1:if(b)b+=*(u32*)(p+0xB18);result=D_0810784E[b][c];break;case 2:result=D_0810786E[c];break;}return result;}
