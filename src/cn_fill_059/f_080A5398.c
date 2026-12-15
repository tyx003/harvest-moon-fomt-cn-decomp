#include "prelude.h"
#undef EC

void *func_080A5324(i16*,u8*,i32,i32);struct P{i16 x,y;};void func_080A5398(void*p,i32 a,i32 b){i32 x;struct P y;struct P *q,*r;u8*o=p;i32 v;func_080A5324((i16*)&x,p,a,b);*(i32*)&y=x;q=&y;r=&y;v=*(i16*)(o+10);if(v!=q->x){o[41]=1;*(i32*)(o+8)=q->x<<16;}v=*(i16*)(o+14);if(v!=r->y){o[41]=1;*(i32*)(o+12)=r->y<<16;}}
