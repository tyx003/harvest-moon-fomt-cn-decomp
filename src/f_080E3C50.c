#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void *func_080005D4(u32);
void *func_08032250(void *,i32,i32,i32,i32,i32,i32,u8);
void func_080AC294(void *,i32);
void func_08000608(void *);
extern u8 D_080E55E0[];
void *func_080E3C7C(i32 a);
void func_080E3C50(u8 *p,i32 flags) { func_080AC294(p+4,2); *(u32 *)p=(u32)D_080E55E0; if(flags&1)func_08000608(p); }
