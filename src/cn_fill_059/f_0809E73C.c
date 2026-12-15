#include "prelude.h"

static inline u8 test(u32 v,u32 m){u32 t=m;t&=v;return t;} i32 func_0809E73C(void*p){u32 v=((u8*)p)[21];u8 c=(test(v,2)!=0);if(test(v,4))c++;if(test(v,8))c++;if(test(v,16))c++;if(test(v,32))c++;if(test(v,64))c++;if(c==6)return 1;return 0;}
