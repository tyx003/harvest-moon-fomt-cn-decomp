/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_Construct func_08007130
#define TilePaletteManager_PalettePool_AllocHandle func_08007374
#define TilePaletteManager_PalettePool_ReleaseHandle func_080073E8
#define TilePaletteManager_PaletteHandleSet_Init func_08007714
#define TilePaletteManager_PaletteHandleSet_Destroy func_0800771C
#define TilePaletteManager_TilePool_Construct func_0800787C
#define TilePaletteManager_TilePool_AllocHandle func_08007B5C
#define TilePaletteManager_TilePool_ReleaseHandle func_08007C30
#define TilePaletteManager_TileHandleSet_Init func_08008364
#define TilePaletteManager_TileHandleSet_Destroy func_0800836C
#define SceneContext_Construct func_0800844C
#define SoundManager_Unresolved_08008B5C func_08008B5C
#include "prelude.h"
#undef EC

typedef struct { i16 a,b,c,d,e; i32 f; u8 g,h; i32 i; u8 j; } ResetFields;
static inline void ResetFieldsInit(void *p) { ResetFields *q=p; q->a=0;q->b=0;q->c=0;q->d=0;q->e=0;q->f=0;q->g=0;q->h=0;q->i=0;q->j=0; }
typedef struct {i16 a,b;} ZeroPair7F88;
static inline void ZeroPairInit7F88(void *p, u16 v) { ZeroPair7F88 *q=p; q->a=v; q->b=v; }
typedef struct {u32 a,b,c;u16 d;u32 e,f;} RootInit;
static inline void InitRoot(void *p){RootInit *q=p;q->d=0;q->e=0;q->f=-1;}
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

i32 TilePaletteManager_PalettePool_Construct(i32);
u32 TilePaletteManager_PalettePool_AllocHandle();
void TilePaletteManager_PalettePool_ReleaseHandle(i32, u32);
void TilePaletteManager_PaletteHandleSet_Init(i32 *);
void TilePaletteManager_PaletteHandleSet_Destroy(void *, i32);
void *TilePaletteManager_TilePool_Construct(void *);
u32 TilePaletteManager_TilePool_AllocHandle();
void TilePaletteManager_TilePool_ReleaseHandle(i32, u32);
void TilePaletteManager_TileHandleSet_Init(i32 *);
void TilePaletteManager_TileHandleSet_Destroy(void **, i32);
M2C_UNK SceneContext_Construct(void *);                             /* extern */
i32 *SoundManager_Unresolved_08008B5C(i32 *, u8);
i32 *func_08050A4C(i32 *, i32, i32, i32, i32, i32, i32);
M2C_UNK func_0805E410(void *, i32);                  /* extern */
void *func_0805E568(u8 *, u8 *, i32, i32);
void *func_080C9F60(void *, i32);
M2C_UNK func_080E4BC4(void *, i32 *);                /* extern */

static inline void InitSprite(void *p,void *resource,i32 id){func_0805E568(p,resource,id,256);}

