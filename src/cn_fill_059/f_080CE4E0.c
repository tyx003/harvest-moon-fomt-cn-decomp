#include "prelude.h"
#undef EC

typedef struct {void *base;u8 pad[48];u16 x,y;u8 pad2[48];u8 flag;u8 pad3[19];u32 a,b;u8 flag2;u8 pad4[55];u32 index;} Obj;
void func_080CE4E0(Obj *p){p->flag2=0;p->flag=0;p->a=18;p->b=0;}
u32 UpdateAnimationPlayback(void*);
void func_080CD930(void*,void*,u32);
void func_080CE494(Obj*p,u32 a,u32 b);
void func_080CDD20(void*,u32,void*,u32,u32,u32);
extern u8 D_0600F0F6[];
u32 func_080CE3D0(Obj*p);
u32 func_080CE390(Obj*p);
