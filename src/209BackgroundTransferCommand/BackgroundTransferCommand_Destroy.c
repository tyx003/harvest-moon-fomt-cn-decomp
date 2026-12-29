/* HMcn semantic names: generated ABI aliases */
#define IntrusiveTaskList_NodeDestroy func_080098B4
#include "prelude.h"
#undef EC
extern u8 D_080E6F98[];
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern u8 D_080E6F98[];
extern i32 D_080FC070[][2];
void IntrusiveTaskList_NodeDestroy(void *,i32);
void func_080758E4(void *,i16);
void func_080E2608(i32,i32,i32,i32,i32);
i32 func_08074F90(i32,i32,i32,i32,i32);
void func_08075A48(void *p,i32 a) { *(void **)((u8*)p+8)=D_080E6F98; IntrusiveTaskList_NodeDestroy(p,a); }
void func_08075A14(void *p,i32 a);
void func_08075744(i32 *p,i32 a,i32 b,i32 c,i32 d);
void func_080752EC(i32 a,i32 b,i32 c,i32 i);
