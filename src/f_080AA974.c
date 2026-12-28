#include "prelude.h"
#undef EC

i32 func_0800BEF4(i32); i32 func_0800C540(i32); i32 func_0800CE44(i32); i32 GameDate_GetEffectiveSeason(i32);
i32 func_0803A638(i32,i32,i32,i32,i32);
i32 func_080AA974(void *p) {
 i32 a,b,c,d;
 a=GameDate_GetEffectiveSeason(*(i32 *)((u8*)p+0x94)+0x10);
 b=func_0800BEF4(*(i32 *)((u8*)p+0x94)+0x1F4);
 c=func_0800C540(*(i32 *)((u8*)p+0x94)+0x410);
 d=func_0800CE44(*(i32 *)((u8*)p+0x94)+0x5F0);
 return func_0803A638(*(i32*)p,a,b,c,d);
}
u16 func_080AA960(i32 a,u8 b);
void func_080AA954(void *p);
void func_080AA948(void *p);
