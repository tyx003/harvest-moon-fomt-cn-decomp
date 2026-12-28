/* HMcn semantic names: generated ABI aliases */
#define FarmFieldActions_HitFarmPlotWithHammer func_0801C608
#include "prelude.h"
/* ABI: D_080AB0C4 is an absolute/C++/asm alias; keep the original implicit-int call ABI. */
extern i32 D_080AB0C4();
/* ABI: _call_via_r1 full prototype not applied; keep the original implicit-int call ABI for codegen parity. */
extern i32 _call_via_r1();
/* ABI: method_0800A78C__C9FieldPlot full prototype not applied; keep the original implicit-int call ABI for codegen parity. */
extern i32 method_0800A78C__C9FieldPlot();
i32 func_0801C480(void *, i32, i32, i32);
i32 func_080171A0(void *);

// Applies a hammer strike to one plot or to the four cells of a large obstacle.
// arg0: field object, arg1/arg2: plot coordinates, arg3: hammer power
i32 FarmFieldActions_HitFarmPlotWithHammer(void *arg0,i32 arg1,i32 arg2,i32 arg3) {
 i32 base,temp_r4,temp_r5,temp_r4_2,x,y,r9;
 base=*(i32 *)((u8 *)arg0+0x1038)+0x9DC;
 temp_r4=base+((arg1+0x2B*arg2)*4);
 x=arg1;y=arg2;
 if((u8)method_0800A78C__C9FieldPlot(temp_r4)!=0) {
 i32 k=func_080171A0((void *)temp_r4);
 if(k==1) goto c1;
 if(k>1) {if(k==2) goto c2; if(k==3) goto c3;}
 goto done;
 c1:x-=1;goto done;
 c2:y-=1;goto done;
 c3:x-=1;y-=1;
 done:r9=func_0801C480(arg0,x,y,arg3);
 temp_r5=x+1;func_0801C480(arg0,temp_r5,y,arg3);
 temp_r4_2=y+1;func_0801C480(arg0,x,temp_r4_2,arg3);
 func_0801C480(arg0,temp_r5,temp_r4_2,arg3);
 }else r9=func_0801C480(arg0,x,y,arg3);
 if(_call_via_r1(arg0,*(i32 *)(*(i32 *)arg0+0x14))==2) {
 switch(r9) {
 case 0: case 1: case 2: case 6: default: goto out;
 case 3: D_080AB0C4(*(i32 *)((u8 *)arg0+0x1028),x*16+0x118,y*16+0xC0,3);break;
 case 4: D_080AB0C4(*(i32 *)((u8 *)arg0+0x1028),x*16+0x118,y*16+0xC0,1);break;
 case 5: D_080AB0C4(*(i32 *)((u8 *)arg0+0x1028),x*16+0x118,y*16+0xC0,2);break;
 case 7: D_080AB0C4(*(i32 *)((u8 *)arg0+0x1028),x*16+0x120,y*16+0xD0,8);break;
 case 8: D_080AB0C4(*(i32 *)((u8 *)arg0+0x1028),x*16+0x120,y*16+0xD0,6);break;
 }}
 out: return 0;
}
