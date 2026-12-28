#define SheepActorPose_ApplyPoseState func_08023D44
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

/* identical to func_0802309C (matched), with its names changed by decomp.wtf */
i32 func_08023DF0();
i32 func_08023E50(void*,i32);
void func_08031F44(void*,i32);
void func_08031F2C(void*,i32);
void func_0801FE14(void*,i32);
void func_08032118(void*,i32,i32);
void func_0803215C(void*);
void SheepActorPose_ApplyPoseState(void *p,i32 a,i32 b) {
i32 n;
n=func_08023DF0(p); if (*(u16*)((u8*)p+0x22)!=n) func_08031F44(p,n);
if (*((u8*)p+0x20)!=b) func_08031F2C(p,b);
func_0801FE14(p,func_08023E50(p,a));
if(a!=*((u8*)p+0x38)){n=-1;if(a==4)n=8;if(n>=0)func_08032118(p,n,1);else func_0803215C(p);}
*((u8*)p+0x38)=a;
}
