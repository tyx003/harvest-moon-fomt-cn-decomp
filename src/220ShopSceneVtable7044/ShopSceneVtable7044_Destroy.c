#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void func_080C7D84(void *,i32);
void func_080C7990(void *,i32);
void __4ToolUi(void *,i32);
i32 func_0800D918(void *);
void func_080CA624(void *,i32);
extern i32 D_080FDE24[][2];
void func_0807CD30(void *p,i32 a) { *(u32*)((u8*)p+4)=0x080E7044; func_080C7D84(p,a); }
void func_0807CD44(void *p,i32 i);
void *func_0807CCFC(void *p,i32 a);
void *func_0807D92C(void *p,i32 a,i32 b);
