#define AnimalBehaviorVtable68FC_UpdateExitMovement func_08038F98
#include "prelude.h"

static inline void setpt(i16*p,i32 x,i32 y){i32 a=x;i32 b=y;i16*q=p;q[0]=a;p[1]=b;}
static inline i32 getx(i16*p){i16*q=p;return q[0];}
typedef struct {u8 pad[16];u16 count;} Q;
typedef struct {u16 a,b,kind,c,d;i16 x;u16 e;i16 y;u8 pad[16];u8 flag;u8 pad2[19];Q*q;} O;
void func_0801FCCC(void*,i32);
static inline void tailcall(void*p){void*q=p;func_0801FCCC(q,0x234);} void func_08031F2C(void*); i32 func_08038F54(i32,i32); void func_0809BAD0(void*,void*); i32 func_080AB1C0(i32); i32 func_080AB678(i32,i32,i32,i32,i32,i32);
void AnimalBehaviorVtable68FC_UpdateExitMovement(void*a,O*p,i32 arg){
i32 count;u16*pc;Q*q;u16 kind;i32 dx,dy;i16 rect[2];i16*rq;i32 x1,x2,d,r;u8*b;i32 buf; i32 flag;
q=p->q;pc=&q->count;count=*pc;if(count)count--;kind=p->kind;dx=p->x;dy=p->y;
if(dy>0x160){setpt(rect,0x108,0x2D0);}else{setpt(rect,0x154,-16);}
rq=rect;x1=getx(rq);x2=rq[1];
if(kind==2){d=x1-dx;if(d<0)d=-d;if(d<=15){d=x2-dy;if(d<0)d=-d;if(d<=15)goto tail;}
if(count==0){if(func_08038F54(dx,dy)<<24){r=0;if(dy>=x2)r=1;if(p->flag!=r)func_08031F2C(p);}else{b=(u8*)p;b+=32;flag=*b;r=func_080AB678(dx,dy,x1,x2,arg,flag);if(*b!=r)func_08031F2C(p);}count=func_080AB1C0(30)+1;}*pc=count;return;}
tail:tailcall(p);func_0809BAD0(q,&buf);
}
