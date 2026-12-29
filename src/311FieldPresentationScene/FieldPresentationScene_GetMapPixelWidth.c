#include "prelude.h"
#undef EC

void func_080D314C(void*,const void*,u32);
i32 func_0803A638(i32,i32,i32,i32,i32);u8 *func_080A40D0(i32);
u8 *sub_080E0ECC(u8*,u8*,u32*,i32,i32);
void func_080AD55C(u8*p,i32 i);
void func_080AD504(u8*p,void*s,i32 i,u8 v);
i32 func_080AD4E0(i32 unused,i32 a){u8*p=func_080A40D0(func_0803A638(a,1,0,0,0));return *(u16*)(p+32)*8;}
typedef struct {u8 season:2,day:5,rest:1;} DateDB;
i32 func_080AD5EC(DateDB*d);
