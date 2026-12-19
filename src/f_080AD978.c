#include "prelude.h"
#undef EC

i32 func_080AD978(void *arg0){u16 *p=arg0;i32 tb=p[3];i32 b=tb;i32 a=p[2];i32 t=b+a;i32 sum=t;i32 val;if(t&255)val=t;else val=0;p[3]=val;return sum/256-b/256;}
