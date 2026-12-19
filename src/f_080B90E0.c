#include "prelude.h"
#undef EC

u16 func_080D2F00(i32 x,i32 y);
u8 func_080B90E0(u32 unused,u16 px,u16 py,u32 mode,u16 x,u16 y,u8 radius,u16 base){
u32 bas2=base; i32 bas=(u16)bas2; i32 dx=(x>>8)-(px>>8); i32 dy=(py>>8)-(y>>8); u16 ang; i32 limit; i32 t;
if(dx*dx+dy*dy>radius*radius)return 0;
ang=func_080D2F00(dx,dy);
if(mode==1){if(ang<bas2)return 1;limit=0x10000-bas2;}else{t=mode;if(t==3)t=1;t+=1;t<<=14;if(ang>=bas+t)return 0;limit=t-bas;}
if(ang<=limit)return 0;return 1;}
