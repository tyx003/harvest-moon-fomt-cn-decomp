/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_Construct func_08007130
#define TilePaletteManager_PalettePool_AllocHandle func_08007374
#define TilePaletteManager_PaletteHandleSet_Init func_08007714
#define TilePaletteManager_PaletteHandleSet_Destroy func_0800771C
#define TilePaletteManager_TilePool_Construct func_0800787C
#define TilePaletteManager_TilePool_AllocHandle func_08007B5C
#define TilePaletteManager_TileHandleSet_Init func_08008364
#define TilePaletteManager_TileHandleSet_Destroy func_0800836C
#define SceneContext_ConstructWithInputConfig func_080084E4
#define SoundManager_Unresolved_08008B5C func_08008B5C
#include "prelude.h"
#include <new>
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

struct BFDateCursor{u8 a,b,c;u8 gap[9];u8 d;void Set(u32 value,u32 zero){u8*p=&a;*p=value;p++;*p=zero;p++;*p=zero;p+=10;*p=zero;}};
extern "C" {
/* machine draft (m2c), tried by autopilot */
#ifndef M2C_DEFINES
#define M2C_DEFINES
typedef i32 M2C_UNK;
typedef i8 M2C_UNK8;
typedef i16 M2C_UNK16;
typedef i32 M2C_UNK32;
#define M2C_FIELD(expr, type_ptr, offset) (*(type_ptr)((i8 *)(expr) + (offset)))
#define M2C_BITWISE(type, expr) ((type)(expr))
#define M2C_ERROR(desc) (0)
#define M2C_CARRY 0
#define M2C_OVERFLOW(a) (0)
#endif

i32 func_080005D4(i32);                              /* extern */
M2C_UNK TilePaletteManager_PalettePool_Construct(void *);                       /* extern */
i32 TilePaletteManager_PalettePool_AllocHandle(void *);                           /* extern */
M2C_UNK TilePaletteManager_PaletteHandleSet_Init(M2C_UNK *);                    /* extern */
M2C_UNK TilePaletteManager_PaletteHandleSet_Destroy(M2C_UNK *, i32);               /* extern */
M2C_UNK TilePaletteManager_TilePool_Construct(void *);                       /* extern */
i32 TilePaletteManager_TilePool_AllocHandle(void *, i32);                      /* extern */
M2C_UNK TilePaletteManager_TileHandleSet_Init(M2C_UNK *);                    /* extern */
M2C_UNK TilePaletteManager_TileHandleSet_Destroy(M2C_UNK *, i32);               /* extern */
M2C_UNK SceneContext_ConstructWithInputConfig(void *,void *,i32,i32);                       /* extern */
M2C_UNK SoundManager_Unresolved_08008B5C(void *, i32);                  /* extern */
i32 func_08050A4C(i32, i32, i32, i32, i32, M2C_UNK *, M2C_UNK *); /* extern */
u32 func_080D0706(u32, u32);                         /* extern */

enum BFSeason{BFSpring,BFSummer,BFAutumn,BFWinter};typedef struct __attribute__((packed)) {BFSeason kind:2;u8 num:5;} DateArg;
typedef struct __attribute__((packed)) {BFSeason kind:2;u8 num:5;} DateBits;
void *func_0806D788(u8 *arg0, DateArg arg1) {
    struct {i32 a,b; i16 pair[2];} frame;
 i16 *point; i32 zero,a,b;
    i32 temp_r5;
    i8 *var_r1;
    i8 var_r0;
    i32 temp_r0;
    u32 var_r2;
    void *temp_r0_2;
    void *temp_r0_3;
    u8 *temp_r4;
    u8 *temp_r4_2;
    u8 *temp_r4_3;
    u8 *temp_r4_4;

    point=frame.pair;a=30;b=1;zero=0;point[0]=a;point[1]=b;
    SceneContext_ConstructWithInputConfig(arg0,point,b,zero);
    M2C_FIELD(arg0, i32 *, 4) = 0x080E6EF4;
    M2C_FIELD(arg0, i32 *, 8) = zero;
    temp_r5 = func_080005D4(4);
    TilePaletteManager_TileHandleSet_Init(&frame.a);
    TilePaletteManager_PaletteHandleSet_Init(&frame.b);
    M2C_FIELD(arg0, i32 *, 0xC) = func_08050A4C(temp_r5, 0, 0x1F, 0xF, M2C_FIELD(arg0, i32 *, 8), &frame.a, &frame.b);
    TilePaletteManager_PaletteHandleSet_Destroy(&frame.b, 2);
    TilePaletteManager_TileHandleSet_Destroy(&frame.a, 2);
    SoundManager_Unresolved_08008B5C(arg0 + 0x10, 1);
    SoundManager_Unresolved_08008B5C(arg0 + 0x14, 2);
    temp_r4 = arg0 + 0x18;
    TilePaletteManager_TilePool_Construct(temp_r4);
    M2C_FIELD(temp_r4, i32 *, 4) = TilePaletteManager_TilePool_AllocHandle(temp_r4, 7);
    temp_r4_2 = temp_r4 + 8;
    TilePaletteManager_PalettePool_Construct(temp_r4_2);
    M2C_FIELD(temp_r4_2, i32 *, 4) = TilePaletteManager_PalettePool_AllocHandle(temp_r4_2);
    temp_r4_3 = temp_r4_2 + 8;
    TilePaletteManager_TilePool_Construct(temp_r4_3);
    M2C_FIELD(temp_r4_3, i32 *, 4) = TilePaletteManager_TilePool_AllocHandle(temp_r4_3, 3);
    temp_r4_4 = temp_r4_3 + 8;
    TilePaletteManager_PalettePool_Construct(temp_r4_4);
    M2C_FIELD(temp_r4_4, i32 *, 4) = TilePaletteManager_PalettePool_AllocHandle(temp_r4_4);
    {u32 kind,num; kind=arg1.kind;num=arg1.num;
    ((DateBits *)((u8*)arg0+0x278))->kind=(BFSeason)kind;
    var_r2=num;}
    if (var_r2 > 0x1DU) {
        var_r2 = func_080D0706(var_r2, 0x1E);
    }
    ((DateBits *)((u8*)arg0+0x278))->num=var_r2;
    M2C_FIELD(arg0, i16 *, 0x27c) = 0;
    { i16 *sp = (i16 *)((u8 *)arg0 + 0x27e); u16 two = 2; *sp = two; }
    switch(((DateBits *)((u8*)arg0+0x278))->kind) {
 case 0: M2C_FIELD(arg0,u8*,0x279)=0;break;
 case 1: M2C_FIELD(arg0,u8*,0x279)=1;break;
 case 2: M2C_FIELD(arg0,u8*,0x279)=2;break;
 case 3: M2C_FIELD(arg0,u8*,0x279)=3;break;
 }
    { u32 n; u8 *p; u32 z; u32 v; u8 *q;
n=((DateBits *)((u8*)arg0+0x278))->num+1;

q=(u8*)arg0+0x27a; z=0; *q=n;
((BFDateCursor*)((u8*)arg0+0x38))->Set(M2C_FIELD(arg0,u8*,0x279),z);
} return arg0; }

}
