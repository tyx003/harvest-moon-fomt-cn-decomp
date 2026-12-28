/* HMcn semantic names: generated ABI aliases */
#define FarmFieldActions_PickUpFieldItemAtLocation func_0801D440
#include "prelude.h"

typedef struct { u8 b[3]; u8 last; } __attribute__((aligned(4))) Item;
struct Rect1D6 { i16 x0, y0, x1, y1; } __attribute__((aligned(4)));
struct Pos1D6 { i16 x, y; } __attribute__((aligned(4)));
i32 GetSeason(void *); void sub_0800EFCC(void *); i32 D_0800F04C(void *); i32 D_080A1758(i32,u32,i16*,i32); Item D_080A1570(i32,u32,i16*,i32); void GetForageItem(i16*,i32,i32); void D_080A59B0(void*,i32,i16*,i32,i32);
typedef struct __attribute__((packed,aligned(2))) {u32 id:10;i32 x:16;i32 y:16;} PackedPoint;
Item *FarmFieldActions_PickUpFieldItemAtLocation(Item *out,u8 *obj,PackedPoint *pt) {
struct { Item it; } box; struct Rect1D6 rect; i16 *rp; u8 *base; i32 off,field,res; u32 idx; i32 x,y;
base=*(u8**)(obj+0x1038); off=(i32)(base+0x34C8); field=GetSeason(base+16);
x=pt->x;
y=pt->y;
rp=(i16*)&rect;rp[0]=x;rp[1]=y;rp[2]=x+1;rp[3]=y+1;
res=D_080A1758(off,pt->id,rp,field);sub_0800EFCC(&box.it);
if(res!=-1){idx=pt->id;box.it=D_080A1570(off,idx,rp,field);
if((D_0800F04C(&box.it)<<24)==0 && (pt->id)==*(i32*)(*(i32*)(obj+4))){
i16 record[8]; struct Pos1D6 pos; i16 *pp; void *owner; i32 a,b;
GetForageItem(record,off,res);owner=*(void**)(obj+4);a=record[4]/8;b=record[5]/8;pp=(i16*)&pos;pp[0]=a;pp[1]=b;D_080A59B0(owner,1,pp,2,2);}}
*out=box.it;return out;}
