/* HMcn semantic names: generated ABI aliases */
#define SceneContext_Destroy func_080086C4
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void func_080E2F58(void *,i32);void func_080CDBD4(void *);
void func_0809215C(void *p,i32 a);
typedef struct {u32 a,vt;i32 base;u8 pad[0x8c];u8 flag;u8 pad2[0x63];i32 x,y,z,state;} O926;
void *func_0809210C(O926 *p);
void func_08050A98(void *,i32);void func_080942D8(void *,i32);void func_080CFB70(u32);void func_08093D2C(void *,i32);void SceneContext_Destroy(void *,i32);
void func_08092DD4(void *p,i32 a){void *q;u32 *v;*(u32 *)((u8 *)p+8)=0x080E7224;*(u32 *)((u8 *)p+4)=0x080E7330;func_08050A98((u8 *)p+0x1D0,2);q=*(void **)((u8 *)p+0x1C8);if(q)func_080942D8(q,3);v=(u32 *)((u8 *)p+8);*v=0x080E733C;func_080CFB70(0x080E733C);func_08093D2C(v,0);SceneContext_Destroy(p,a);}
i32 func_08090FA2(u32 a,u32 b,u32 c,u32 d);
