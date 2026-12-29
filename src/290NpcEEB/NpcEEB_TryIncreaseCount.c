#include "prelude.h"
#undef EC

typedef struct {u8 pad[20];u16 flags;u8 count;} Slots;
void func_0809DD0C();
void func_0809E8FC(Slots*p,u32 i);
i32 func_0809E908(Slots*p){u32 v=p->count; i32 result;if(v==10) result=0;else {p->count=v+1;result=1;}return result;}
i32 func_0809E8DC(Slots*p,u32 i);
void *func_0809E8C4(Slots*p);
