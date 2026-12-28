#define SheepActorPose_LookupAnimationForPose func_08023DF0
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

#define F(p,t,o) (*(t *)((u8 *)(p)+(o)))
i32 func_0809B2E8(void*);i32 func_0809B2F4(void*);i32 func_0809B914(void*);i32 func_0809B938(void*);
extern u8 D_080F0694[];
static inline u16 lookup4070(void *p,i32 i,u32 flag){u8 *table;u32 offset;
    table=D_080F0694; i*=2;
    if(flag) offset=i+42;
    else if((u8)func_0809B938(F(p,void*,0x34))) offset=i+28;
    else offset=i+func_0809B914(F(p,void*,0x34))*14;
    return *(u16*)(table+offset);
}
u16 SheepActorPose_LookupAnimationForPose(void *p,i32 i){u32 flag=0;if((u8)func_0809B2E8(F(p,void*,0x34))){i32 v=func_0809B2F4(F(p,void*,0x34));flag=(u32)(-v|v)>>31;}return lookup4070(p,i,flag);}
