#include "prelude.h"
#undef EC

static inline void tick(u8*q,i32*p){if(q[6]){u32 c; i32 z,t;t=2;*p=t;c=*q+1;z=0;*q=c;if((u8)c>60){t=1;*p=t;q[6]=z;*q=z;}}}
void func_080B9CB8(u8*arg){u8*q=arg+0x92;i32*p=(i32*)(arg+0xb40);i32 i;for(i=1;i>=0;i--){tick(q,p);q+=64;p++;}}
