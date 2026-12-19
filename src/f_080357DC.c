#include "prelude.h"

extern u8 func_0803570C(void*); extern void func_08032118(void*,i32,i32);
typedef struct __attribute__((packed,aligned(2))) {u32 id:10; i32 x:16; i32 y:16;} Pos;
typedef u8 (*Fn1)(void*); typedef void (*Fn2)(void*,i32);
void func_080357DC(void *p, Pos *q) {i32 d; i32 cur; i32 c2; void **v;
if (*(u16*)((u8*)p+4)!=q->id) return;
cur=*(i16*)((u8*)p+10); d=q->x-cur; if(d<0)d=-d; if(d>151)return;
c2=*(i16*)((u8*)p+14); d=q->y-c2; if(d<0)d=-d; if(d>111)return;
if(func_0803570C(p))return; v=*(void***)((u8*)p+20); if(((Fn1)v[10])(p))return;
func_08032118(p,2,0); *((u8*)p+63)=120; v=*(void***)((u8*)p+20); ((Fn2)v[15])(p,1);}
