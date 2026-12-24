/* HMcn semantic names: generated ABI aliases */
#define SceneContext_Destroy func_080086C4
#include "prelude.h"
#undef EC
extern u8 D_080E4E68[];
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

/* identical to func_080E1574 (matched), with its names changed by decomp.wtf */
extern u8 D_080E4E68[];
extern void func_08076A44(void*,i32);
extern void SceneContext_Destroy(void*,i32);
extern void func_080D30CC(void*,i32,i32);
#define F(p,o) (*(u32*)((u8*)(p)+(o)))
static inline void walk(void *p,u32 off,u32 stride) {
 u8 *base=(u8*)p+off;
 u8 *end=base+(F(base,0)*stride+4);
 u8 *it=(u8*)p+off+4;
 while(it!=end) it+=stride;
}
void func_080E14F4(void*p,i32 f);
void func_080E13B8(void*p,i32 f);
void func_080E18BC(void*p,i32 f){void*q;u8 *base=(u8*)p+0x124;u8 *end=base+(F(base,0)*8+4);u8 *it=(u8*)p+0x128;u32 vt=(u32)D_080E4E68;while(it!=end)it+=8;F(p,12)=vt;q=*(void**)((u8*)p+8);if(q)func_080D30CC(q,3,F((void*)F(q,0x5b4),8));SceneContext_Destroy(p,f);}
