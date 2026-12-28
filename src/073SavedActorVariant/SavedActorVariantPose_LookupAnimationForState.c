#define SavedActorVariantPose_LookupAnimationForState func_08021D1C
#include "prelude.h"
#undef EC
u16 SavedActorVariantPose_LookupAnimationForState(void *object, i32 index);
extern u16 D_080F020C[];
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

#define F(p,t,o) (*(t *)((u8 *)(p)+(o)))
i32 func_0809AC68(i32);
i32 func_0809B648(i32);
i32 func_080220B4(i32);
i32 func_080220C8(i32);
void func_08032250(void *,i32,i32,i32,i32,i32,i32);
extern u16 D_080F020C[];
extern u32 D_080E58F4;
i32 func_08021EE8(void *p);
i32 func_08021E68(void *p);
u16 SavedActorVariantPose_LookupAnimationForState(void *p,i32 i){u16 *t=D_080F020C;return t[func_0809B648(F(p,i32,0x34))*7+i];}
void *func_0802203C(void *p,i32 a,i32 b);
