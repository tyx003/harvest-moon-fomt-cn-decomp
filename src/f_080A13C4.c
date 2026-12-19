#include "prelude.h"
#undef EC

typedef struct {u16 a:10;u8 b:6;u16 c:10;u8 d:6;u16 e:10;u8 f:6;} __attribute__((packed,aligned(2))) InitA;
void *func_080D314C(void*,const void*,u32);
static inline void copyA(u8*p,void*x,u32 flag){func_080D314C(p,x,6);p[6]=flag;}
static inline void initA(InitA*x,u32 a,u32 b,u32 c,u32 d,u32 e){x->a=a;x->b=b;x->c=c;x->d=d;x->e=e;}
void *func_080A13C4(u8*p){InitA x;initA(&x,41,56,2,8,1);copyA(p,&x,0);return p;}
void *func_080A1424(u8*p);
