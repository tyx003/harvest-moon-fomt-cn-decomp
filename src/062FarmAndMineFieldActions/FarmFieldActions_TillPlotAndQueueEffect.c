/* HMcn semantic names: generated ABI aliases */
#define FarmFieldActions_TillPlotAndQueueEffect func_0801C030
#include "prelude.h"
/* ABI: sub_0800A1A4 is an absolute/C++/asm alias; keep the original implicit-int call ABI. */
extern i32 sub_0800A1A4();

typedef struct {i32 value; u16 a,b,x,y;} TileResult;
i32 DecodePlotChange(void *,u16 *,i32 *);
i32 D_0800AF3C(i32 *,i32 *,i32 *);
void D_080AA108(i32,u16,u16,i32,i32);
i32 _call_via_r1(void *,i32);
static inline i32 valid(i32 x,i32 y) { return x>=0 && y>=0 && x<=42 && y<=24; }
static inline i32 tile(i32 base,i32 x,i32 y) { if(valid(x,y)) return base+((x+43*y)*4); else return 0; }
i32 FarmFieldActions_TillPlotAndQueueEffect(void *obj,u16 *id) {
 TileResult v;
 i32 ret=0;
 { TileResult *p=&v; p->value=0;p->a=0;p->b=0;p->x=0;p->y=0;}
 if((u8)DecodePlotChange(obj,id,(i32 *)&v)) {
  i32 val=v.value;
  i32 f=0;
  u8 **pp=(u8 **)((u8 *)obj+0x1038);
  if(*(i32 *)(*pp+8)==0) f=1;
  ret=sub_0800A1A4((u8 *)val,f);
  if(_call_via_r1(obj,*(i32 *)(*(u8 **)obj+20))==((u32)(*id <<22)>>22)) {
   i32 dest=*(i32 *)((u8 *)obj+4);
   TileResult *p=&v; TileResult *q=&v;
   i32 base=(i32)(*pp+0x9dc);
   i32 x=p->x,y=q->y;
   i32 center=base+((x+43*y)*4);
   i32 below=tile(base,x,y+1);
   i32 above; i32 r;
   y-=1; above=tile(base,x,y);
   r=D_0800AF3C((i32 *)center,(i32 *)below,(i32 *)above);
   D_080AA108(dest,v.a,v.b,v.value,r);
  }
  if(ret==3) {
   u32 i=0;
   u8 *p=(u8 *)obj+0x1081;
   u8 *o=(u8 *)obj;
   while(i<4) {
    u8 b=*p;
    if((b<<30)==0) {
     { u32 bits=-4; bits &= b; bits |=2; *p=bits; }
     { u32 off=0x1084; u16 a=v.a; *(u16 *)(o+off)=a; a=v.b; *(u16 *)(o+off+2)=a; }
     return ret;
    }
    p+=12; o+=12; i++;
   }
  }
 }
 return ret;
}
