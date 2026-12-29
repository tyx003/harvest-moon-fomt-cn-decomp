/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_Construct func_08007130
#define TilePaletteManager_PalettePool_AllocHandle func_08007374
#define TilePaletteManager_TilePool_Construct func_0800787C
#define TilePaletteManager_TilePool_AllocHandle func_08007B5C
#include "prelude.h"
#undef EC

typedef struct {u16 a,b;} CPair;
typedef struct {u16 a,b,c,d,e;u16 pad;u32 f;u8 g,h;u16 pad2;u32 i;u8 j;u8 pad3[3];u8 k;} CSub;
typedef struct { CPair pos; u8 f04[0x30];u16 a,b;u8 f38[0x14];CSub sub;u32 v[4];u32 f7c,f80;u8 f84;} CObj;
extern u8 D_084DABB8[];
i32 func_0805E410(void *,void *);
i32 func_0805E568(void *,void *,i32,i32);
i32 TilePaletteManager_TilePool_Construct(void *);
i32 TilePaletteManager_TilePool_AllocHandle(void *,i32);
i32 TilePaletteManager_PalettePool_Construct(void *);
i32 TilePaletteManager_PalettePool_AllocHandle(void *);
static inline void setup(void *a,void *b,i32 v){func_0805E568(a,b,1,v);}
static inline void initByte(u8 *p){*p=0;}
static inline void initSub(CSub *p){p->a=0;p->b=0;p->c=0;p->d=0;p->e=0;
p->f=0;p->g=0;p->h=0;p->i=0;p->j=0;}
static inline void initA(u32 *p){TilePaletteManager_TilePool_Construct(p);p[1]=TilePaletteManager_TilePool_AllocHandle(p,4);}
static inline void initB(u32 *p){TilePaletteManager_PalettePool_Construct(p);p[1]=TilePaletteManager_PalettePool_AllocHandle(p);}
CObj *func_080CE410(CObj *obj, CPair val){
u32 *p;
obj->pos=val;
func_0805E410(obj->f04,D_084DABB8);
obj->a=0;obj->b=0;
setup(obj->f38,obj->f04,256);
initSub(&obj->sub);initByte(&obj->sub.k);
initA(obj->v);initB(obj->v+2);
obj->f7c=18;obj->f80=0;obj->f84=0;
return obj;
}
