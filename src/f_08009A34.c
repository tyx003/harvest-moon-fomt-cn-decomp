/* 0x08009A34 (CN, 10 B code + 2 B padding) = US 0x08009A40:
 * returns 1 when *p != 0 else 0 via (x | -x) >> 31. */
#include "prelude.h"
#undef EC
u32 func_08009A34(u32 *p){ return (-*p | *p) >> 31; }
