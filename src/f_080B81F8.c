#include "prelude.h"
#include "gbaio.h"
#undef EC

extern i32 func_080088E4(void *); extern i16 *func_08008920(void *); extern i32 func_08008928(void *); extern i32 func_08008948(void *); extern i32 func_08008954(void *); extern void func_08008EC0(i32,i32,i32); extern void func_08050AC8(i32,i32,i32,i16*,i32,i32,i32);static inline u16 set(u16 *p,u16 v){*p=v;return *p;}void func_080B81F8(u8 *arg0){u16 tmp; i32 z; i32 a,b,d,f; i16*c; *func_08008920(arg0)=(*(u16 *)&tmp=0x1F40,z=0,tmp); func_08008920(arg0)[5]=(*(u16 *)&tmp=0x1F45,tmp); func_08008920(arg0)[6]=(*(u16 *)&tmp=0x1E43,tmp); func_08008920(arg0)[7]=(*(u16 *)&tmp=0x1D46,tmp); func_08008EC0(0,(MEM_VRAM + 0xBFE0),0x20); a=*(i32*)(arg0+0x718);b=func_080088E4(arg0);d=func_08008928(arg0);c=func_08008920(arg0);f=func_08008948(arg0); func_08050AC8(a,b,d,c,f,func_08008954(arg0),z);arg0[0xDD]=1;arg0[0x9D]=1;}
