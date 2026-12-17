#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void func_080C7D84(void *, i32);
void func_08080094(void *p,i32 a) { *(u32 *)((u8 *)p+4)=0x080E70C4; func_080C7D84(p,a); }
i32 func_08080058(void);
void func_08080056(void);
void func_08080054(void);
