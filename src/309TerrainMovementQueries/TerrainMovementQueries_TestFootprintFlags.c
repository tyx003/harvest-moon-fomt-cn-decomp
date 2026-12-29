#include "prelude.h"
#undef EC

typedef struct {i32 v:29;} Coord;
static inline Coord Lower(i32 x) { Coord c; c.v=(x-8)>>3; return c; }
i32 func_080AC008(u8 *arg0,i32 a,i32 b){
u32 *base;u8 *rows;u32 w;i32 x0,y0,x1,y1,i,j,flat,wordOfs;u8 *bp;u32 v;
{Coord x=Lower(b);x0=x.v;}y0=(a-6)>>3;x1=(b+3)>>3;y1=(a+5)>>3;
if(x0>x1)goto fail;if(y0>y1)goto fail;
w=*(u16*)(arg0+8);
if(x0<0)goto fail;if(y0<0)goto fail;
if((u32)x1>=*(u16*)(arg0+10))goto fail;
if((u32)y1>=w)goto fail;
base=*(u32**)arg0;if(base==0){fail:return 0;}
rows=*(u8**)(arg0+4);i=x0;
if(i<=x1){flat=(i32)w*i;do{j=y0;if(j<=y1){
wordOfs=(j+flat)*4;bp=(u8*)(j+(flat+(i32)(u32)rows));
do{u32 *cell;if(rows!=0)cell=(u32*)((u8*)base+*bp*4);else cell=(u32*)((u8*)base+wordOfs);
v=*cell;if((i32)(v<<30)>=0)goto fail;wordOfs+=4;bp++;j++;}while(j<=y1);
}flat+=(i32)w;i++;}while(i<=x1);}return 1;}
