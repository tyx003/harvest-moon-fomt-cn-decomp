#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_080D30C8(void*,i32);
void func_0805E594(i32*,i32,i32);
static inline void reset(u8*t,i32 z){*t=1;t+=2;*t=z;t++;*t=1;}
static inline void animate(u8*q,i32 a){void*v=**(void***)q;i32 n=func_080D30C8(v,*(i32*)((u8*)*(void**)v+100));func_0805E594((i32*)(q+180),n,a);reset(q+200,0);}
void func_0802A254(u8*p,i32 a,i32 b){u8*t=p+136;u8*q;*t=1;if(b==1)t[1]=1;else if(b==0)t[1]=0;q=*(u8**)(p+16);if(q)animate(q,a);}
