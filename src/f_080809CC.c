#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void func_080C7D84(void *,i32);
void func_080809CC(void *p,i32 a) { *(u32 *)((u8 *)p+4)=0x080E70E0; func_080C7D84(p,a); }
void func_08000578(void *,i32);
void func_080D3368(void *,i32,i32);
void func_0808096C(void *p,i32 a);
void func_0808093C(void *p,i32 a);
extern i32 D_080FE948[][2]; extern u8 D_080FE9C0[];
void __7ArticleUi(void *,i32); i32 func_0800DD60(void *); void func_080CA624(i32,i32);
void func_08080C80(i32 p,i32 i);
