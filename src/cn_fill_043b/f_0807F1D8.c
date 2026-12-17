#include "prelude.h"
#undef EC
typedef struct { u32 a,vt; u8 pad[0x69c]; u8 flag; u8 pad2[0x63]; u32 state; u8 flag2; } Object0807D1A8;
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void func_080C7D84(void *,i32);
void func_080C7990(void *,i32);
i32 func_0807EA68(i32 *,i32);
i32 func_08000394(i32);
void func_0807F1D8(void *p,i32 a) { *(u32 *)((u8 *)p+4)=0x080E70A8; func_080C7D84(p,a); }
void *func_0807F1A4(Object0807D1A8 *p,i32 a);
i32 *func_0807F174(i32 *p,i32 *q);
void func_0807FE4C(void);
