/* HMcn semantic names: generated ABI aliases */
#define IntrusiveTaskList_NodeDestroy func_080098B4
#include "prelude.h"
#undef EC
extern u8 D_080E6C88[], D_080E7894[];
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern u8 D_080E6C88[],D_080E7894[];
void IntrusiveTaskList_NodeDestroy(void *,i32);
i32 func_080D0C9E(i32,i32);
void *func_0804EBA4(void *p,i32 a,i32 b,i16 c,i32 d,i32 e);
void func_0804EBC8(void *p,i32 a) { *(void**)((u8*)p+8)=D_080E6C88; IntrusiveTaskList_NodeDestroy(p,a); }
void func_0804EC44(void *p,i32 a);
void WriteDecimalTiles1x2(i32 arg0,i16 *arg1,u32 arg2,i32 pal,i32 stride);
