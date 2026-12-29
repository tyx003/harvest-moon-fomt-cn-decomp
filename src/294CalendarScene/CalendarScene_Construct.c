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
#undef EC

typedef struct {u8 season:2, day:5, rest:1;} __attribute__((packed)) DateA223C;
typedef struct {i16 a,b;} PairA223C;
static inline void PairInitA223C(PairA223C *p,i16 a,i16 b){p->a=a;p->b=b;}
typedef struct {i16 a,b,c,d,e; i32 f; u8 g,h; i32 i; u8 j;} InitA223C;
static inline void ClearA223C(InitA223C *p) { p->a=0;p->b=0;p->c=0;p->d=0;p->e=0;p->f=0;p->g=0;p->h=0;p->i=0;p->j=0; }
extern u8 D_080E768C[],D_080E7698[],D_084D5868[],D_084D668C[],D_084AE370[];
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
M2C_UNK SceneContext_ConstructWithInputConfig(void *, void *);                       /* extern */
M2C_UNK SoundManager_Unresolved_08008B5C(void *, i32);                  /* extern */
i32 func_08050A4C(i32, i32, i32, i32, i32, M2C_UNK *, M2C_UNK *); /* extern */
M2C_UNK func_0805E410(void *, i32);                  /* extern */
M2C_UNK func_0805E568(void *, void *, i32, i32);     /* extern */
i32 func_0809FE54(void *);                           /* extern */
void *func_080A0EB8(void *);                         /* extern */

