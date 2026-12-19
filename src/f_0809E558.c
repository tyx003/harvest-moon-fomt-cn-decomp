#include "prelude.h"
#undef EC

u32 func_080D3330(void*);
void func_080D314C(void*,void*,u32);
void func_0809DD0C(void*);
typedef struct {u8 pad[20];u8 kind:4;u8 mode:3;u8 flag:1;u8 extra:1;u8 rest:7;} LocalStatus;
u32 func_0809E5A8(void *p);
void *func_0809E584(LocalStatus*p);
void func_0809E5E0(LocalStatus*p,u32 kind);
void func_0809E558(u8*p,void*s){u8*d=p+20;u32 n=func_080D3330(s);if(n>12)n=12;func_080D314C(d,s,n);d[n]=0;}
