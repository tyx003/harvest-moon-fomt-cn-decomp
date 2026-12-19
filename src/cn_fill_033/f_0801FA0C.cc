#include "prelude.h"

extern "C" void func_0803AE3C(void *,i32);
static inline void destroy(void *p){if(p)func_0803AE3C(p,3);}

/* setter (36 B) + the 4-byte getter at 0x0801FA30 that the CN block tail includes */
extern "C" void func_0801FA0C(u8 *p){void **slot=(void **)(p+0x107c);void *zero=0;if(zero!=*slot)destroy(*slot);*slot=zero;}

extern "C" u32 func_0801FA30(u8 *p){return *(u32 *)(p+4);}
