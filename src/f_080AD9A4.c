/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PaletteHandleSet_Init func_08007714
#define TilePaletteManager_PaletteHandleSet_Destroy func_0800771C
#define TilePaletteManager_TilePool_Construct func_0800787C
#define TilePaletteManager_TileHandleSet_Init func_08008364
#define TilePaletteManager_TileHandleSet_Destroy func_0800836C
#define SceneContext_Construct func_0800844C
#define SceneContext_GetDisplayRegs func_08008920
#define SoundManager_Unresolved_08008B5C func_08008B5C
#define ScreenFade_StateConstruct func_08009308
#include "prelude.h"
#undef EC

extern u8 D_080E4FA0[],D_080E4FB0[],D_080E4FC0[],D_080E7930[];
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
M2C_UNK TilePaletteManager_PaletteHandleSet_Init(M2C_UNK *);                    /* extern */
M2C_UNK TilePaletteManager_PaletteHandleSet_Destroy(M2C_UNK *, i32);               /* extern */
M2C_UNK TilePaletteManager_TilePool_Construct(void *);                       /* extern */
M2C_UNK TilePaletteManager_TileHandleSet_Init(M2C_UNK *);                    /* extern */
M2C_UNK TilePaletteManager_TileHandleSet_Destroy(M2C_UNK *, i32);               /* extern */
M2C_UNK SceneContext_Construct();                             /* extern */
i32 SceneContext_GetDisplayRegs(void *);                           /* extern */
M2C_UNK SoundManager_Unresolved_08008B5C(void *, i32);                  /* extern */
M2C_UNK ScreenFade_StateConstruct(void *, i32);                  /* extern */
i32 func_08050A4C(void *, i32, i32, i32, i32, M2C_UNK *, M2C_UNK *); /* extern */
i32 func_0805E410(void *, i32);                      /* extern */

