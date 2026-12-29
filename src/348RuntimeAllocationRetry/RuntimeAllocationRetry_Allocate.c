/* HMcn semantic names: generated ABI aliases */
#define DiaryMenu_SceneCtor func_08004B70
#define EntryName_ProfileSceneCtor func_08004C60
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct O { void **vt; } O;
void *func_080005D4(u32);
O *DiaryMenu_SceneCtor(void *);
O *EntryName_ProfileSceneCtor(void *);
void func_080D30CC(O *,i32,void *);
i32 func_080CFA7C(i32);
void func_080D30C4(void *);
extern void *D_03000CD4;
i32 func_080D3378(i32 a) { i32 result; do {void *p=D_03000CD4; if(!p) for(;;){} func_080D30C4(p); result=func_080CFA7C(a);}while(!result); return result; }
