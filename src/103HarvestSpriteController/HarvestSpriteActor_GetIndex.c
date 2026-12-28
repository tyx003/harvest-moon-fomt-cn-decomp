#define HarvestSpriteActor_GetIndex func_080349D4
/* 0x080349D4 (CN, 6 B code + 2 B padding) = US 0x08034C54: return p[0x30]. */
#include "prelude.h"
#undef EC
u8 HarvestSpriteActor_GetIndex(u8 *p){ return p[0x30]; }
