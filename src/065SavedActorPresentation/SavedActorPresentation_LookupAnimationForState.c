#define SavedActorPresentation_LookupAnimationForState func_08020EA0
#include "prelude.h"
#undef EC
u16 SavedActorPresentation_LookupAnimationForState(void *object, i32 index);
extern u16 D_080F0168[];
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

#define F(p,t,o) (*(t *)((u8 *)(p)+(o)))
void func_08021390(void *out, void *p);
u32 func_08021138(void *p);
i32 func_08020FF8(void *p);
extern i32 func_0809B56C(i32);
extern u16 D_080F0168[];
u16 SavedActorPresentation_LookupAnimationForState(void *p,i32 i) {
 u8 *table=(u8 *)D_080F0168;
 i*=2; if(func_0809B56C(F(p,i32,0x34))==1) i+=26;
 return *(u16 *)(table+i);
}
