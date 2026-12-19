#include "prelude.h"

i32 UpdateAnimationPlayback(void*); void func_08000608(void*); void _call_via_r2(void*,i32,void*);
static inline i32 tick(u8*e,u8*g,u32 v){i32 r;if(e[23]==0){r=UpdateAnimationPlayback(e);if(r<<30<0)e[20]=1;return r;}*g=v;return 2;}
void func_080386BC(u8*arg0){
u32 *p,*pp;u8*q,*a,*b;u32 i;i32 cnt,r;
p=*(u32**)(arg0+20);
if(p){pp=p;i=0;if(i<*pp){a=(u8*)pp+64;b=(u8*)pp+44;do{if(a[3]==0){if(UpdateAnimationPlayback(b)<<30<0)a[0]=1;}else a[3]=0;
*(i32*)(a+4)-=*(i32*)(a+12);if(*(i32*)(a+4)<-(i32)(a[16]<<16))*(i32*)(a+4)=0x1E00000;a+=80;b+=80;i++;}while(i<*pp);}}
q=*(u8**)(arg0+12);if(q){u8*f=q+80;if(*f){i32 v=*(i32*)(q+76)+0xFFFF8000;*(i32*)(q+76)=v;if(v<=0xA80000){*(i32*)(q+76)=0xA80000;*f=0;}}}
{u8*q=*(u8**)(arg0+16);if(q){u8*fl;u8*e;u8*g;u32 j;cnt=0;j=0;fl=q+324;e=q+44;g=q+67;for(;j<=4;j++){if(*fl==0){r=tick(e,g,0);if(r<<29<0){u32 one=1;*fl=one;}}else cnt++;fl++;e+=64;g+=64;}
r=0;if(cnt==5)r=1;if(r){u32**slot=(u32**)(arg0+16);u32 z=0;g=(u8*)*slot;if(z!=(u32)g&&g){fl=(u8*)g+4+(*(u32*)g<<6);e=(u8*)g+4;if(e!=fl){do{_call_via_r2(e,2,*(void**)(*(u8**)(e+36)+8));e+=64;}while(e!=fl);}func_08000608(g);}*slot=(u32*)z;}}}}
