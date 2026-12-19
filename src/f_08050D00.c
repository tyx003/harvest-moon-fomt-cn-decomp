#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_080D0706(i32,i32); static inline u32 wrap(u32 v,u32 n){if(v>n-1)v=func_080D0706(v,n);return v;} void func_08050D00(u8*p,u32 a,u32 b){*(u16*)(p+22)=wrap(b,3);*(u16*)(p+20)=wrap(a,28);p[25]=0;}
