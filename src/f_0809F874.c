#include "prelude.h"
#undef EC

void *func_0809FFE0(u8*p,u32 i);
extern u32 D_08103D9C[][2];
i32 func_0809E504(i32);
i32 func_0809F874(i32 p,u32 i){i32 valid=0;if(i<=42)valid=1;if(!valid)return 0x08103BFC;switch(i){case 35:return func_0809E504(p+4);case 0:default:return D_08103D9C[i][0];}}
typedef struct {u16 a:10;u8 b:6;u16 c:10;u8 d:6;u16 e:10;u8 f:6;} __attribute__((packed,aligned(2))) InitA;
void func_080D314C(i32,void*,i32);
void *func_080A13C4(u8*p);
void *func_080A1424(u8*p);
