/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_Construct func_08007130
#define TilePaletteManager_PalettePool_AllocHandle func_08007374
#define TilePaletteManager_TilePool_Construct func_0800787C
#define TilePaletteManager_TilePool_AllocHandle func_08007B5C
#include "prelude.h"
#undef EC

typedef struct {u16 a,b;} CPair;
typedef struct {u16 a,b,c,d,e;u16 pad;u32 f;u8 g,h;u16 pad2;u32 i;u8 j;u8 pad3[3];u8 k;} CSub;
typedef struct {
    u32 f0;
    u8 blk1[8];
    u8 blk2[8];
    u8 blk3[8];
    u8 f1C[0x30];
    CPair pos;
    u8 anim1[0x14];
    CSub sub;
    CPair pos2;
    u8 anim2[0x14];
    CSub sub2;
    u32 fBC;
    u8 fC0[4];
    u32 fC4;
} CObj;
extern u8 D_082AD1F0[];
void TilePaletteManager_TilePool_Construct(void *); i32 TilePaletteManager_TilePool_AllocHandle(void *,i32);
void TilePaletteManager_PalettePool_Construct(void *); i32 TilePaletteManager_PalettePool_AllocHandle(void *);
void func_0805E410(void *,void *); void *func_0805E568(void *,void *,i32,i32);
void *func_080CFA7C(i32); void *func_080D3378(i32);
static inline void setup(void *a,void *b,i32 mode,i32 n){func_0805E568(a,b,mode,n);}
static inline void initSub(CSub *p){p->a=0;p->b=0;p->c=0;p->d=0;p->e=0;p->f=0;p->g=0;p->h=0;p->i=0;p->j=0;}
static inline void initByte(u8 *p){*p=0;}

void *func_080CDB0C(u8 *arg0, i32 arg1) {
    CObj *obj = (CObj *)arg0;
    CPair *pp;
    CPair *pp2;
    i32 *p;
    u8 *sub;
    u8 *tail;
    i32 *r;
    u8 reserve[8];
    p = (i32 *)obj;
    *p++ = arg1;
    TilePaletteManager_TilePool_Construct(p);
    p[1] = TilePaletteManager_TilePool_AllocHandle(p, 2);
    p = (i32 *)obj->blk2;
    TilePaletteManager_TilePool_Construct(p);
    p[1] = TilePaletteManager_TilePool_AllocHandle(p, 2);
    p = (i32 *)obj->blk3;
    TilePaletteManager_PalettePool_Construct(p);
    p[1] = TilePaletteManager_PalettePool_AllocHandle(p);
    sub = obj->f1C;
    func_0805E410(sub, D_082AD1F0);
    pp = &obj->pos;
    pp->a = 0;
    pp->b = 0;
    setup(pp + 1, sub, 0, 0x100);
    initSub(&obj->sub);
    initByte(&obj->sub.k);
    pp2 = &obj->pos2;
    pp2->a = 0;
    pp2->b = 0;
    setup(pp2 + 1, sub, 1, 0x100);
    initSub(&obj->sub2);
    initByte(&obj->sub2.k);
    obj->fBC = 0;
    tail = obj->fC0;
    *(i32 *)(tail + 4) = 0;
    r = func_080CFA7C(12);
    if (!r)
        r = func_080D3378(12);
    r[0] = (i32)r;
    r[1] = (i32)r;
    *(i32 *)(tail + 4) = (i32)r;
    return obj;
}
