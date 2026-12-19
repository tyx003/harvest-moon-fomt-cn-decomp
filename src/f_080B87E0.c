#include "prelude.h"
#undef EC

extern u16 D_081075EA[][6];extern u8 D_0810761A[];
u16 func_080B87E0(u8*p,i32 a,i32 b,u8 c){if(c==1)c=*(i32*)(p+0xB18)+1;return D_081075EA[c][a]+D_0810761A[b];}
