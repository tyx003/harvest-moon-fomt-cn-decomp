#include "prelude.h"
#undef EC

typedef struct {u8 pad[36];u32 vt;u8 more[20];u8 a,b,c;} Ctor;
extern u8 D_080E6868[];
void func_080A40E4(void*,i32,i32,i32,i32);
void func_0805E568(void*,i32,i32,i32);
void *func_080A43D8(Ctor *p,i32 a,i32 b,i32 c,i32 d,i32 e,i32 f,i32 g){
u32 v;u8 *q;
v=*(u8*)&g;
func_080A40E4(p,c,d,e,f);
p->vt=(u32)D_080E6868;
func_0805E568((u8*)p+0x28,a,b,256);
p->a=1;p->b=v;p->c=0;return p;
}
