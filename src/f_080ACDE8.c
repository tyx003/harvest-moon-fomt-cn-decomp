#include "prelude.h"
#undef EC

i32 func_080005D4(i32); i32 func_0803A8C4(void*,void*); void func_0803AA0C(void*,i32); void func_080A5114(void*,i32,i32,i32,i32); i32 func_080AAA00(void*,void*,i32); void func_080AAD1C(void*,i32);
static inline void dispatch(void *v,i32 off){if(v)(*(void(**)(void*))(*(u8**)((u8*)v+20)+off))(v);}
static inline void da(void *p){if(p)func_0803AA0C(p,3);}
static inline void db(void *p){if(p)func_080AAD1C(p,3);}
void func_080ACDE8(u8*obj,i32 arg1){void **p,**end,**slot;void *v,*t;p=(void**)(obj+8);end=(void**)(obj+0x198);while(p!=end){dispatch(*p,20);p++;}
slot=(void**)(obj+0x1024);v=0;if(v!=*slot)da(*slot);*slot=v;
slot=(void**)(obj+0x1028);v=0;if(v!=*slot)db(*slot);*slot=v;
func_080A5114(*(void**)(obj+4),arg1,0,0,30);
{void *node;void **replacement;t=(void*)func_0803A8C4((void*)func_080005D4(160),obj);replacement=(void**)(obj+0x1024);node=t;if(node!=*replacement)da(*replacement);*replacement=node;
t=(void*)func_080AAA00((void*)func_080005D4(4),obj,*(i32*)(*(u8**)(obj+4)+4));replacement=(void**)(obj+0x1028);node=t;if(node!=*replacement)db(*replacement);*replacement=node;
}p=(void**)(obj+8);end=(void**)(obj+0x198);while(p!=end){dispatch(*p,16);p++;}}
