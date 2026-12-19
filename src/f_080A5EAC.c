#include "prelude.h"
#undef EC

void func_080A44CC();
void func_080E3B94(void *p);
extern u8 D_080E774C[];
static inline void clear3(u8 *p){p[0]=0;p[1]=0;p[2]=0;}
static inline u8 *setword(u8 *p,i32 v){*(i32 *)p=v;return p+4;}
void *func_080A5EAC(void *p,i32 v){
u8 *q;
func_080A44CC(p);*(void **)((u8 *)p+0x90)=D_080E774C;
q=setword((u8 *)p+0x94,v);*q=0;func_080E3B94(q+4);
clear3((u8 *)p+0xb4);clear3((u8 *)p+0xb8);return p;
}
