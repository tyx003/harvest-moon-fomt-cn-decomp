#include "prelude.h"
#undef EC

typedef struct {void *base;u8 pad[48];u16 x,y;u8 pad2[48];u8 flag;u8 pad3[19];u32 a,b;u8 flag2;u8 pad4[55];u32 index;} Obj;
void func_080CE4E0(Obj *p);
u32 UpdateAnimationPlayback(void*);
void *func_080CD930(void*,void*,i32);
void func_080CE494(Obj*p,u32 a,u32 b);
void func_080CDD20(void*,i32,void*,u16,i32,i32);
extern u8 D_0600F0F6[];
u32 func_080CE3D0(Obj*p);
u32 func_080CE390(Obj*p){if(p->index<=6)p->index++;else p->index=0;func_080CDD20(p,p->index+1,D_0600F0F6,32,0,32);return p->index;}
