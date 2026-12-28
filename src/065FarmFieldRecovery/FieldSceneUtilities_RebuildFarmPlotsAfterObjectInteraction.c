/* HMcn semantic names: generated ABI aliases */
#define FieldSceneUtilities_RebuildFarmPlotsAfterObjectInteraction func_0801E6A0
#include "prelude.h"

typedef struct RectE {i16 x,y,r,b;} RectE;
void D_0800A4AC(void *,void *);  /* RucksackItem factory; also normalizes the packed record in place */
i32 GetSeason(void *);          /* season word: 3 = winter */
void func_08016F8C(void *,void *,i32); /* re-compose the farm map tile array */
static inline const i32 *maxE(const i32 *a,const i32 *b){return *a<*b?b:a;}
static inline const i32 *minE(const i32 *a,const i32 *b){return *a>*b?b:a;}

/* Sweep the 43x25 farm plot grid (base *(farm+0x1038), cells at +0x9DC, 4
 * bytes each, row stride 172) with every kind-2 object's world rectangle:
 * each object is fetched through the scene's +0x40 lookup, its rect comes
 * from the +0x14 table's +0x0C getter (world pixels), and pixel bounds are
 * clamped to the plot area with ((px>>3)-34)>>1 / ((py>>3)-22)>>1. Every
 * covered cell whose packed record has id bits 2..7 equal to 21 is run
 * through the RucksackItem factory (D_0800A4AC), which rewrites the
 * cell's kind/value bits. When any cell changed, either the object at
 * word+0x90 of the owner at farm+4 (when its first word is 2) gets its
 * vtable +0x14 callback with (farm+0x1048, byte farm+0x104C, 30 - that
 * byte), or the farm map tile array is recomposed (func_08016F8C over the
 * plot base, winter graphics when the season is 3). */
void FieldSceneUtilities_RebuildFarmPlotsAfterObjectInteraction(u8 *farm){
u8 item[4]; RectE rectFromVt,bounds; i32 zero0,calcXmin,maxX0,calcXmax,zero1,calcYmin,maxY0,calcYmax; i32 anyChanged;
i32 cellOff,colStart,nextY,id,x,y,xmin,xmax,ymin,ymax;u8 *obj;RectE *rectPtr,*rectPtr2;void *cb;u8 *gridBase;u8 *owner;u8 count;i32 winterVariant,notifyArg;u8 *plotsBase;
anyChanged=0;
for(id=0;id<100;id++){
obj=((u8 *(*)(void *,i32))(*(u32 *)(*(u8 **)farm+64)))(farm,id);
if(obj && *(u16 *)(obj+4)==2){
rectFromVt=((RectE (*)(void *))(*(u32 *)(*(u8 **)(obj+20)+12)))(obj);
bounds=rectFromVt;rectPtr=&bounds;rectPtr2=rectPtr;
zero0=0;calcXmin=((rectPtr->x>>3)-34)>>1;xmin=*maxE(&zero0,&calcXmin);
maxX0=42;calcXmax=(((rectPtr->r-1)>>3)-34)>>1;xmax=*minE(&maxX0,&calcXmax);
zero1=0;calcYmin=((rectPtr->y>>3)-22)>>1;ymin=*maxE(&zero1,&calcYmin);
maxY0=24;calcYmax=(((rectPtr2->b-1)>>3)-22)>>1;ymax=*minE(&maxY0,&calcYmax);
y=ymin;
if(y<=ymax){
colStart=xmin*4;
do{
x=xmin;
nextY=y+1;
if(x<=xmax){
cellOff=colStart+y*172;
do{
u32 *cell; u8 *map; map=*(u8 **)(farm+0x1038); map+=0x9DC; cell=(u32 *)(map+cellOff);
if(((u8)*cell>>2)==21){D_0800A4AC(&item,cell);anyChanged=1;}
cellOff+=4; x++;
}while(x<=xmax);
}
y=nextY;
}while(y<=ymax);
}
}
}
if(anyChanged){
owner=*(u8 **)(farm+4);
if(*(i32 *)owner==2){
cb=*(void **)(owner+0x90);notifyArg=*(i32 *)(farm+0x1048);count=farm[0x104C];
((void (*)(void *,i32,u8,i32))(*(u32 *)((u8 *)cb+20)))(owner,notifyArg,count,30-count);
}else{
owner=*(u8 **)(farm+0x1050);gridBase=*(u8 **)(farm+0x1038);plotsBase=gridBase+20;
winterVariant=GetSeason(gridBase+16)==3;
func_08016F8C(owner,plotsBase,winterVariant);
}
}
}
