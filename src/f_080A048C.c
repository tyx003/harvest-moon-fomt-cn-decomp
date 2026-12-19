#include "prelude.h"
#undef EC

static inline const u32 *minptr(const u32*a,const u32*b){return *a>*b?b:a;}
typedef struct __attribute__((packed,aligned(2))) {u32 pad:6,b:7,rest:3;} SmallB;
void func_080A048C(SmallB*p,i32 d){u32 a=p->b+d,b=127;p->b=*minptr(&a,&b);}
