/* HMcn semantic names: generated ABI aliases */
#define FarmFieldActions_PickUpPlotContentsOrFieldItem func_0801D350
#define FarmFieldActions_PickUpFieldItemAtLocation func_0801D440
#include "prelude.h"
/* ABI: _call_via_r1 full prototype not applied; keep the original implicit-int call ABI for codegen parity. */
extern i32 _call_via_r1();

typedef struct {i32 value; u16 a,b,x,y;} TileResult;
i32 DecodePlotChange(void *,u16 *,i32 *);
i32 D_0800A4AC(i32 *,i32);
i32 D_0800AF3C(i32 *,i32 *,i32 *);
void D_080AA108(i32,u16,u16,i32,i32);
void FarmFieldActions_PickUpFieldItemAtLocation(i32 *,void *,u16 *);

static inline i32 valid(i32 x,i32 y) { return x>=0 && y>=0 && x<=42 && y<=24; }
static inline i32 tile(i32 base,i32 x,i32 y) { if(valid(x,y)) return base+((x+43*y)*4); else return 0; }

void FarmFieldActions_PickUpPlotContentsOrFieldItem(void *obj,u16 *id,i32 *arg) {
    TileResult v;
    i32 result;
    { TileResult *p=&v; p->value=0;p->a=0;p->b=0;p->x=0;p->y=0;}
    if((u8)DecodePlotChange(obj,id,(i32 *)&v)) {
        i32 val=v.value;
        D_0800A4AC(&result,val);
        *arg = result;
        if(_call_via_r1(obj,*(i32 *)(*(u8 **)obj+20))==((u32)(*id <<22)>>22)) {
            i32 dest=*(i32 *)((u8 *)obj+4);
            TileResult *p=&v; TileResult *q=&v;
            i32 base=(i32)(*(u8 **)((u8 *)obj+0x1038)+0x9dc);
            i32 x=p->x,y=q->y;
            i32 center=base+((x+43*y)*4);
            i32 below=tile(base,x,y+1);
            i32 above; i32 r;
            y-=1; above=tile(base,x,y);
            r=D_0800AF3C((i32 *)center,(i32 *)below,(i32 *)above);
            D_080AA108(dest,v.a,v.b,v.value,r);
        }
    } else {
        FarmFieldActions_PickUpFieldItemAtLocation(&result,obj,id);
        *arg = result;
    }
}
