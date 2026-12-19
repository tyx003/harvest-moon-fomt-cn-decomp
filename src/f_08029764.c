#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 _0800F1A4(i32);
i32 func_0800DF34(i8*);
i32 func_0800ED0C(i32);
i32 func_0800F1E4(i32);
i8 func_0800F238(i32);
i32 func_0800F370(i32);
i32 func_0802A56C(void*);
void func_08031F44(void*,i32);
void _0802BA88(void*);
u16 func_0802B9DC(void*);
void func_080321C0(void*,i32);
void func_0805E594(void*,i32,i32);
void func_08028E10(void *p);
void func_08029764(u8*p){p[0xA4]=0;p[0x88]=0;func_08031F44(p,0x192);}
static inline void reset(u8*t,i32 z){*t=1;t+=2;*t=z;t++;*t=1;}
void func_0802A254(u8*p,i32 a,i32 b);
void func_0802B7BC(u8*p,i32 a);
