#define SheepActorPose_ResolvePoseFromSavedAction func_08023DB4
#include "prelude.h"
#undef EC
extern u8 D_080F049C[];
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

/* identical to func_0802310C (matched), with its names changed by decomp.wtf */
#define F(p,t,o) (*(t *)((u8 *)(p)+(o)))
i32 func_0809B2E8(void*); i32 func_0809B2F4(void*); i32 func_0809B7C8(void*);
void func_0809B334(void*);i32 func_0809B87C(void*);
void func_08032118(void*,i32,i32); void func_0801FE58(void*,i32);
extern u8 D_080F049C[];
i32 SheepActorPose_ResolvePoseFromSavedAction(void*p){void*q=F(p,void*,0x34);switch(F(q,i32,0x28)){
default:return 0;case 0:return F(q,u8,0x2e);case 1:return (F(q,u8,0x2e)&127)?6:1;case 2:case 3:return 1;}}
u16 func_08023148(void*p,i32 i);
void sub_0802366A(void*p);
i32 func_08023458(void*p);
