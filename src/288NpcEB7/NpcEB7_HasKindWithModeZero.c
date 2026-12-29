#include "prelude.h"

u32 StringLength(void*);
void memcpy_(void*,void*,u32) asm("memcpy");
void sub_0809E304(void*);
typedef struct {u8 pad[20];u8 kind:4;u8 mode:3;u8 flag:1;u8 extra:1;u8 rest:7;} LocalStatus;
u32 func_0809E5A8(void *p){u32 result=0;u32 v=((u8*)p)[20];if((v<<28)!=0){u32 mask=0x70;mask&=v;if(!mask)result=1;}return result;}
void *func_0809E584(LocalStatus*p);
void func_0809E5E0(LocalStatus*p,u32 kind);
void func_0809E558(u8*p,void*s);
