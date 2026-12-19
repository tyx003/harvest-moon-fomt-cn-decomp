#include "prelude.h"
#undef EC

extern u32 D_03000450[];
u32 func_080D07C4(u32 i, u32 v) { u32 *p = D_03000450; u32 old; p = (u32 *)((char *)p - -(i * 4)); old = *p; *p = v; return old; }
