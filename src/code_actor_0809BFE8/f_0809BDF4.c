#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_0809BC64();
static inline i32 pair(u32 a,u32 b){return -(i32)a | -(i32)b;}
u32 func_0809BD64(u8 *p);
static inline u8 *offset(u8 *p,i32 i){p+=12;return (u8 *)((u32)p+i);}
void func_0809BDF4(u8 *p){i32 i=func_0809BC64();u8 *q=p+i;u8 v=*q;if(v==0){*q=1;*offset(p,i)=v;}}
