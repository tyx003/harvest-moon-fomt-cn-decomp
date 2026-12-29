#include "prelude.h"
#undef EC

typedef struct { u16 a[4]; } EntryE9;
typedef struct { u8 kind:4; u8 rest:4; u8 pad[7]; } EmptyE9;
void func_0809E3C0(EntryE9 *p,i32 i,EntryE9 *s);
void func_0809E3CC(EmptyE9 *p,i32 i) {EmptyE9 e; i*=8; e.kind=0; i+=(i32)p; *(EmptyE9 *)i=e;}
void func_0809DD0C(void *,i32);
void func_080D314C(void *,const void *,u32);
u32 func_080D3330(const void *);
extern u8 D_08104160[];
typedef struct {u8 flag:1;u8 rest:7;} FlagsEA;
typedef struct {u8 a,b;u8 flag:1;u8 rest:7;} TailEA;
static inline void SetEA(u8 *p,u8 *s) {u8 *q=p+36; *q=*s; q++;*q=0; ((FlagsEA *)(p+38))->flag=0;}
void *func_0809E4A4(u8 *p,u8 *s,i32 n);
i32 func_0809DE20(void *,i32);
i32 func_080D0688(i32,i32);
i32 func_080D099C(void *);
typedef struct {u8 a:5;u8 flag:1;u8 b:2;} FlagsE7;
void func_0809E1D8(u8 *p);
