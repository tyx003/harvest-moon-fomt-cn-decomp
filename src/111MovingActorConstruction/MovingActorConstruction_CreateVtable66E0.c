#define MovingActorConstruction_CreateVtable66E0 func_08037864
#include "prelude.h"

extern void *__builtin_new(i32);
extern i32 func_08036D9C(void *, i32, u32, i32, i32);
extern void func_08036FD8(void *, u16 *);
extern u32 D_080E72EC[];
static inline void Init(void*p,i32 a,u32 b,i32 c){func_08036D9C(p,a,b,c,11);}
void *MovingActorConstruction_CreateVtable66E0(i32 arg0,u32 arg1,i32 arg2){
void *obj; u16 rect[4]; u16 *p; u16 x,y;
obj=__builtin_new(0x48);
Init(obj,arg0,arg1,0x2AC);
*(u32*)((u8*)obj+0x14)=(u32)D_080E72EC;
((struct {u8 low:2,rest:6;}*)((u8*)obj+0x44))->low=arg2;
p=rect;x=0x398;y=0x120;
rect[0]=x;p[1]=y;p[2]=x+0x148;p[3]=y+8;
func_08036FD8(obj,p);return obj;
}
