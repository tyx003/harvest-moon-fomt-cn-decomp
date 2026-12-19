#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

/* identical to func_080AD8D4 (matched), with its names changed by decompdecomp */
void func_080D314C(void*,const void*,u32);
i32 func_0803A638(i32,i32,i32,i32,i32);u8 *func_080A40D0(i32);
u8 *func_080E0C4C(u8*,u8*,u32*,i32,i32);
void func_0801FA70(u8*p,i32 i){p+=i*132;p[0x23d]=0;}
void func_080AD87C(u8*p,void*s,i32 i,u8 v);
i32 func_080AD858(i32 unused,i32 a);
typedef struct {u8 season:2,day:5,rest:1;} DateDB;
i32 func_080AD964(DateDB*d);
