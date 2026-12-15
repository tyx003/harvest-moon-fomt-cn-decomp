#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void func_080D314C(void*,const void*,u32);
i32 sub_0803A8B8(i32,i32,i32,i32,i32);u8 *func_080A40D0(i32);
u8 *func_080E0620(u8*,u8*,u32*,i32,i32);
void func_080AD55C(u8*p,i32 i);
void func_080AD504(u8*p,void*s,i32 i,u8 v);
i32 func_080AD4E0(i32 unused,i32 a);
typedef struct __attribute__((packed)) {u8 season:2,day:5,rest:1;} DateDB;
i32 func_080AD5EC(DateDB*d){u32 a=d->season;u32 b=d->day;u32 v=a*30+b;u8*start=(u8*)0x0810703e;u8*end=start+25;u8*p=func_080E0620(start,end,&v,0,0);i32 r=0;if(p!=end&&v>=*p)r=1;return r;}
