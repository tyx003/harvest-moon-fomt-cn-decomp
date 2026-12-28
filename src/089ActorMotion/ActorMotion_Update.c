#include "prelude.h"
#define ActorMotion_Update func_0802B7BC
#define ActorMotion_AdvanceMotionState func_0802B808
#define ActorMotion_SelectAnimation func_0802B9DC
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_0800F170(i32);
i32 func_0800DF34(i8*);
i32 func_0800ED0C(i32);
i32 func_0800F1E4(i32);
i8 func_0800F238(i32);
i32 func_0800F370(i32);
i32 func_0802A56C(void*);
void func_08031F44(void*,i32);
void ActorMotion_AdvanceMotionState(void*);
u16 ActorMotion_SelectAnimation(void*);
void func_080321C0(void*,i32);
i32 func_080D30C8(void*,i32);
i32 func_0805E594(void*,i32,i32);
void func_08028E10(void *p);
void func_08029764(u8*p);
static inline void reset(u8*t,i32 z){*t=1;t+=2;*t=z;t++;*t=1;}
void func_0802A254(u8*p,i32 a,i8 b);
void ActorMotion_Update(u8*p,i32 a){if(p[0x58]==0){if(p[0x54]){u16 n;ActorMotion_AdvanceMotionState(p);n=ActorMotion_SelectAnimation(p);if(*(u16*)(p+0x22)!=n)func_08031F44(p,n);}}else p[0x58]=0;func_080321C0(p,a);}
