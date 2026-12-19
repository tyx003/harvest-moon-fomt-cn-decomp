#include "prelude.h"
#include "gbaio.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

static inline int inline_fn(u32 a,int b){return a+b;}
void func_0806FD14(i32 unused,u32 base,u32 x0,u32 y,u32 w,u32 h,u32 color) {
 u16 hm[1];u32 xend;unsigned char new_var;u32 yend,bits,row,x,next,mask;u16 *p;int tile_shift;
 *hm=(u16)0xF000u;xend=x0+w;yend=h+y;
 if(y<yend){do {bits=(u16)(color<<12)&hm[0];x=x0;next=y;next+=1;tile_shift=5;
 if(x<xend){row=(y>>5)*2;y&=31;do{}while(0);y=inline_fn(y<<6,MEM_VRAM);mask=4095;
 do{p=(u16 *)((((base+(row+(x>>5)))<<11)+y)+(new_var=(x&31)<<1));{u32 v=*p;v=v&mask;v|=bits;*p=v;}x++;}while(x<xend);}
 y=next;}while(y<yend);}
}
