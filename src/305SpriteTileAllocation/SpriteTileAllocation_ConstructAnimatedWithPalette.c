#include "prelude.h"
#undef EC

typedef struct {u8 pad[36];u32 vt;u8 more[20];u8 a,b,c;} Ctor4;
extern u8 D_080E5C5C[];
void func_080A4178(void*,i32,i32,i32);
void func_0805E568(void*,i32,i32,i32);
void *func_080A4438(Ctor4 *p,i32 a,i32 b,i32 c,i32 d,i32 e,i32 f){
u32 v;
v=*(u8*)&f;
func_080A4178(p,c,d,e);
p->vt=(u32)D_080E5C5C;
func_0805E568((u8*)p+0x28,a,b,256);
p->a=1;p->b=v;p->c=0;return p;
}
