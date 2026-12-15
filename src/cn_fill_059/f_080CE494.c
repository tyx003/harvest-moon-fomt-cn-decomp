#include "prelude.h"
#undef EC

typedef struct {void *base;u8 pad[48];u16 x,y;u8 pad2[48];u8 flag;u8 pad3[19];u32 a,b;u8 flag2;u8 pad4[55];u32 index;} Obj;
void func_080CE4E0(Obj *p);
u32 func_0805E634(void*);
void *func_080CD930(void*,void*,i32);
void func_080CE494(Obj*p,u32 a,u32 b){struct {u8 x,y,z,w;} pos; void *base;p->flag2=1;p->flag=1;do {}while((i32)(func_0805E634((u8*)p+56)<<29)>=0);base=p->base; func_080CD930(&pos,base,a);p->x=pos.x+8;p->y=pos.y;p->a=a;p->b=b;}
void func_080CDD20(void*,i32,void*,u16,i32,i32);
extern u8 D_0600F0F6[];
u32 func_080CE3D0(Obj*p);
u32 func_080CE390(Obj*p);
