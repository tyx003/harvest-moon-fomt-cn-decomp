#include "prelude.h"
#undef EC

typedef struct { u32 a:24; u32 b:2; u32 c:3; u32 d:3; } Flags;
void func_0809FDDC(Flags *p, u32 v) { p->c=v; }
