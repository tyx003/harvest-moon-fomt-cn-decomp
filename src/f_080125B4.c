#include "prelude.h"

i32 D_0809F874(i32,u32);
void D_08050BF4(void *,i32);
void func_080125B4(void *p,u32 index){
 void *base=*(void **)((u8 *)p+4);
 void *a=*(void **)((u8 *)base+0xAC);
 if(a){
 void *b=*(void **)((u8 *)base+0x8C);
 if((*(u8 *)((u8 *)b+0x2210)<<28)<0){
 i32 r=D_0809F874((i32)((u8 *)b+0x1CD4),index);
 D_08050BF4(a,r);
 }
 }
}
