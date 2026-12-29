/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_Construct func_08007130
#define TilePaletteManager_PalettePool_AllocHandle func_08007374
#define TilePaletteManager_PalettePool_ReleaseHandle func_080073E8
#define TilePaletteManager_PaletteHandleSet_Init func_08007714
#define TilePaletteManager_PaletteHandleSet_Destroy func_0800771C
#define TilePaletteManager_TileHandleSet_Init func_08008364
#define TilePaletteManager_TileHandleSet_Destroy func_0800836C
#define SceneContext_Construct func_0800844C
#define SceneContext_GetDisplayRegs func_08008920
#define SoundManager_Unresolved_08008B5C func_08008B5C
#define ScreenFade_StateConstruct func_08009308
#include "prelude.h"
#undef EC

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

void *func_080005D4(i32);                            /* extern */
M2C_UNK TilePaletteManager_PalettePool_Construct(void *);                       /* extern */
i32 TilePaletteManager_PalettePool_AllocHandle(void *);                           /* extern */
M2C_UNK TilePaletteManager_PalettePool_ReleaseHandle(void *, i32);                  /* extern */
M2C_UNK TilePaletteManager_PaletteHandleSet_Init(M2C_UNK *);                    /* extern */
M2C_UNK TilePaletteManager_PaletteHandleSet_Destroy(M2C_UNK *, i32);               /* extern */
M2C_UNK TilePaletteManager_TileHandleSet_Init(M2C_UNK *);                    /* extern */
M2C_UNK TilePaletteManager_TileHandleSet_Destroy(M2C_UNK *, i32);               /* extern */
M2C_UNK SceneContext_Construct(void *);                             /* extern */
i32 SceneContext_GetDisplayRegs(void *);                           /* extern */
M2C_UNK SoundManager_Unresolved_08008B5C(void *, i32);                  /* extern */
M2C_UNK ScreenFade_StateConstruct(void *, i32);                  /* extern */
i32 func_08050A4C(void *, i32, i32, i32, i32, M2C_UNK *, M2C_UNK *); /* extern */
M2C_UNK func_08050BDC(i32, i32);                     /* extern */
i32 func_0805E410(void *, i32);                      /* extern */
M2C_UNK func_080B36C4(void *);                       /* extern */
u16 func_080D0680(i32, i32);                         /* extern */
M2C_UNK func_080D32E0(void *, void *);               /* extern */