void *func_080C797C(void *arg0, i32 arg1) {
    i16 zb[1];
    u16 zero4;
    void *p434;
    void *footer;
    i32 sp0;
    M2C_UNK *sp4;
    M2C_UNK *sp8;
    M2C_UNK spC;
    M2C_UNK sp10;
    void *sp14;
    void *sp18;
    void *temp_r1_2;
    i32 *sp1C;
    i8 *sp20;
    void *sp24;
    void *sp28;
    void *sp2C;
    i8 *sp30;
    i8 *sp34;
    void *sp38;
    void *sp3C;
    i8 *sp40;
    void *sp44;
    void *sp48;
    void *sp4C;
    i32 *sp50;
    i8 *sp54;
    i32 temp_r5;
    i32 var_r5;
    i32 var_r8;
    void *temp_r0;
    void *temp_r0_2;
    void *temp_r1;
    void *temp_r4;
    void *temp_r4_10;
    void *temp_r4_11;
    void *temp_r4_2;
    void *temp_r4_3;
    void *temp_r4_4;
    void *temp_r4_5;
    void *temp_r4_6;
    void *temp_r4_7;
    void *temp_r4_8;
    void *temp_r4_9;
    void *temp_r5_2;
    void *temp_r6;
    void *var_r4;
    void *var_r4_2;
    void *var_r6;

    SceneContext_Construct(arg0);
    M2C_FIELD(arg0, i32 *, 4) = 0x080E79A0;
    M2C_FIELD(arg0, i32 *, 8) = arg1;
    InitRoot(arg0);
    SoundManager_Unresolved_08008B5C(arg0 + 0x18, 1);
    M2C_FIELD(arg0, i32 *, 0x1C) = 0;
    M2C_FIELD(arg0, i32 *, 0x20) = 0;
    M2C_FIELD(arg0, i32 *, 0x2A4) = 0;
    TilePaletteManager_TileHandleSet_Init(&spC);
    TilePaletteManager_PaletteHandleSet_Init(&sp10);
    sp0 = 0;
    sp4 = &spC;
    sp8 = &sp10;
    func_08050A4C(arg0 + 0x348, 0, 0x1C, 0, 0, (i32)&spC, (i32)&sp10);
    TilePaletteManager_PaletteHandleSet_Destroy(&sp10, 2);
    TilePaletteManager_TileHandleSet_Destroy((void *)&spC, 2);
    temp_r4 = arg0 + 0x354;
    TilePaletteManager_TilePool_Construct(temp_r4);
    M2C_FIELD(temp_r4, i32 *, 4) = TilePaletteManager_TilePool_AllocHandle(temp_r4, 2);
    temp_r4_2 = arg0 + 0x35C;
    TilePaletteManager_PalettePool_Construct((i32)temp_r4_2);
    M2C_FIELD(temp_r4_2, i32 *, 4) = TilePaletteManager_PalettePool_AllocHandle(temp_r4_2);
    temp_r4_3 = arg0 + 0x364;
    TilePaletteManager_TilePool_Construct(temp_r4_3);
    M2C_FIELD(temp_r4_3, i32 *, 4) = TilePaletteManager_TilePool_AllocHandle(temp_r4_3, 2);
    temp_r4_4 = arg0 + 0x36C;
    TilePaletteManager_PalettePool_Construct((i32)temp_r4_4);
    M2C_FIELD(temp_r4_4, i32 *, 4) = TilePaletteManager_PalettePool_AllocHandle(temp_r4_4);
    temp_r4_5 = arg0 + 0x374;
    TilePaletteManager_TilePool_Construct(temp_r4_5);
    M2C_FIELD(temp_r4_5, i32 *, 4) = TilePaletteManager_TilePool_AllocHandle(temp_r4_5, 1);
    temp_r4_6 = arg0 + 0x37C;
    TilePaletteManager_TilePool_Construct(temp_r4_6);
    M2C_FIELD(temp_r4_6, i32 *, 4) = TilePaletteManager_TilePool_AllocHandle(temp_r4_6, 1);
    temp_r4_7 = arg0 + 0x384;
    TilePaletteManager_PalettePool_Construct((i32)temp_r4_7);
    M2C_FIELD(temp_r4_7, i32 *, 4) = TilePaletteManager_PalettePool_AllocHandle(temp_r4_7);
    temp_r4_8 = arg0 + 0x38C;
    TilePaletteManager_TilePool_Construct(temp_r4_8);
    M2C_FIELD(temp_r4_8, i32 *, 4) = TilePaletteManager_TilePool_AllocHandle(temp_r4_8, 1);
    temp_r4_9 = arg0 + 0x394;
    TilePaletteManager_TilePool_Construct(temp_r4_9);
    M2C_FIELD(temp_r4_9, i32 *, 4) = TilePaletteManager_TilePool_AllocHandle(temp_r4_9, 1);
    temp_r4_10 = arg0 + 0x39C;
    TilePaletteManager_PalettePool_Construct((i32)temp_r4_10);
    M2C_FIELD(temp_r4_10, i32 *, 4) = TilePaletteManager_PalettePool_AllocHandle(temp_r4_10);
    var_r4 = arg0 + 0x3A4;
    var_r5 = 8;
    sp50 = (i32 *)&sp14;
    do {
        TilePaletteManager_TilePool_Construct(var_r4);
        M2C_FIELD(var_r4, i32 *, 4) = 0;
        var_r4 += 8;
        var_r5 -= 1;
    } while (var_r5 != -1);
    var_r4_2 = arg0 + 0x3EC;
    var_r5 = 8;
    sp48 = arg0 + 0x568;
    temp_r0 = arg0 + 0x57C;
    sp20 = arg0 + 0x598;
    sp28 = arg0 + 0x5A0;
    temp_r1 = arg0 + 0x5B4;
    sp34 = arg0 + 0x5D0;
    sp38 = arg0 + 0x5D8;
    sp3C = arg0 + 0x5EC;
    sp40 = arg0 + 0x608;
    sp44 = arg0 + 0x610;
    sp4C = arg0 + 0x624;
    sp54 = arg0 + 0x640;
    sp1C = arg0 + 0x648;
    sp24 = arg0 + 0x64C;
    sp2C = arg0 + 0x660;
    sp30 = arg0 + 0x67C;
    do {
        TilePaletteManager_PalettePool_Construct((i32)var_r4_2);
        M2C_FIELD(var_r4_2, i32 *, 4) = 0;
        var_r4_2 += 8;
        var_r5 -= 1;
    } while (var_r5 != -1);
    p434 = arg0 + 0x434;
    zb[0] = 0; zero4 = 0;
    M2C_FIELD(p434, i16 *, 0) = zb[0];
    { void *p438 = arg0 + 0x438; sp14 = arg0; func_080E4BC4(p438, sp50); }
    temp_r6 = arg0 + 0x4D4;
    func_0805E410(temp_r6, 0x082AD1F0);
    temp_r1_2 = arg0 + 0x504;
    sp18 = temp_r1_2;
    func_0805E410(sp18, 0x084AE370);
    temp_r0_2 = arg0 + 0x534;
    func_0805E410(temp_r0_2, 0x084D9690);
    ZeroPairInit7F88(arg0 + 0x564, zero4);
    InitSprite(sp48, temp_r6, 0);
    ResetFieldsInit(temp_r0);
    *sp20 = 0;
    ZeroPairInit7F88(arg0 + 0x59C, zero4);
    InitSprite(sp28, temp_r6, 1);
    ResetFieldsInit(temp_r1);
    *sp34 = 0;
    ZeroPairInit7F88(arg0 + 0x5D4, zero4);
    InitSprite(sp38, temp_r0_2, 0);
    ResetFieldsInit(sp3C);
    *sp40 = 0;
    ZeroPairInit7F88(arg0 + 0x60C, zero4);
    InitSprite(sp44, temp_r0_2, 1);
    ResetFieldsInit(sp4C);
    *sp54 = 0;
    footer = arg0 + 0x644;
    M2C_FIELD(footer, i16 *, 0) = 0xC;
    *sp1C = 0x28;
    InitSprite(sp24, temp_r1_2, 0);
    ResetFieldsInit(sp2C);
    *sp30 = 1;
    M2C_FIELD(footer, i32 *, 0x3C) = 0;
    func_080C9F60(arg0 + 0x684, (i32)arg0);
    M2C_FIELD(arg0, i8 *, 0x6A0) = 0;
    M2C_FIELD(arg0, i8 *, 0x6A1) = 0;
    M2C_FIELD(arg0, i8 *, 0x6A2) = 0;
    M2C_FIELD(arg0, i8 *, 0x6A3) = 0;
    var_r8 = 0;
    var_r6 = arg0 + 0x3A8;
top: do {
    temp_r5 = var_r8 * 8;
    temp_r4_11 = (void*)(temp_r5 + (u32)arg0); temp_r4_11 += 0x3A4;
    TilePaletteManager_TilePool_ReleaseHandle((i32)temp_r4_11, M2C_FIELD(var_r6, i32 *, 0));
    M2C_FIELD(var_r6, i32 *, 0) = TilePaletteManager_TilePool_AllocHandle(temp_r4_11, 2);
    temp_r5_2 = (void*)(temp_r5 + (u32)arg0); temp_r5_2 += 0x3EC;
    TilePaletteManager_PalettePool_ReleaseHandle((i32)temp_r5_2, M2C_FIELD(var_r6, i32 *, 0x48));
    M2C_FIELD(var_r6, i32 *, 0x48) = TilePaletteManager_PalettePool_AllocHandle(temp_r5_2);
    var_r6 += 8;
    var_r8 += 1;
    } while (0); if (var_r8 <= 8) goto top;
    return arg0;
}
