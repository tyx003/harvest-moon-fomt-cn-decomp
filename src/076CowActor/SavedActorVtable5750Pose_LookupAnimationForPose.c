#define SavedActorVtable5750Pose_LookupAnimationForPose func_08023148
#include "prelude.h"
#undef EC
extern u8 D_080F049C[];
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

#define F(p,t,o) (*(t *)((u8 *)(p)+(o)))
i32 func_0809B2E8(void*); i32 func_0809B2F4(void*); i32 func_0809B7C8(void*);
void func_0809B334(void*);i32 func_0809B87C(void*);
void func_08032118(void*,i32,i32); void func_0801FE58(void*,i32);
extern u8 D_080F049C[];
i32 func_0802310C(void*p);
u16 SavedActorVtable5750Pose_LookupAnimationForPose(void*p,i32 i){u32 flag=0;u8 *table;u32 offset;
if((u8)func_0809B2E8(F(p,void*,0x34))) {i32 v=func_0809B2F4(F(p,void*,0x34));flag=(u32)(-v|v)>>31;}
table=D_080F049C;i*=2;
if(flag)offset=i+42;else offset=i+func_0809B7C8(F(p,void*,0x34))*14;
return *(u16*)(table+offset);}
void sub_0802366A(void*p);
i32 func_08023458(void*p);
