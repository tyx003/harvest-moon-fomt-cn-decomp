#include "prelude.h"
#undef EC

typedef struct {u8 pad[20];u16 flags;u8 count;} Slots;
void func_0809DD0C();
void func_0809E8FC(Slots*p,u32 i);
i32 func_0809E908(Slots*p);
i32 func_0809E8DC(Slots*p,u32 i);
void *func_0809E8C4(Slots*p){func_0809DD0C(p);p->flags=0;p->count=0;return p;}
