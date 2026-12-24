#include "prelude.h"
#undef EC
//建议名：Mine_ScatterLakeFloor（mode 1，湖之矿）
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct __attribute__((packed,aligned(2))) { u32 kind:4; u32 item:6; u32 feature:6; } FieldCell;
typedef struct { u32 header; FieldCell cells[24][28]; } FieldGrid;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_0809D2DC(void*); i32 func_0809D2F0(void*); i32 func_0809D1D4(void*,i32); i32 func_0809D210(void*,i32); i32 func_080D099C(void);
u32 __umodsi3(i32,u32); u32 func_080D0692(i32,u32);
extern u8 D_0810362C[],D_08103768[]; extern i32 D_08103604[],D_08103730[];
static inline FieldCell *FieldCellAt(FieldGrid *p,i32 x,i32 y){i32 off;off=x*2+y*56;return (FieldCell*)((u8*)p+off+4);}
static inline i32 FieldCellKind(FieldCell *c){i32 k;k=((u8*)c)[0]; k=(k<<28); k=(u32)k>>28;return k;}
/* Daily field scatter: walks every cell of the field grid whose kind is 0/1
 * in random order and rolls `random` (func_080D099C()>>4 & 0xFF) against the season's
 * feature weights (D_0810362C), storing the matching feature id from
 * D_08103604 into the cell. Feature 1 only spawns in the interior (not on any
 * border row/column) and only when no kind-3 cell sits in its 3x3
 * neighborhood; otherwise it becomes 0. Afterwards it grows `count` item cells
 * (kind 4): each picks a random empty cell (kind 0) that is not one of the 12
 * (x,y) byte pairs in `excluded`, marks it kind 4 and rolls func_080D099C()>>8&0xFF
 * against the season's item weights (D_08103768) to store an item id from
 * D_08103730, retrying up to 9 times per placement. */
void func_0809CF38(FieldGrid *p,i32 season,i32 count,u8 *excluded){
u32 width; i32 height,tableRow; u32 start,i,index,x,y; i32 random,featSlot,exclSlot,itemSlot,feature,nx,ny; i32 nyEnd; u8 *prob; i32 success,tries; u32 cx,cy;
width=func_0809D2DC(p);height=func_0809D2F0(p);tableRow=func_0809D1D4(p,season);
start=__umodsi3(func_080D099C()>>4,height*width);
for(i=0;i<height*width;i++){
index=start+i;if(index>=height*width)index-=height*width;
x=__umodsi3(index,width);y=func_080D0692(index,width);
if(FieldCellKind(FieldCellAt(p,x,y))<=1){
random=(func_080D099C()>>4)&255;
featSlot=0;{i32 off=tableRow*4;prob=D_0810362C; prob+=(off+tableRow)*2;}
for(featSlot=0;featSlot<10;prob++,featSlot++){
if(*prob){
if(random<*prob){
feature=D_08103604[featSlot];
if(feature==1){
if(y!=0&&y<(u32)(height-1)&&x!=0&&x<width-1){
ny=y-1;nyEnd=y+2;while(ny<nyEnd){
if(ny>=0&&ny<height){
for(nx=x-1;nx<(i32)(x+2);nx++){
if((nx>=0||nx<(i32)width)&&FieldCellKind(FieldCellAt(p,nx,ny))==3){feature=0;break;}
}
if(!feature)break;
}
ny++;
}
}else feature=0;
}
((FieldGrid*)((u8*)p+(x*2+y*56)))->cells[0][0].feature=feature;break;
}
random-=*prob;if(random<0)break;
}
}
}
}
tableRow=func_0809D210(p,season);
while(count>0){
success=0;tries=1;
do{
cx=__umodsi3(func_080D099C()>>8,width);
cy=__umodsi3(func_080D099C()>>8,height);
if(FieldCellKind(FieldCellAt(p,cx,cy))==0){
success=1;
for(exclSlot=0;exclSlot<12;exclSlot++){
if(excluded[exclSlot*4]==cx&&excluded[exclSlot*4+1]==cy){success=0;break;}
}
if(success==1){
FieldCellAt(p,cx,cy)->kind=4;
random=(func_080D099C()>>8)&255;
itemSlot=0;prob=D_08103768; prob+=tableRow*14;
for(;itemSlot<14;prob++,itemSlot++){
if(*prob){
if(random<*prob){FieldCellAt(p,cx,cy)->item=D_08103730[itemSlot];break;}
random-=*prob;if(random<0)break;
}
}
}
}
if(!success)tries++;else break;
}while(tries<=9);
count--;
}
}
