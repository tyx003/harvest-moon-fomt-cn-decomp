#include "prelude.h"
#undef EC

typedef struct __attribute__((packed)) {u32 a:6;u32 rest:2;} SmallA;
static inline const u32 *minptr(const u32*a,const u32*b){return *a>*b?b:a;}
void func_080A0454(SmallA*p,i32 d){u32 a=p->a+d,b=63;p->a=*minptr(&a,&b);}
