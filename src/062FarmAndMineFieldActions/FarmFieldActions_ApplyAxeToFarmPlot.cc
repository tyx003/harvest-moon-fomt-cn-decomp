/* HMcn semantic names: generated ABI aliases */
#define FarmFieldActions_ApplyAxeToFarmPlot func_0801CA78
#include "prelude.h"

extern "C" {
i32 D_0800A344(i32,i32);
i32 _call_via_r1(void *,i32);
i32 D_0800AF3C(i32 *,i32 *,i32 *);
void D_080AA108(i32,i32,i32,i32,i32);
}
static inline i32 valid(i32 x,i32 y){return x>=0 && y>=0 && x<=42 && y<=24;}
static inline i32 get(i32 base, i32 x, i32 y){return valid(x,y)?base+(x+43*y)*4:0;}
extern "C" i32 FarmFieldActions_ApplyAxeToFarmPlot(void *obj,i32 x,i32 y,i32 arg){
 i32 base=(i32)(*(u8 **)((u8 *)obj+0x1038)+0x9DC);
 i32 center=base+(x+43*y)*4;
 i32 result=D_0800A344(center,arg);
 if(_call_via_r1(obj,*(i32 *)(*(u8 **)obj+20))==2){
 i32 dest=*(i32 *)((u8 *)obj+4);
 i32 base2=(i32)(*(u8 **)((u8 *)obj+0x1038)+0x9DC);
 i32 center2=base2+(x+43*y)*4;
 i32 below=get(base2,x,y+1);
 i32 above=get(base2,x,y-1);
 i32 r=D_0800AF3C((i32 *)center2,(i32 *)below,(i32 *)above);
 D_080AA108(dest,x*2+0x22,y*2+0x16,center,r);
 }
 return result;
}