typedef struct {i32 a;i16 b;} RecordAD;
static inline void clearAD(void *p){((RecordAD *)p)->a=0;((RecordAD *)p)->b=0;}
void *func_080AD9A4(void *arg0, void *arg1) {
    M2C_UNK spC;
    M2C_UNK sp10;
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
    i32 *var_r1;
    i32 *var_r1_2;
    i32 *var_r1_3;
    i32 *var_r1_4;
    i32 *var_r1_5;
    i32 *var_r1_6;
    i32 *var_r3;
    void *pair0,*pair1,*pair2,*pair3,*pair4,*pair5;
    u8 flag;
    i32 temp_r1;
    i32 var_r0;
    i32 var_r0_10;

    i32 var_r0_3;
    i32 var_r0_5;
    i32 var_r0_6;
    i32 var_r0_8;
    i32 var_r0_9;
    i32 var_r2;
    i32 var_r2_2;
    i32 var_r2_3;
    void *temp_r0;
    void *temp_r0_2;
    void *temp_r5;
    void *temp_r5_2;
    void *temp_r5_3;
    void *var_r0_11;
    void *var_r0_4;
    void *var_r0_7;

    sp14 = arg1;
    SceneContext_Construct();
    M2C_FIELD(arg0, i32 *, 4) = (i32)D_080E7930;
    var_r0 = 2;
    do {
        var_r0 -= 1;
    } while (var_r0 != -1);
    temp_r5 = func_080005D4(4);
    TilePaletteManager_TileHandleSet_Init(&spC);
    TilePaletteManager_PaletteHandleSet_Init(&sp10);
    M2C_FIELD(arg0, i32 *, 0x418) = func_08050A4C(temp_r5, 0, 0x18, 0, 0, &spC, &sp10);
    TilePaletteManager_PaletteHandleSet_Destroy(&sp10, 2);
    TilePaletteManager_TileHandleSet_Destroy(&spC, 2);
    M2C_FIELD(arg0, i32 *, 0x41C) = func_0805E410(func_080005D4(0x30), 0x084C4718);
    M2C_FIELD(arg0, i32 *, 0x420) = func_0805E410(func_080005D4(0x30), 0x084C3FAC);
    M2C_FIELD(arg0, i32 *, 0x424) = func_0805E410(func_080005D4(0x30), 0x084C6708);
    M2C_FIELD(arg0, i32 *, 0x428) = func_0805E410(func_080005D4(0x30), 0x08311B84);
    M2C_FIELD(arg0, i32 *, 0x42C) = func_0805E410(func_080005D4(0x30), 0x084C0FBC);
    M2C_FIELD(arg0, i32 *, 0x430) = func_0805E410(func_080005D4(0x30), 0x084A3678);
    M2C_FIELD(arg0, i32 *, 0x434) = func_0805E410(func_080005D4(0x30), 0x084B1FCC);
    M2C_FIELD(arg0, i32 *, 0x438) = func_0805E410(func_080005D4(0x30), 0x084C3840);
    temp_r5_2 = func_080005D4(0x10);
    temp_r1 = SceneContext_GetDisplayRegs(arg0);
    M2C_FIELD(temp_r5_2, i32 *, 0) = 0;
    M2C_FIELD(temp_r5_2, i32 *, 4) = 0;
    M2C_FIELD(temp_r5_2, i32 *, 8) = (i32)D_080E4FC0;
    ScreenFade_StateConstruct(temp_r5_2 + 0xC, temp_r1);
    M2C_FIELD(arg0, void **, 0x43C) = temp_r5_2;
    M2C_FIELD(arg0, i32 *, 0x460) = 0;
    M2C_FIELD(arg0, i32 *, 0x464) = 0;
    clearAD(arg0 + 0x468);
    clearAD(arg0 + 0x470);
    clearAD(arg0 + 0x478);
    clearAD(arg0 + 0x480);
    M2C_FIELD(arg0, i32 *, 0x488) = 0;
    M2C_FIELD(arg0, i32 *, 0x48C) = 0;
    clearAD(arg0 + 0x490);
    clearAD(arg0 + 0x498);
    clearAD(arg0 + 0x4A0);
    clearAD(arg0 + 0x4A8);
    M2C_FIELD(arg0, i32 *, 0x4B0) = 0;
    M2C_FIELD(arg0, i32 *, 0x4B4) = 0;
    clearAD(arg0 + 0x4B8);
    clearAD(arg0 + 0x4C0);
    clearAD(arg0 + 0x4C8);
    clearAD(arg0 + 0x4D0);
    M2C_FIELD(arg0, i32 *, 0x4D8) = 0;
    M2C_FIELD(arg0, i32 *, 0x4DC) = 0;
    clearAD(arg0 + 0x4E0);
    clearAD(arg0 + 0x4E8);
    clearAD(arg0 + 0x4F0);
    clearAD(arg0 + 0x4F8);
    M2C_FIELD(arg0, i32 *, 0x500) = 0;
    M2C_FIELD(arg0, i32 *, 0x504) = 0;
    clearAD(arg0 + 0x508);
    clearAD(arg0 + 0x510);
    clearAD(arg0 + 0x518);
    clearAD(arg0 + 0x520);
    M2C_FIELD(arg0, i32 *, 0x528) = 0;
    M2C_FIELD(arg0, i32 *, 0x52C) = 0;
    clearAD(arg0 + 0x530);
    clearAD(arg0 + 0x538);
    clearAD(arg0 + 0x540);
    clearAD(arg0 + 0x548);
    var_r3 = arg0 + 0x550;
    var_r0 = 4;
    pair0=arg0+0x7CC;pair1=arg0+0x7D4;pair2=arg0+0x7DC;
    pair3=arg0+0x7F4;pair4=arg0+0x7FC;pair5=arg0+0x804;
    sp18 = arg0 + 0x890;
    sp1C = arg0 + 0x898;
    sp20 = arg0 + 0x8A0;
    sp24 = arg0 + 0x8A8;
    sp28 = arg0 + 0x8B0;
    sp2C = arg0 + 0x8B8;
    sp30 = arg0 + 0x8C0;
    sp34 = arg0 + 0x8C8;
    sp38 = arg0 + 0x8D0;
    sp3C = arg0 + 0x8D8;
    do {
        *var_r3 = 0;
        var_r3 += 1;
        var_r0 -= 1;
    } while (var_r0 != -1);
    var_r1 = arg0 + 0x564;
    var_r0_3 = 4;
    do {
        *var_r1 = 0;
        var_r1 += 1;
        var_r0_3 -= 1;
    } while (var_r0_3 != -1);
    var_r2 = 4;
    var_r0_4 = arg0 + 0x578;
    do {
        clearAD(var_r0_4 + 0);
        clearAD(var_r0_4 + 8);
        clearAD(var_r0_4 + 0x10);
        clearAD(var_r0_4 + 0x18);
        var_r0_4 += 0x20;
        var_r2 -= 1;
    } while (var_r2 != -1);
    var_r1_2 = arg0 + 0x618;
    var_r0_5 = 4;
    do {
        *var_r1_2 = 0;
        var_r1_2 += 1;
        var_r0_5 -= 1;
    } while (var_r0_5 != -1);
    var_r1_3 = arg0 + 0x62C;
    var_r0_6 = 4;
    do {
        *var_r1_3 = 0;
        var_r1_3 += 1;
        var_r0_6 -= 1;
    } while (var_r0_6 != -1);
    var_r2_2 = 4;
    var_r0_7 = arg0 + 0x640;
    do {
        clearAD(var_r0_7 + 0);
        clearAD(var_r0_7 + 8);
        clearAD(var_r0_7 + 0x10);
        clearAD(var_r0_7 + 0x18);
        var_r0_7 += 0x20;
        var_r2_2 -= 1;
    } while (var_r2_2 != -1);
    var_r1_4 = arg0 + 0x6E0;
    var_r0_8 = 4;
    do {
        *var_r1_4 = 0;
        var_r1_4 += 1;
        var_r0_8 -= 1;
    } while (var_r0_8 != -1);
    var_r1_5 = arg0 + 0x6F4;
    var_r0_9 = 4;
    do {
        *var_r1_5 = 0;
        var_r1_5 += 1;
        var_r0_9 -= 1;
    } while (var_r0_9 != -1);
    var_r1_6 = arg0 + 0x708;
    var_r0_10 = 4;
    do {
        *var_r1_6 = 0;
        var_r1_6 += 1;
        var_r0_10 -= 1;
    } while (var_r0_10 != -1);
    var_r2_3 = 4;
    var_r0_11 = arg0 + 0x71C;
    do {
        clearAD(var_r0_11 + 0);
        clearAD(var_r0_11 + 8);
        clearAD(var_r0_11 + 0x10);
        clearAD(var_r0_11 + 0x18);
        var_r0_11 += 0x20;
        var_r2_3 -= 1;
    } while (var_r2_3 != -1);
    {i32 zero;zero=0;M2C_FIELD(arg0,i32 *,0x7BC)=zero;}
    M2C_FIELD(arg0, i32 *, 0x7C0) = 0;
    clearAD(arg0 + 0x7C4);
    clearAD(pair0);
    clearAD(pair1);
    clearAD(pair2);
    M2C_FIELD(arg0, i32 *, 0x7E4) = 0;
    M2C_FIELD(arg0, i32 *, 0x7E8) = 0;
    clearAD(arg0 + 0x7EC);
    clearAD(pair3);
    clearAD(pair4);
    clearAD(pair5);
    SoundManager_Unresolved_08008B5C(arg0 + 0x80C, 0);
    SoundManager_Unresolved_08008B5C(arg0 + 0x810, 1);
    SoundManager_Unresolved_08008B5C(arg0 + 0x814, 2);
    SoundManager_Unresolved_08008B5C(arg0 + 0x818, 3);
    SoundManager_Unresolved_08008B5C(arg0 + 0x81C, 4);
    temp_r0 = arg0 + 0x820;
    M2C_FIELD(arg0, i32 *, 0x820) = 0;
    M2C_FIELD(temp_r0, i32 *, 4) = 0;
    M2C_FIELD(temp_r0, i32 *, 8) = (i32)D_080E4FB0;
    temp_r0_2 = arg0 + 0x82C;
    M2C_FIELD(arg0, i32 *, 0x82C) = 0;
    M2C_FIELD(temp_r0_2, i32 *, 4) = 0;
    M2C_FIELD(temp_r0_2, i32 *, 8) = (i32)D_080E4FA0;
    temp_r5_3 = arg0 + 0x888;
    TilePaletteManager_TilePool_Construct(temp_r5_3);
    M2C_FIELD(temp_r5_3, i32 *, 4) = 0;
    TilePaletteManager_TilePool_Construct(sp18);
    M2C_FIELD(sp18, i32 *, 4) = 0;
    TilePaletteManager_TilePool_Construct(sp1C);
    M2C_FIELD(sp1C, i32 *, 4) = 0;
    TilePaletteManager_TilePool_Construct(sp20);
    M2C_FIELD(sp20, i32 *, 4) = 0;
    TilePaletteManager_TilePool_Construct(sp24);
    M2C_FIELD(sp24, i32 *, 4) = 0;
    TilePaletteManager_TilePool_Construct(sp28);
    M2C_FIELD(sp28, i32 *, 4) = 0;
    TilePaletteManager_TilePool_Construct(sp2C);
    M2C_FIELD(sp2C, i32 *, 4) = 0;
    TilePaletteManager_TilePool_Construct(sp30);
    M2C_FIELD(sp30, i32 *, 4) = 0;
    TilePaletteManager_TilePool_Construct(sp34);
    M2C_FIELD(sp34, i32 *, 4) = 0;
    TilePaletteManager_TilePool_Construct(sp38);
    M2C_FIELD(sp38, i32 *, 4) = 0;
    TilePaletteManager_TilePool_Construct(sp3C);
    M2C_FIELD(sp3C, i32 *, 4) = 0;
    M2C_FIELD(arg0, i32 *, 0x910) = 0;
    M2C_FIELD(arg0, i32 *, 0x930) = (i32) M2C_FIELD(sp14, i32 *, 0);
    flag=M2C_FIELD(sp14, u8 *, 4);
    M2C_FIELD(arg0, u8 *, 0x938)=flag;
    return arg0;
}
