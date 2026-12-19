#include "prelude.h"
#undef EC

typedef struct {u32 a:10,b:6,c:10,d:6,e:10;} __attribute__((packed,aligned(2))) W;
typedef struct {u8 a,b,c,d;} Entry;
extern Entry D_08103BE0[];
void *func_080D314C(void*,const void*,u32);
static inline void Setup(W *p,u32 kind,u32 x,u32 y){p->a=kind;p->b=x&63;p->c=x>>6;p->d=y&63;p->e=y>>6;}
static inline void SetupEmpty(W *p, u32 kind, u32 *tail) { p->a=kind; *tail=0; p->b=0; p->c=0; p->d=0; p->e=0; }
void *func_0809E23C(void *arg0,u32 arg1){W w;u32 v0,v1;u8 v2;Entry *e;u32 off;Entry *base;
if(arg1<=6){base=D_08103BE0;off=arg1<<2;e=(Entry*)((u8*)base+off);v0=e->a;v1=e->b;Setup(&w,28,v0,v1);v2=e->c;func_080D314C(arg0,&w,6);((u8*)arg0)[6]=v2;}else{u32 zero;SetupEmpty(&w,28,&zero);func_080D314C(arg0,&w,6);((u8*)arg0)[6]=zero;}return arg0;}
