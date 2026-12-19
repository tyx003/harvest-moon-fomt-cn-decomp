#include "prelude.h"
#undef EC

typedef struct { u16 a[4]; } EntryE9;
typedef struct { u8 kind:4; u8 rest:4; u8 pad[7]; } EmptyE9;
void func_0809E3C0(EntryE9 *p,i32 i,EntryE9 *s) {p[i]=*s;}
void func_0809E3CC(EmptyE9 *p,i32 i);
void func_0809DD0C(void *,i32);
void func_080D314C(void *,const void *,u32);
u32 func_080D3330(const void *);
extern u8 D_08104160[];
void *func_0809E4A4(u8 *p,u8 *s,i32 n);
i32 func_0809DE20(void *,i32);
i32 func_080D0688(i32,i32);
i32 func_080D099C(void *);
void func_0809E1D8(u8 *p);
