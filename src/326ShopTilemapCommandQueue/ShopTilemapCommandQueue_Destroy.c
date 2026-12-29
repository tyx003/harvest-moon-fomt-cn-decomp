#include "prelude.h"
#undef EC

void func_080D30CC(void*,i32,void*);void func_080E4CAC(void*);void func_080CFAE4();void func_08000608(void*);extern u8 D_080E79FC[];
typedef struct N{struct N*next;int x;struct N*child;}N;
void func_080CA600(u8*obj,u32 flags){volatile struct{N*cur;N*end;}it;u8*p;N*c;N*e;N*t;i32 x;
*(void**)(obj+0x210)=D_080E79FC;e=*(N**)(obj+8);it.cur=e->next;it.end=e;
x=(i32)e^(i32)e->next;while((-x|x)<0){c=it.cur->child;if(c)func_080D30CC(c,3,*(void**)((u8*)c->child+12));t=it.cur->next;it.cur=t;x=(i32)t^(i32)it.end;}
p=obj+4;func_080E4CAC(p);if(*(i32*)(p+4))func_080CFAE4();if(flags&1)func_08000608(obj);}
