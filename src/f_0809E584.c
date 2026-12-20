#include "prelude.h"
#undef EC

u32 func_080D3330(void*);
void memcpy_(void*,void*,u32) asm("memcpy");
void func_0809DD0C(void*);
typedef struct {u8 pad[20];u8 kind:4;u8 mode:3;u8 flag:1;u8 extra:1;u8 rest:7;} LocalStatus;
u32 func_0809E5A8(void *p);
void *func_0809E584(LocalStatus*p){func_0809DD0C(p);{i32 zero=0; i32 mask;u32 v; ((u8*)p)[20]=zero;v=((u8*)p)[21];mask=zero-2;mask&=v;((u8*)p)[21]=mask;}return p;}
void func_0809E5E0(LocalStatus*p,u32 kind);
void func_0809E558(u8*p,void*s);
