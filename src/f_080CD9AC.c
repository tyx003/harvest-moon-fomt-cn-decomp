#include "prelude.h"
#undef EC

extern void func_080CCD88(void *); extern u8 D_080E7A0C[];
static inline void init(u32 *p){*p=0;}
void *func_080CD9AC(u8 *p){func_080CCD88(p);*(void **)(p+4)=D_080E7A0C; init((u32*)(p+140));init((u32*)(p+144));init((u32*)(p+148)); return p;}
