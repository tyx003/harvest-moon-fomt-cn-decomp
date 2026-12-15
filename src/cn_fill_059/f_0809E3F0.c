#include "prelude.h"
#undef EC

void func_080D314C(void*,void*,u32);void func_0809DD0C(void*,void*);i32 func_080D3330(u8*);
typedef struct {u16 a:10;u16 b:6;u16 c:10;u16 d:6;u16 e:10;} __attribute__((packed,aligned(2))) Field;
static inline void Init(u32 a,u32 b,u32 c,Field*p){p->a=a;p->b=b;p->c=c;p->d=b;p->e=c;}
static inline void Copy(u8*p,void*s,i32 *z){*z=0;func_080D314C(p,s,6);p[6]=*z;}
typedef struct {u8 a:2;u8 b:5;u8 c:1;} __attribute__((packed)) Flags;static inline void Clear(u8*p){Flags*f=(Flags*)p;f->a=0;f->b=0;}
void *func_0809E3F0(u8 *arg0){u8 buf[8];Field rec[1];Field *r=rec;i32 zero;
Init(29,36,1,r);
Copy(buf,rec,&zero);func_0809DD0C(arg0,buf);
{u8 *dst=arg0+20;u8 *src=(u8*)0x08103BFC;u32 n=func_080D3330(src);if(n>12)n=12;func_080D314C(dst,src,n);dst[n]=zero;}
Clear(arg0+36);arg0[37]=0;return arg0;}
