#include "prelude.h"
#undef EC

// Checks if a rectangular area overlaps with any solid tiles in the map.
// Uses map data, rectangle coordinates, and tile predicate to determine collision.
typedef struct {u32 *data;u8 *map;u16 w,h;} MapT;
typedef struct {i16 x,y,r,b;} RectT;
i32 func_080ABAA8(u8*,u16*);
static inline u32 *tile(MapT *m,u32 x,u32 y) {u32 i;u32 *data=m->data;u32 w=m->w;u8 *map;if(data && x<=w && y<=m->h){map=m->map;i=y*w+x;if(map)return data+map[i];else return data+i;}return 0;}
static inline void initMap(MapT *out,void *obj,u16 id){((void (*)(MapT*,void*,u16))(*(void**)(*(u8**)obj+0x34)))(out,obj,id);}
static inline void getRect(RectT *out,u8 *obj){*out=((RectT (*)(u8*))(*(void**)(*(u8**)(obj+20)+12)))(obj);}
i32 func_0802AC38(u8 *a){MapT m;RectT tmp;RectT r;MapT *mp;RectT *rp;u16 id;u32 *p;void *base;
base=*(void**)a;id=*(u16*)(a+4);m=((MapT (*)(void*,u16))(*(void**)(*(u8**)base+0x34)))(base,id);
mp=&m;getRect(&tmp,a);r=tmp;rp=&r;
if((u8)func_080ABAA8((u8*)&m,(u16*)&r))return 1;
if((u32)(id-0x34)>511)return 0;
p=tile(mp,rp->x/8,rp->y/8);if(p && (*p&0x1fffc))return 1;
p=tile(mp,rp->x/8,(rp->b-1)/8);if(p && (*p&0x1fffc))return 1;
p=tile(mp,(rp->r-1)/8,rp->y/8);if(p && (*p&0x1fffc))return 1;
p=tile(mp,(rp->r-1)/8,(rp->b-1)/8);if(p && (*p&0x1fffc))return 1;
return 0;}
