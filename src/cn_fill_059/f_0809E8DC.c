#include "prelude.h"
#undef EC

typedef struct {u8 pad[20];u16 flags;u8 count;} Slots;
void func_0809E8FC(Slots*p,u32 i);
i32 func_0809E8DC(Slots*p,u32 i){u32 mask=1<<i;if(i<p->count && !(p->flags&mask))return 1;return 0;}