#define HZ(x) (((u32)(u16)(u32)(x))>>16)
static inline u16 DateOrdinalA223C(u32 value) { u32 lo = value << 29; u32 week = value >> 3; u32 w7 = (week << 3) - week; return (lo >> 29) + w7 - 1; }
static inline void InitSpriteA223C(void *p,void *q){func_0805E568(p,q,0,0x100);}
void *func_080A1C44(void *arg0, void *arg1) {
    struct { M2C_UNK c,d; PairA223C pair; u32 a,b; } locals;
#define spC locals.c
#define sp10 locals.d
#define sp14 locals.pair
#define sp18 locals.a
#define sp1C locals.b

    i16 *var_r0_3;
    i16 *var_r1;
    i16 *var_r1_2;
    i32 var_r0;
    i32 temp_r6;
    i32 var_r2;
    u32 *var_r0_2;
    i32 temp_r0_6;
    u32 temp_r1_3;
    i32 temp_r1_4;
    u32 temp_r2;
    u32 temp_r0_5;
    u8 temp_r0_7;
    u8 temp_r1_2;
    u8 temp_r3;
    void *temp_r0;
    void *temp_r0_2;
    void *temp_r0_3;
    void *temp_r0_4;
    void *temp_r1;
    void *temp_r4;
    void *temp_r4_10;
    void *temp_r4_2;
    void *temp_r4_3;
    void *temp_r4_4;
    void *temp_r4_5;
    void *temp_r4_6;
    void *temp_r4_7;
    void *temp_r4_8;
    void *temp_r4_9;
    void *temp_r6_2; u32 gst;

    PairInitA223C(&sp14,30,1);
    SceneContext_ConstructWithInputConfig(arg0, &sp14);
    M2C_FIELD(arg0, i32 *, 4) = (i32)D_080E768C;
    M2C_FIELD(arg0, void * volatile *, 8) = arg1;
    M2C_FIELD(arg0, i32 *, 0xC) = 0;
    temp_r6 = func_080005D4(4);
    TilePaletteManager_TileHandleSet_Init(&spC);
    TilePaletteManager_PaletteHandleSet_Init(&sp10);
    M2C_FIELD(arg0, i32 *, 0x10) = func_08050A4C(temp_r6, 0, 0x1F, 0xF, M2C_FIELD(arg0, i32 *, 0xC), &spC, &sp10);
    TilePaletteManager_PaletteHandleSet_Destroy(&sp10, 2);
    TilePaletteManager_TileHandleSet_Destroy(&spC, 2);
    SoundManager_Unresolved_08008B5C(arg0 + 0x14, 1);
    SoundManager_Unresolved_08008B5C(arg0 + 0x18, 0);
    SoundManager_Unresolved_08008B5C(arg0 + 0x1C, 2);
    temp_r4 = arg0 + 0x20;
    func_0805E410(temp_r4, (i32)D_084D5868);
    temp_r6_2 = arg0 + 0x50;
    func_0805E410(temp_r6_2, (i32)D_084D668C);
    temp_r1 = arg0 + 0x80;
    func_0805E410(temp_r1, (i32)D_084AE370);
    InitSpriteA223C(arg0 + 0xB0, temp_r4);
    temp_r0 = arg0 + 0xC4;
    ClearA223C(temp_r0);
    InitSpriteA223C(temp_r0 + 0x1C, temp_r6_2);
    temp_r0_2 = arg0 + 0xF4;
    ClearA223C(temp_r0_2);
    InitSpriteA223C(arg0 + 0x110, temp_r1);
    temp_r0_3 = arg0 + 0x124;
    ClearA223C(temp_r0_3);
    temp_r4_2 = arg0 + 0x174;
    TilePaletteManager_TilePool_Construct(temp_r4_2);
    M2C_FIELD(temp_r4_2, i32 *, 4) = TilePaletteManager_TilePool_AllocHandle(temp_r4_2, 7);
    temp_r4_3 = arg0 + 0x17C;
    TilePaletteManager_PalettePool_Construct(temp_r4_3);
    M2C_FIELD(temp_r4_3, i32 *, 4) = TilePaletteManager_PalettePool_AllocHandle(temp_r4_3);
    temp_r4_4 = arg0 + 0x184;
    TilePaletteManager_PalettePool_Construct(temp_r4_4);
    M2C_FIELD(temp_r4_4, i32 *, 4) = TilePaletteManager_PalettePool_AllocHandle(temp_r4_4);
    temp_r4_5 = arg0 + 0x18C;
    TilePaletteManager_PalettePool_Construct(temp_r4_5);
    M2C_FIELD(temp_r4_5, i32 *, 4) = TilePaletteManager_PalettePool_AllocHandle(temp_r4_5);
    temp_r4_6 = arg0 + 0x194;
    TilePaletteManager_TilePool_Construct(temp_r4_6);
    M2C_FIELD(temp_r4_6, i32 *, 4) = TilePaletteManager_TilePool_AllocHandle(temp_r4_6, 6);
    temp_r4_7 = arg0 + 0x19C;
    TilePaletteManager_PalettePool_Construct(temp_r4_7);
    M2C_FIELD(temp_r4_7, i32 *, 4) = TilePaletteManager_PalettePool_AllocHandle(temp_r4_7);
    temp_r4_8 = arg0 + 0x1A4;
    TilePaletteManager_TilePool_Construct(temp_r4_8);
    M2C_FIELD(temp_r4_8, i32 *, 4) = TilePaletteManager_TilePool_AllocHandle(temp_r4_8, 4);
    temp_r4_9 = arg0 + 0x1AC;
    TilePaletteManager_PalettePool_Construct(temp_r4_9);
    M2C_FIELD(temp_r4_9, i32 *, 4) = TilePaletteManager_PalettePool_AllocHandle(temp_r4_9);
    ((DateA223C *)(arg0+0x1DE))->season=0;
    ((DateA223C *)(arg0+0x1DE))->day=0;
    temp_r0_4 = arg0 + 0x21C;
    M2C_FIELD(arg0, i32 *, 0x21C) = (i32)D_080E7698;
    M2C_FIELD(temp_r0_4, i8 *, 4) = 0;
    M2C_FIELD(temp_r0_4, i8 *, 5) = 0;
    M2C_FIELD(temp_r0_4, i32 *, 8) = 0;
    M2C_FIELD(arg0, u8 *, 0x1DE) = (u8) M2C_FIELD(M2C_FIELD(arg0, void * volatile *, 8), u8 *, 0x11);
    temp_r0_5 = M2C_FIELD(M2C_FIELD(arg0, void * volatile *, 8), u8 *, 0x10);
    M2C_FIELD(arg0, u16 *, 0x1E0) = DateOrdinalA223C(temp_r0_5);
    if ((u32) ((u32) (M2C_FIELD(M2C_FIELD(arg0, void * volatile *, 8), u8 *, 0x12) << 0x1B) >> 0x1B) <= 5U) {
        u8 *dp = (u8 *)arg0 + 0x1DE;
        u32 day = ((DateA223C *)dp)->day;
        if (day == 0) {
            ((DateA223C *)dp)->season--;
            day = 0x1D;
        } else {
            day -= 1;
        }
        ((DateA223C *)dp)->day = day;
        temp_r1_2 = M2C_FIELD(arg0, u8 *, 0x1DE);
        if ((((u32) (temp_r1_2 << 0x1E) >> 0x1E) == 3) && (((u32) (temp_r1_2 << 0x19) >> 0x1B) == 0x1D)) {
            M2C_FIELD(arg0, u16 *, 0x1E0) = (u16) (M2C_FIELD(arg0, u16 *, 0x1E0) - 1);
        }
    }
    temp_r0_6 = (u32) (M2C_FIELD(arg0, u8 *, 0x1DE) << 0x1E) >> 0x1E;
    switch (temp_r0_6) {                            /* switch 1; irregular */
    case 0: M2C_FIELD(arg0,i16 *,0x1E2)=0; break;
    case 1: M2C_FIELD(arg0,i16 *,0x1E2)=1; break;
    case 2: M2C_FIELD(arg0,i16 *,0x1E2)=2; break;
    case 3: M2C_FIELD(arg0,i16 *,0x1E2)=3; break;
    }
    if (func_0809FE54(M2C_FIELD(arg0, void * volatile *, 8) + 0x1CD4) == 0) {
        i32 v1, v, v3;
        M2C_FIELD(arg0, u16 *, 0x1E6) = (v1 = 0xFFFF + HZ(gst));
        M2C_FIELD(arg0, i16 *, 0x1E8) = (v = -1 + HZ(gst + 1));
        M2C_FIELD(arg0, i16 *, 0x1EA) = (v3 = -1 + HZ(gst + 2));
    } else {
        temp_r4_10 = func_080A0EB8(M2C_FIELD(arg0, void * volatile *, 8) + 0x1CD4);
        sp18 = 0xC8;
        temp_r0_7 = M2C_FIELD(temp_r4_10, u8 *, 0);
        temp_r1_3 = ((temp_r0_7 >> 3) * 7) + ((u32) (temp_r0_7 << 0x1D) >> 0x1D);
        sp1C = temp_r1_3;
        {u32 *pb = &sp1C; i32 val; var_r0_2 = &sp18; if (sp18 > sp1C) var_r0_2 = pb; val = *var_r0_2 - 1; M2C_FIELD(arg0, i16 *, 0x1E6) = val;}
        temp_r1_4 = (u32) (M2C_FIELD(temp_r4_10, u8 *, 1) << 0x1E) >> 0x1E;
        switch (temp_r1_4) {                        /* switch 2; irregular */
        case 0: M2C_FIELD(arg0,i16 *,0x1E8)=0; break;
        case 1: M2C_FIELD(arg0,i16 *,0x1E8)=1; break;
        case 2: M2C_FIELD(arg0,i16 *,0x1E8)=2; break;
        case 3: M2C_FIELD(arg0,i16 *,0x1E8)=3; break;
        }
        var_r0 = ((u32) (M2C_FIELD(temp_r4_10, u8 *, 1) << 0x19) >> 0x1B) + 1;
        {u32 t = var_r0 | (gst << 16); M2C_FIELD(arg0, i16 *, 0x1EA) = t;}
    }
    return arg0;
}
