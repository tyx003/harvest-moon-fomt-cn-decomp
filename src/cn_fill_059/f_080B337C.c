#include "prelude.h"
#undef EC

static inline void tick(i32*p,u8*q,i32 min,i32 one){i32 v=*p;if(v>2)return;if(v<min)return;{u32 c=*q+1;i32 z=0;*q=c;if((u8)c==60){*q=z;*p=z;q[25]=one;}}}void func_080B337C(u8*arg0){i32*p=(i32*)(arg0+0x85c);u8*q=arg0+0x906;i32 i,one;one=1;for(i=4;i>=0;i--){tick(p,q,1,one);p++;q++;}}