typedef struct {i32 a;i16 b;} InitPair;
typedef struct {i32 object,value;} CellB3;
static inline void ClearPair(void *p){((InitPair*)p)->a=0;((InitPair*)p)->b=0;}
void *func_080B36FC(void *arg0, void *arg1) {
    M2C_UNK spC;
    M2C_UNK sp10;
    i32 k25;
    void *spSL;
    void *sp14;
    void *sp18;
    void *sp1C;
    void *sp20;
    void *sp24;
    void *sp28;
    void *sp2C;
    void *sp30;
    void *sp34;
    void *sp38;
    void *sp3C;
    void *sp40;
    void *sp44;
    void *sp48;
    void *sp4C;
    void *sp50;
    void *sp54;
    void *sp58;
    void *sp5C;
    void *sp60;
    void *sp64;
    void *sp68;
    void *sp6C;
    i32 *var_r1;
    i32 *var_r1_10;
    i32 *var_r1_11;
    i32 *var_r1_2;
    i32 *var_r1_3;
    i32 *var_r1_4;
    i32 *var_r1_5;
    i32 *var_r1_6;
    i32 *var_r1_7;
    i32 *var_r1_8;
    i32 *var_r1_9;
    i32 *var_r5_3;
    i32 *var_r5_4;
    i32 temp_r1;
    i32 var_r0;
    i32 var_r0_10;
    i32 var_r0_11;
    i32 var_r0_13;
    i32 var_r0_15;
    i32 var_r0_17;
    i32 var_r0_2;
    i32 var_r0_3;
    i32 var_r0_4;
    i32 var_r0_5;
    i32 var_r0_7;
    i32 var_r0_8;
    i32 var_r2;
    i32 var_r2_2;
    i32 var_r2_3;
    i32 var_r2_4;
    i32 var_r2_5;
    i32 var_r5;
    i32 var_r5_2;
    i32 var_r7;
    i32 var_r7_2;
    void *temp_r4;
    void *temp_r4_2;
    void *temp_r4_3;
    void *temp_r4_4;
    void *temp_r4_5;
    void *temp_r4_6;
    void *temp_r4_7;
    void *temp_r4_8;
    void *temp_r5;
    void *var_r0_12;
    void *var_r0_14;
    void *var_r0_16;
    void *var_r0_6;
    void *var_r0_9;
    void *var_r4;
    void *var_r4_2;

    SceneContext_Construct(arg0);
    M2C_FIELD(arg0, i32 *, 4) = 0x080E794C;
    M2C_FIELD(arg0, i8 *, 8) = 0;
    var_r0 = 5;
    do {
        var_r0 -= 1;
    } while (var_r0 != -1);
    SoundManager_Unresolved_08008B5C(arg0 + 0x704, 0);
    SoundManager_Unresolved_08008B5C(arg0 + 0x708, 1);
    SoundManager_Unresolved_08008B5C(arg0 + 0x70C, 2);
    SoundManager_Unresolved_08008B5C(arg0 + 0x710, 3);
    SoundManager_Unresolved_08008B5C(arg0 + 0x714, 4);
    temp_r4 = func_080005D4(4);
    TilePaletteManager_TileHandleSet_Init(&spC);
    TilePaletteManager_PaletteHandleSet_Init(&sp10);
    M2C_FIELD(arg0, i32 *, 0x718) = func_08050A4C(temp_r4, 0, 0xF, 0, 0, &spC, &sp10);
    TilePaletteManager_PaletteHandleSet_Destroy(&sp10, 2);
    TilePaletteManager_TileHandleSet_Destroy(&spC, 2);
    temp_r4_2 = arg0 + 0x71C;
    TilePaletteManager_PalettePool_Construct(temp_r4_2);
    M2C_FIELD(temp_r4_2, i32 *, 4) = 0;
    temp_r4_3 = arg0 + 0x724;
    TilePaletteManager_PalettePool_Construct(temp_r4_3);
    M2C_FIELD(temp_r4_3, i32 *, 4) = 0;
    var_r4 = arg0 + 0x72C;
    var_r5 = 1;
    spSL = arg0 + 0x8DC;
    sp14 = arg0 + 0x8E4;
    sp18 = arg0 + 0x8EC;
    sp1C = arg0 + 0x904;
    sp24 = arg0 + 0x90C;
    sp2C = arg0 + 0x914;
    sp4C = arg0 + 0x97C;
    sp50 = arg0 + 0x984;
    sp54 = arg0 + 0x98C;
    sp58 = arg0 + 0x9A4;
    sp5C = arg0 + 0x9AC;
    sp60 = arg0 + 0x9B4;
    sp64 = arg0 + 0x9CC;
    sp68 = arg0 + 0x9D4;
    sp6C = arg0 + 0x9DC;
    sp20 = arg0 + 0xA8C;
    sp28 = arg0 + 0xA94;
    sp30 = arg0 + 0xA9C;
    sp34 = arg0 + 0xAB0;
    sp38 = arg0 + 0xAB8;
    sp3C = arg0 + 0xAC0;
    sp40 = arg0 + 0xAD4;
    sp44 = arg0 + 0xADC;
    sp48 = arg0 + 0xAE4;
    do {
        TilePaletteManager_PalettePool_Construct(var_r4);
        M2C_FIELD(var_r4, i32 *, 4) = 0;
        var_r4 += 8;
        var_r5 -= 1;
    } while (var_r5 != -1);
    var_r4_2 = arg0 + 0x73C;
    var_r5 = 7;
    do {
        TilePaletteManager_PalettePool_Construct(var_r4_2);
        M2C_FIELD(var_r4_2, i32 *, 4) = 0;
        var_r4_2 += 8;
        var_r5 -= 1;
    } while (var_r5 != -1);
    M2C_FIELD(arg0, i32 *, 0x77C) = func_0805E410(func_080005D4(0x30), 0x08311B84);
    M2C_FIELD(arg0, i32 *, 0x780) = func_0805E410(func_080005D4(0x30), 0x084C3FAC);
    M2C_FIELD(arg0, i32 *, 0x784) = func_0805E410(func_080005D4(0x30), 0x084A3678);
    M2C_FIELD(arg0, i32 *, 0x788) = func_0805E410(func_080005D4(0x30), 0x084BE2AC);
    M2C_FIELD(arg0, i32 *, 0x78C) = func_0805E410(func_080005D4(0x30), 0x084C1130);
    M2C_FIELD(arg0, i32 *, 0x790) = func_0805E410(func_080005D4(0x30), 0x084B7CA8);
    M2C_FIELD(arg0, i32 *, 0x794) = func_0805E410(func_080005D4(0x30), 0x084C3014);
    M2C_FIELD(arg0, i32 *, 0x798) = func_0805E410(func_080005D4(0x30), 0x084AF5C8);
    M2C_FIELD(arg0, i32 *, 0x79C) = func_0805E410(func_080005D4(0x30), 0x084C6B4C);
    temp_r4_4 = func_080005D4(0x10);
    temp_r1 = SceneContext_GetDisplayRegs(arg0);
    M2C_FIELD(temp_r4_4, i32 *, 0) = 0;
    M2C_FIELD(temp_r4_4, i32 *, 4) = 0;
    M2C_FIELD(temp_r4_4, i32 *, 8) = 0x080E4FC0;
    ScreenFade_StateConstruct(temp_r4_4 + 0xC, temp_r1);
    M2C_FIELD(arg0, void **, 0x7A0) = temp_r4_4;
    var_r1 = arg0 + 0x7A4;
    var_r0_2 = 1;
    do {
        *var_r1 = 0;
        var_r1++;
        var_r0_2 -= 1;
    } while (var_r0_2 != -1);
    var_r1_2 = arg0 + 0x7AC;
    var_r0_3 = 1;
    do {
        *var_r1_2 = 0;
        var_r1_2++;
        var_r0_3 -= 1;
    } while (var_r0_3 != -1);
    var_r1_3 = arg0 + 0x7B4;
    var_r0_4 = 4;
    do {
        *var_r1_3 = 0;
        var_r1_3++;
        var_r0_4 -= 1;
    } while (var_r0_4 != -1);
    var_r1_4 = arg0 + 0x7C8;
    var_r0_5 = 4;
    do {
        *var_r1_4 = 0;
        var_r1_4++;
        var_r0_5 -= 1;
    } while (var_r0_5 != -1);
    var_r2 = 4;
    var_r0_6 = arg0 + 0x7DC;
    do {
        ClearPair(var_r0_6 + 0);
        ClearPair(var_r0_6 + 8);
        ClearPair(var_r0_6 + 0x10);
        ClearPair(var_r0_6 + 0x18);
        var_r0_6 += 0x20;
        var_r2 -= 1;
    } while (var_r2 != -1);
    var_r1_5 = arg0 + 0x87C;
    var_r0_7 = 1;
    do {
        *var_r1_5 = 0;
        var_r1_5++;
        var_r0_7 -= 1;
    } while (var_r0_7 != -1);
    var_r1_6 = arg0 + 0x884;
    var_r0_8 = 1;
    do {
        *var_r1_6 = 0;
        var_r1_6++;
        var_r0_8 -= 1;
    } while (var_r0_8 != -1);
    var_r2_2 = 1;
    var_r0_9 = arg0 + 0x88C;
    do {
        ClearPair(var_r0_9 + 0);
        ClearPair(var_r0_9 + 8);
        ClearPair(var_r0_9 + 0x10);
        ClearPair(var_r0_9 + 0x18);
        var_r0_9 += 0x20;
        var_r2_2 -= 1;
    } while (var_r2_2 != -1);
    M2C_FIELD(arg0, i32 *, 0x8CC) = 0;
    M2C_FIELD(arg0, i32 *, 0x8D0) = 0;
    ClearPair(arg0 + 0x8D4);
    M2C_FIELD(spSL, i32 *, 0) = 0;
    M2C_FIELD(spSL, i16 *, 4) = 0;
    M2C_FIELD(sp14, i32 *, 0) = 0;
    M2C_FIELD(sp14, i16 *, 4) = 0;
    M2C_FIELD(sp18, i32 *, 0) = 0;
    M2C_FIELD(sp18, i16 *, 4) = 0;
    M2C_FIELD(arg0, i32 *, 0x8F4) = 0;
    M2C_FIELD(arg0, i32 *, 0x8F8) = 0;
    ClearPair(arg0 + 0x8FC);
    M2C_FIELD(sp1C, i32 *, 0) = 0;
    M2C_FIELD(sp1C, i16 *, 4) = 0;
    M2C_FIELD(sp24, i32 *, 0) = 0;
    M2C_FIELD(sp24, i16 *, 4) = 0;
    M2C_FIELD(sp2C, i32 *, 0) = 0;
    M2C_FIELD(sp2C, i16 *, 4) = 0;
    var_r1_7 = arg0 + 0x91C;
    var_r0_10 = 1;
    do {
        *var_r1_7 = 0;
        var_r1_7++;
        var_r0_10 -= 1;
    } while (var_r0_10 != -1);
    var_r1_8 = arg0 + 0x924;
    var_r0_11 = 1;
    do {
        *var_r1_8 = 0;
        var_r1_8++;
        var_r0_11 -= 1;
    } while (var_r0_11 != -1);
    var_r2_3 = 1;
    var_r0_12 = arg0 + 0x92C;
    do {
        ClearPair(var_r0_12 + 0);
        ClearPair(var_r0_12 + 8);
        ClearPair(var_r0_12 + 0x10);
        ClearPair(var_r0_12 + 0x18);
        var_r0_12 += 0x20;
        var_r2_3 -= 1;
    } while (var_r2_3 != -1);
    M2C_FIELD(arg0, i32 *, 0x96C) = 0;
    M2C_FIELD(arg0, i32 *, 0x970) = 0;
    ClearPair(arg0 + 0x974);
    M2C_FIELD(sp4C, i32 *, 0) = 0;
    M2C_FIELD(sp4C, i16 *, 4) = 0;
    M2C_FIELD(sp50, i32 *, 0) = 0;
    M2C_FIELD(sp50, i16 *, 4) = 0;
    M2C_FIELD(sp54, i32 *, 0) = 0;
    M2C_FIELD(sp54, i16 *, 4) = 0;
    M2C_FIELD(arg0, i32 *, 0x994) = 0;
    M2C_FIELD(arg0, i32 *, 0x998) = 0;
    ClearPair(arg0 + 0x99C);
    M2C_FIELD(sp58, i32 *, 0) = 0;
    M2C_FIELD(sp58, i16 *, 4) = 0;
    M2C_FIELD(sp5C, i32 *, 0) = 0;
    M2C_FIELD(sp5C, i16 *, 4) = 0;
    M2C_FIELD(sp60, i32 *, 0) = 0;
    M2C_FIELD(sp60, i16 *, 4) = 0;
    M2C_FIELD(arg0, i32 *, 0x9BC) = 0;
    M2C_FIELD(arg0, i32 *, 0x9C0) = 0;
    ClearPair(arg0 + 0x9C4);
    M2C_FIELD(sp64, i32 *, 0) = 0;
    M2C_FIELD(sp64, i16 *, 4) = 0;
    M2C_FIELD(sp68, i32 *, 0) = 0;
    M2C_FIELD(sp68, i16 *, 4) = 0;
    M2C_FIELD(sp6C, i32 *, 0) = 0;
    M2C_FIELD(sp6C, i16 *, 4) = 0;
    M2C_FIELD(arg0, i32 *, 0x9E4) = 0;
    var_r1_9 = arg0 + 0x9E8;
    var_r0_13 = 1;
    do {
        *var_r1_9 = 0;
        var_r1_9++;
        var_r0_13 -= 1;
    } while (var_r0_13 != -1);
    var_r2_4 = 1;
    var_r0_14 = arg0 + 0x9F0;
    do {
        ClearPair(var_r0_14 + 0);
        ClearPair(var_r0_14 + 8);
        ClearPair(var_r0_14 + 0x10);
        ClearPair(var_r0_14 + 0x18);
        var_r0_14 += 0x20;
        var_r2_4 -= 1;
    } while (var_r2_4 != -1);
    M2C_FIELD(arg0, i32 *, 0xA30) = 0;
    var_r1_10 = arg0 + 0xA34;
    var_r0_15 = 1;
    do {
        *var_r1_10 = 0;
        var_r1_10++;
        var_r0_15 -= 1;
    } while (var_r0_15 != -1);
    var_r2_5 = 1;
    var_r0_16 = arg0 + 0xA3C;
    do {
        ClearPair(var_r0_16 + 0);
        ClearPair(var_r0_16 + 8);
        ClearPair(var_r0_16 + 0x10);
        ClearPair(var_r0_16 + 0x18);
        var_r0_16 += 0x20;
        var_r2_5 -= 1;
    } while (var_r2_5 != -1);
    M2C_FIELD(arg0, i32 *, 0xA7C) = 0;
    M2C_FIELD(arg0, i32 *, 0xA80) = 0;
    ClearPair(arg0 + 0xA84);
    M2C_FIELD(sp20, i32 *, 0) = 0;
    M2C_FIELD(sp20, i16 *, 4) = 0;
    M2C_FIELD(sp28, i32 *, 0) = 0;
    M2C_FIELD(sp28, i16 *, 4) = 0;
    M2C_FIELD(sp30, i32 *, 0) = 0;
    M2C_FIELD(sp30, i16 *, 4) = 0;
    M2C_FIELD(arg0, i32 *, 0xAA4) = 0;
    ClearPair(arg0 + 0xAA8);
    M2C_FIELD(sp34, i32 *, 0) = 0;
    M2C_FIELD(sp34, i16 *, 4) = 0;
    M2C_FIELD(sp38, i32 *, 0) = 0;
    M2C_FIELD(sp38, i16 *, 4) = 0;
    M2C_FIELD(sp3C, i32 *, 0) = 0;
    M2C_FIELD(sp3C, i16 *, 4) = 0;
    M2C_FIELD(arg0, i32 *, 0xAC8) = 0;
    ClearPair(arg0 + 0xACC);
    M2C_FIELD(sp40, i32 *, 0) = 0;
    M2C_FIELD(sp40, i16 *, 4) = 0;
    M2C_FIELD(sp44, i32 *, 0) = 0;
    M2C_FIELD(sp44, i16 *, 4) = 0;
    M2C_FIELD(sp48, i32 *, 0) = 0;
    M2C_FIELD(sp48, i16 *, 4) = 0;
    var_r1_11 = arg0 + 0xAEC;
    var_r0_17 = 9;
    do {
        *var_r1_11 = 0;
        var_r1_11++;
        var_r0_17 -= 1;
    } while (var_r0_17 != -1);
    temp_r5 = arg0 + 0xB1C;
    func_080B36C4(temp_r5);
    M2C_FIELD(arg0, i8 *, 0xB30) = 0;
    M2C_FIELD(arg0, i8 *, 0xB58) = 0;
    M2C_FIELD(arg0, i8 *, 0xB59) = 0x5A;
    { i8 *m = (i8 *)arg0 + 0xB5A; k25 = 0x19; *m = k25; }
    M2C_FIELD(arg0, i8 *, 0xB5B) = k25;
    M2C_FIELD(arg0, i8 *, 0xB5C) = 2;
    M2C_FIELD(arg0, i8 *, 0xB5D) = 0x10;
    M2C_FIELD(arg0, i8 *, 0xB5E) = k25;
    M2C_FIELD(arg0, i16 *, 0xB60) = k25;
    M2C_FIELD(arg0, i16 *, 0xB62) = k25;
    M2C_FIELD(arg0, i16 *, 0xB64) = 0x22;
    M2C_FIELD(arg0, i16 *, 0xB66) = k25;
    M2C_FIELD(arg0, i16 *, 0xB68) = 0x24;
    M2C_FIELD(arg0, i8 *, 0xB6A) = 0x46;
    M2C_FIELD(arg0, i8 *, 0xB6B) = 0x14;
    M2C_FIELD(arg0, i8 *, 0xB6C) = 0x3C;
    M2C_FIELD(arg0, i8 *, 0xB6D) = 0x73;
    M2C_FIELD(arg0, i8 *, 0xB6E) = 0x3C;
    M2C_FIELD(arg0, i8 *, 0xB6F) = 0x73;
    M2C_FIELD(arg0, i8 *, 0xB70) = 0x3C;
    M2C_FIELD(arg0, i8 *, 0xB71) = 0x73;
    M2C_FIELD(arg0, u16 *, 0xB72) = 0x2DU;
    M2C_FIELD(arg0, u8 *, 0xB74) = 0xB4;
    M2C_FIELD(arg0, i8 *, 0xB75) = 0x78;
    M2C_FIELD(arg0, u8 *, 0xB76) = 0xB4;
    M2C_FIELD(arg0, u8 *, 0xB77) = 0xB4;
    func_080D32E0(temp_r5, arg1);
    { u8 t = M2C_FIELD(arg1, u8 *, 0x10); M2C_FIELD(arg0, u8 *, 0xB2C) = t; }
    { u8 t = M2C_FIELD(arg1, u8 *, 0x11); M2C_FIELD(arg0, u8 *, 0xB2D) = t; }
    M2C_FIELD(arg0, u16 *, 0xB72) = func_080D0680(M2C_FIELD(arg0, u16 *, 0xB72) << 0x10, 0x168);
    temp_r4_5 = arg0 + 0x71C;
    TilePaletteManager_PalettePool_ReleaseHandle(temp_r4_5, M2C_FIELD(temp_r4_5, i32 *, 4));
    M2C_FIELD(temp_r4_5, i32 *, 4) = TilePaletteManager_PalettePool_AllocHandle(temp_r4_5);
    temp_r4_6 = arg0 + 0x724;
    TilePaletteManager_PalettePool_ReleaseHandle(temp_r4_6, M2C_FIELD(temp_r4_6, i32 *, 4));
    M2C_FIELD(temp_r4_6, i32 *, 4) = TilePaletteManager_PalettePool_AllocHandle(temp_r4_6);
    var_r7 = 0;
    do {
        u8 *e = (u8 *)(var_r7 * 8 + (u32)arg0);
        i32 *pv = &((CellB3 *)((u8 *)arg0 + 0x730))[var_r7].object;
        e += 0x72C;
        TilePaletteManager_PalettePool_ReleaseHandle(e, *pv);
        *pv = TilePaletteManager_PalettePool_AllocHandle(e);
        var_r7++;
    } while (var_r7 <= 1);
    var_r7_2 = 0;
    do {
        u8 *e = (u8 *)(var_r7_2 * 8 + (u32)arg0);
        i32 *pv = &((CellB3 *)((u8 *)arg0 + 0x740))[var_r7_2].object;
        e += 0x73C;
        TilePaletteManager_PalettePool_ReleaseHandle(e, *pv);
        *pv = TilePaletteManager_PalettePool_AllocHandle(e);
        var_r7_2++;
    } while (var_r7_2 <= 7);
    func_08050BDC(M2C_FIELD(arg0, i32 *, 0x718), 0);
    return arg0;
}
