#include "prelude.h"
#undef EC
extern i32 D_080FD810[][2];
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void func_0800DC88(void *,i32);
i32 func_0800DDB4(void *);
void func_080CA3FC(void *,i32);
void func_080C7D98(void *,i32);
extern i32 D_080FD810[][2];
void func_0807E084(void *p,i32 i) { u8 v; func_0800DC88(&v,D_080FD810[*(i32*)((u8*)p+i*4+0x2a8)][0]); func_080CA3FC(p,func_0800DDB4(&v)); }
void func_0807E070(void *p,i32 a);
