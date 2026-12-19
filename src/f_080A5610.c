#include "prelude.h"
#undef EC

void *func_080A40D0(i32);void *func_080D314C(void *,const void *,u32);
static inline u8 *dest5(u32*p,u32 x,u32 y,u32 stride,u32 row){u32 yy; u32 base; u32 xx; yy=(y+row)*stride; base=*p; yy*=2; xx=x*2; return (u8 *)(yy+(xx+base));}
void func_080A5610(void*a,void*b,i32 x,i32 y){
i32 stride;u32 width,height;u32 *table,*sptr,*dptr1,*dptr2;u8*src;u32*dst;u32 i,row,col,row2;u32 offset;
stride=*(u16*)((u8*)func_080A40D0(*(u32*)((u8*)a+4))+32);
width=*(u8*)b;height=((u8*)b)[1];table=(u32*)((u8*)b+4);
for(i=0;i<=2;i++){offset=i*4;if(*(u32*)(offset+(u32)table)){row=0;for(;row<height;row++){dptr1=(u32*)((u8*)a+16);dptr2=(u32*)((u8*)dptr1+offset); sptr=(u32*)(offset+(u32)table);func_080D314C(dest5(dptr2,x,y,stride,row),(void*)(row*width*2+*sptr),width*2);}}}
if(*(u32*)((u8*)b+20)&&*(u32*)((u8*)b+16)){
for(row2=0;row2<height;row2++){src=*(u8**)((u8*)b+20)+row2*width;dst=(u32*)(*(u32*)((u8*)a+44)+x*4+(y+row2)*stride*4);for(col=0;col<width;col++){*dst++=((u32*)*(u32*)((u8*)b+16))[*src];src++;}}}}
