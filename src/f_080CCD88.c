/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PaletteHandleSet_Init func_08007714
#define TilePaletteManager_PaletteHandleSet_Destroy func_0800771C
#define TilePaletteManager_TileHandleSet_Init func_08008364
#define TilePaletteManager_TileHandleSet_Destroy func_0800836C
#define SceneContext_Construct func_0800844C
#define SoundManager_Unresolved_08008B5C func_08008B5C
#include "prelude.h"
#undef EC

typedef struct {u16 a,b;} CPair;
typedef struct {u16 a,b,c,d,e;u16 pad;u32 f;u8 g,h;u16 pad2;u32 i;u8 j;u8 pad3[3];u8 k;} CSub;
typedef struct {u8 pad0[4];u32 f4;u32 f8;u8 f0C[4];u8 f10[0x30];CPair pos;u8 f44[0x14];CSub sub;u32 f78,f7C;u8 f80[0x20];} CObj;
extern u8 D_080E79D0[];
extern u8 D_084DABB8[];
void SceneContext_Construct(void);
void SoundManager_Unresolved_08008B5C(void *, i32);
i32 func_0805E410(void *, void *);
i32 func_0805E568(void *, void *, i32, i32);
void TilePaletteManager_TileHandleSet_Init(void *);
void TilePaletteManager_PaletteHandleSet_Init(void *);
i32 func_08050A4C(void *, i32, i32, i32, i32, void *, void *);
void TilePaletteManager_PaletteHandleSet_Destroy(void *, i32);
void TilePaletteManager_TileHandleSet_Destroy(void *, i32);
static inline void setup(void *a, void *b, i32 v){func_0805E568(a,b,0,v);}
static inline void initByte(u8 *p){*p=0;}
static inline void initSub(CSub *p){p->a=0;p->b=0;p->c=0;p->d=0;p->e=0;
p->f=0;p->g=0;p->h=0;p->i=0;p->j=0;}
void *func_080CCD88(void *arg0, i32 arg1) {
    CObj *obj = arg0;
    CPair *pp;
    u32 spC, sp10;
    SceneContext_Construct();
    obj->f4 = (u32)D_080E79D0;
    obj->f8 = arg1;
    SoundManager_Unresolved_08008B5C(obj->f0C, 1);
    func_0805E410(obj->f10, D_084DABB8);
    pp = &obj->pos;
    pp->a = 0; pp->b = 0;
    setup(pp + 1, obj->f10, 0x100);
    initSub(&obj->sub);
    initByte(&obj->sub.k);
    obj->f78 = 0; obj->f7C = 0;
    TilePaletteManager_TileHandleSet_Init(&spC);
    TilePaletteManager_PaletteHandleSet_Init(&sp10);
    func_08050A4C(obj->f80, 0, 0x1D, 0, 0, &spC, &sp10);
    TilePaletteManager_PaletteHandleSet_Destroy(&sp10, 2);
    TilePaletteManager_TileHandleSet_Destroy(&spC, 2);
    return obj;
}
