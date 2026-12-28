#define AirborneRecordEntity_AdvanceFlight func_08037EA4
#include "prelude.h"

#define OPAQUE_ZERO(x) (((u32)(u16)(u32)(x))>>16)
typedef struct {u32 *tiles; u8 *map; u16 w,h;} TileMap;
typedef struct {i32 x,y;} Point;
typedef struct {i32 maxY,minY,minX,maxX; TileMap map; Point pos; i32 lim;} EdgeLimits;
typedef struct {void **vt;u16 id,pad;i32 x,y,unused;void **ops;void *anim;i32 z,vz;u8 dir,active;} Mover;
extern void sub_080ABBD0(void *);
extern void sub_080ABBF4(void *);
extern void sub_080ABC1C(void *);
extern void sub_080ABC44(void *);
extern void sub_0801FEA8(void *,void *);
extern void func_080D314C(void *,void *,i32);
extern void sub_08021530(void *,void *);
/* Clamps the edge value to the limit, calling the edge hook when it is past it. */
static inline i32 ClampMaxY(EdgeLimits *edges){i32 v=edges->maxY,r;if(v>edges->lim){sub_080ABBD0(edges);r=edges->maxY;}else r=v;return r;}
static inline i32 ClampMinY(EdgeLimits *edges){i32 v=edges->minY,r;if(v< -edges->lim){sub_080ABBF4(edges);r=edges->minY;}else r=v;return r;}
static inline i32 ClampMinX(EdgeLimits *edges){i32 v=edges->minX,r;if(v< -edges->lim){sub_080ABC1C(edges);r=edges->minX;}else r=v;return r;}
static inline i32 ClampMaxX(EdgeLimits *edges){i32 v=edges->maxX,r;if(v>edges->lim){sub_080ABC44(edges);r=edges->maxX;}else r=v;return r;}

static inline void InitEdgeLimits(EdgeLimits *edges,TileMap *map,Point *pos,i32 lim){
edges->maxY=33;edges->minY=-33;edges->minX=-33;edges->maxX=33;edges->map=*map;edges->pos=*pos;edges->lim=lim;
}
static inline i32 InTileMap(TileMap *n,u32 x,u32 y,u32 *t){u32 w=n->w;return t && x<=w && y<=n->h;}
static inline u32 *TileAt(TileMap *m,u32 x,u32 y){
u32 *tiles;u32 w;u32 idx;do{tiles=m->tiles;}while(0);w=m->w;
if(tiles && x<=w && y<=m->h){{u8 *mm=m->map;idx=w*y+x;if(mm)return tiles+mm[idx];}return tiles+idx;}return 0;
}

/* Moves a falling/flying object: gravity on vz, then either slides it along the map edge
   (while z > 0, clamped to the edge limits) or lands it on its tile and notifies the owner. */
void AirborneRecordEntity_AdvanceFlight(Mover *obj){
TileMap map;
union {EdgeLimits edges;Point pos;} scratch;
Point tmp,pos;
void *owner;
u16 id;
i32 x,y,v; i32 lo;
u32 *tile;
void *hit; TileMap *map_p;Point *pos_p;
if(!obj->active)return;
owner=obj->vt;id=obj->id;
map=((TileMap (*)(void *,u16))(*(void ***)owner)[13])(owner,id);map_p=&map;
obj->vz-=18339;
obj->z+=obj->vz;
if(obj->z>0){
tmp=((Point (*)(void *))obj->ops[3])(obj);
pos=tmp;
InitEdgeLimits(&scratch.edges,&map,&pos,32);
{u32 z=OPAQUE_ZERO(obj);if(z){v=0;lo=1;}}
x=obj->x+OPAQUE_ZERO(owner);y=obj->y;
switch(obj->dir){
case 1:v=ClampMinY(&scratch.edges)<<16;if(v>-116508)y+=v;else y+=-116508;break;
case 0:v=ClampMaxY(&scratch.edges)<<16;if(v<=116507)y+=v;else y+=116508;break;
case 3:v=ClampMaxX(&scratch.edges)<<16;if(v<=116507)x+=v;else x+=116508;break;
case 2:v=ClampMinX(&scratch.edges)<<16;if(v>-116508)x+=v;else x+=-116508;break;
}
obj->x=x;obj->y=y;
}else{
obj->z=0;obj->active=0;
do{do{pos_p=&scratch.pos;}while(0);}while(0);sub_0801FEA8(pos_p,obj);
func_080D314C(obj->anim,pos_p,6);
{i32 px,py;px=obj->x;py=obj->y;tile=TileAt(map_p,px>>19,py>>19);}
if(!tile){((void (*)(void *,i32))(*(void ***)owner)[79])(owner,1);}
else if((*tile<<30)&0x80000000){((void (*)(void *,i32))(*(void ***)owner)[79])(owner,0);}
else{
hit=((void *(*)(void *,i32))(*(void ***)obj->vt)[16])(obj->vt,43);
if(hit)sub_08021530(hit,pos_p);
}
}
}
