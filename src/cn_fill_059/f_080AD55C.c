#include "prelude.h"
#undef EC

/* identical to func_080AD55C (matched), with its names changed by decompdecomp */
void func_080D314C(void*,const void*,u32);
i32 sub_0803A8B8(i32,i32,i32,i32,i32);u8 *GetMapHeader(i32);
u8 *sub_080E0ECC(u8*,u8*,u32*,i32,i32);
void func_080AD55C(u8*p,i32 i){p+=i*132;p[0x23d]=0;}
void func_080AD504(u8*p,void*s,i32 i,u8 v);
i32 func_080AD4E0(i32 unused,i32 a);
typedef struct {u8 season:2,day:5,rest:1;} DateDB;
i32 func_080AD5EC(DateDB*d);
