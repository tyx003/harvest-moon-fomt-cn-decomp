#include "prelude.h"
#undef EC

typedef struct {u32 a;u16 b;} Entry;
void *func_080005D4(i32);
static inline void Init(Entry*p){p->a=0;p->b=0;}
void *func_080AD638(void *arg0){Entry*p=func_080005D4(32);Init(p);Init(p+1);Init(p+2);Init(p+3);*(void**)arg0=p;return arg0;}
