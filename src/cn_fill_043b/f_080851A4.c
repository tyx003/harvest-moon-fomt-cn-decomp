#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void func_080C7D84(void *,i32);void func_080E2F58(void *,i32);
u32 func_080D092E(i32,i32);
void func_080CDBD4(void *);i32 func_0800BDD4(i32);
void func_080851A4(void *p,i32 a){*(u32 *)((u8 *)p+4)=0x080E7160;func_080C7D84(p,a);}
u32 func_08085A3C(i32 unused,i32 a);
void func_08087E44(void *p,i32 a);
void *func_08087DEC(void *p);
