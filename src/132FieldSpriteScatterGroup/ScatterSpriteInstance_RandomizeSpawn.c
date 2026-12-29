#include "prelude.h"

#define ScatterSpriteInstance_RandomizeSpawn func_0803B208
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_080D0688(i32,i32);
i32 func_080D099C(void);
void ScatterSpriteInstance_RandomizeSpawn(void *p,i32 x,i32 y) {
 x += func_080D0688(func_080D099C(),240);
 *(i32*)((u8*)p+20)=x<<16;
 y += func_080D0688(func_080D099C(),160);
 *(i32*)((u8*)p+24)=y<<16;
 {u32 bits=func_080D099C(); u32 mask=144; mask &= bits; *(u16*)((u8*)p+16)=mask+96;}
}
typedef struct {i32 w[5];} Copy20;
void *func_0803B1E8(void *p,void *src,i32 x,i32 y);
u32 func_080D3330(void*);
void func_080D314C(void*,void*,u32);
void func_080D37D4(void*,void*);
void func_0803B44C(u8 *p,i32 i,void *src);
extern u8 D_080E7794[];
void *func_0803B490(i32 *p,i32 *src,i32 v);
