#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void func_080C7D84(void *,i32);
i32 func_08000578(void *,i32);
void __4ToolUi(void *,i32);
i32 func_0800D918(void *);
void func_080CA624(i32,i32);
void func_08081DC8(void *p,i32 a){*(u32 *)((u8 *)p+4)=0x080E7118;func_080C7D84(p,a);}
typedef struct {i32 a,b,c,type,value;} Entry82;
void func_0808278C(i32 p,i32 i);
void func_08083664(void *p,i32 a);
void func_080837C4(void *p,i32 a);
