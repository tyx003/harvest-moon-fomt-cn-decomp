/* HMcn semantic names: generated ABI aliases */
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

extern u8 D_080E4FA0[],D_080E4FB0[],D_080E4FC0[],D_080E7984[];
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
M2C_UNK TilePaletteManager_TileHandleSet_Init(M2C_UNK *);                    /* extern */
M2C_UNK TilePaletteManager_TileHandleSet_Destroy(M2C_UNK *, i32);               /* extern */
M2C_UNK SceneContext_Construct();                             /* extern */
i32 SceneContext_GetDisplayRegs(void *);                           /* extern */
M2C_UNK SoundManager_Unresolved_08008B5C(void *, i32);                  /* extern */
M2C_UNK ScreenFade_StateConstruct(void *, i32);                  /* extern */
i32 func_08050A4C(void *, i32, i32, i32, i32, M2C_UNK *, M2C_UNK *); /* extern */
i32 func_0805E410(void *, i32);                      /* extern */
M2C_UNK func_080E4A38(void *);                       /* extern */

typedef struct {i32 a;i16 b;} RecordC0;
static inline void clearC0(void *p){((RecordC0 *)p)->a=0;((RecordC0 *)p)->b=0;}
void *func_080C07F8(void *arg0, void *arg1) {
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
    void *pair0,*pair1,*pair2,*pair3,*pair4,*pair5,*pair6;
    void *sp3C;
    void *sp40;
    void *sp44;
    void *sp48;
    void *sp4C;
    i32 *var_r1_2;
    i32 *var_r3;
    u8 flag;
    i32 temp_r1;
    i32 var_r0;
    i32 var_r0_2;

    void *temp_r0;
    void *temp_r0_2;
    void *temp_r5;
    void *temp_r5_2;

    sp14 = arg1;
    SceneContext_Construct();
    M2C_FIELD(arg0, i32 *, 4) = (i32)D_080E7984;
    var_r0 = 3;
    do {
        var_r0 -= 1;
    } while (var_r0 != -1);
    temp_r5 = func_080005D4(4);
    TilePaletteManager_TileHandleSet_Init(&spC);
    TilePaletteManager_PaletteHandleSet_Init(&sp10);
    M2C_FIELD(arg0, i32 *, 0x51C) = func_08050A4C(temp_r5, 0, 0x18, 0, 0, &spC, &sp10);
    TilePaletteManager_PaletteHandleSet_Destroy(&sp10, 2);
    TilePaletteManager_TileHandleSet_Destroy(&spC, 2);
    M2C_FIELD(arg0, i32 *, 0x520) = func_0805E410(func_080005D4(0x30), 0x084C4718);
    M2C_FIELD(arg0, i32 *, 0x524) = func_0805E410(func_080005D4(0x30), 0x084C3FAC);
    M2C_FIELD(arg0, i32 *, 0x528) = func_0805E410(func_080005D4(0x30), 0x084C6708);
    M2C_FIELD(arg0, i32 *, 0x52C) = func_0805E410(func_080005D4(0x30), 0x08311B84);
    M2C_FIELD(arg0, i32 *, 0x530) = func_0805E410(func_080005D4(0x30), 0x084C3764);
    M2C_FIELD(arg0, i32 *, 0x534) = func_0805E410(func_080005D4(0x30), 0x084C6A70);
    M2C_FIELD(arg0, i32 *, 0x538) = func_0805E410(func_080005D4(0x30), 0x084A3678);
    M2C_FIELD(arg0, i32 *, 0x53C) = func_0805E410(func_080005D4(0x30), 0x084B1FCC);
    M2C_FIELD(arg0, i32 *, 0x540) = func_0805E410(func_080005D4(0x30), 0x084C3840);
    temp_r5_2 = func_080005D4(0x10);
    temp_r1 = SceneContext_GetDisplayRegs(arg0);
    M2C_FIELD(temp_r5_2, i32 *, 0) = 0;
    M2C_FIELD(temp_r5_2, i32 *, 4) = 0;
    M2C_FIELD(temp_r5_2, i32 *, 8) = (i32)D_080E4FC0;
    ScreenFade_StateConstruct(temp_r5_2 + 0xC, temp_r1);
    M2C_FIELD(arg0, void **, 0x544) = temp_r5_2;
    M2C_FIELD(arg0, i32 *, 0x550) = 0;
    M2C_FIELD(arg0, i32 *, 0x554) = 0;
    clearC0(arg0 + 0x558);
    clearC0(arg0 + 0x560);
    clearC0(arg0 + 0x568);
    clearC0(arg0 + 0x570);
    M2C_FIELD(arg0, i32 *, 0x578) = 0;
    M2C_FIELD(arg0, i32 *, 0x57C) = 0;
    clearC0(arg0 + 0x580);
    clearC0(arg0 + 0x588);
    clearC0(arg0 + 0x590);
    clearC0(arg0 + 0x598);
    M2C_FIELD(arg0, i32 *, 0x5A0) = 0;
    M2C_FIELD(arg0, i32 *, 0x5A4) = 0;
    clearC0(arg0 + 0x5A8);
    clearC0(arg0 + 0x5B0);
    clearC0(arg0 + 0x5B8);
    clearC0(arg0 + 0x5C0);
    M2C_FIELD(arg0, i32 *, 0x5C8) = 0;
    M2C_FIELD(arg0, i32 *, 0x5CC) = 0;
    clearC0(arg0 + 0x5D0);
    clearC0(arg0 + 0x5D8);
    clearC0(arg0 + 0x5E0);
    clearC0(arg0 + 0x5E8);
    M2C_FIELD(arg0, i32 *, 0x5F0) = 0;
    M2C_FIELD(arg0, i32 *, 0x5F4) = 0;
    clearC0(arg0 + 0x5F8);
    clearC0(arg0+0x600);
    clearC0(arg0 + 0x608);
    clearC0(arg0 + 0x610);
    M2C_FIELD(arg0, i32 *, 0x618) = 0;
    var_r3 = arg0 + 0x61C;
    temp_r1 = 0x18;
    pair0=arg0+0x688;pair1=arg0+0x690;pair2=arg0+0x698;pair3=arg0+0x710;pair4=arg0+0x718;pair5=arg0+0x720;pair6=arg0+0x738;
    sp3C = arg0 + 0x740;
    sp40 = arg0 + 0x748;
    sp44 = arg0 + 0x760;
    sp48 = arg0 + 0x768;
    sp4C = arg0 + 0x770;
    sp18 = arg0 + 0x7A8;
    sp1C = arg0 + 0x7B0;
    sp20 = arg0 + 0x7B8;
    sp24 = arg0 + 0x7D0;
    sp28 = arg0 + 0x7D8;
    sp2C = arg0 + 0x7E0;
    sp30 = arg0 + 0x7F8;
    sp34 = arg0 + 0x800;
    sp38 = arg0 + 0x808;
    do {
        *var_r3 = 0;
        var_r3++;
        temp_r1 -= 1;
    } while (temp_r1 != -1);
    clearC0(arg0 + 0x680);
    clearC0(pair0);
    clearC0(pair1);
    clearC0(pair2);
    M2C_FIELD(arg0, i32 *, 0x6A0) = 0;
    var_r1_2 = arg0 + 0x6A4;
    var_r0_2 = 0x18;
    do {
        *var_r1_2 = 0;
        var_r1_2++;
        var_r0_2 -= 1;
    } while (var_r0_2 != -1);
    clearC0(arg0 + 0x708);
    clearC0(pair3);
    clearC0(pair4);
    clearC0(pair5);
    M2C_FIELD(arg0, i32 *, 0x728) = 0;
    M2C_FIELD(arg0, i32 *, 0x72C) = 0;
    clearC0(arg0 + 0x730);
    clearC0(pair6);
    clearC0(sp3C);
    clearC0(sp40);
    M2C_FIELD(arg0, i32 *, 0x750) = 0;
    M2C_FIELD(arg0, i32 *, 0x754) = 0;
    clearC0(arg0 + 0x758);
    clearC0(sp44);
    clearC0(sp48);
    clearC0(sp4C);
    M2C_FIELD(arg0, i32 *, 0x798) = 0;
    M2C_FIELD(arg0, i32 *, 0x79C) = 0;
    clearC0(arg0 + 0x7A0);
    clearC0(sp18);
    clearC0(sp1C);
    clearC0(sp20);
    M2C_FIELD(arg0, i32 *, 0x7C0) = 0;
    M2C_FIELD(arg0, i32 *, 0x7C4) = 0;
    clearC0(arg0 + 0x7C8);
    clearC0(sp24);
    clearC0(sp28);
    clearC0(sp2C);
    M2C_FIELD(arg0, i32 *, 0x7E8) = 0;
    M2C_FIELD(arg0, i32 *, 0x7EC) = 0;
    clearC0(arg0 + 0x7F0);
    clearC0(sp30);
    clearC0(sp34);
    clearC0(sp38);
    SoundManager_Unresolved_08008B5C(arg0 + 0x810, 0);
    SoundManager_Unresolved_08008B5C(arg0 + 0x814, 1);
    SoundManager_Unresolved_08008B5C(arg0 + 0x818, 2);
    SoundManager_Unresolved_08008B5C(arg0 + 0x81C, 3);
    SoundManager_Unresolved_08008B5C(arg0 + 0x820, 4);
    temp_r0 = arg0 + 0x824;
    M2C_FIELD(arg0, i32 *, 0x824) = 0;
    M2C_FIELD(temp_r0, i32 *, 4) = 0;
    M2C_FIELD(temp_r0, i32 *, 8) = (i32)D_080E4FB0;
    temp_r0_2 = arg0 + 0x830;
    M2C_FIELD(arg0, i32 *, 0x830) = 0;
    M2C_FIELD(temp_r0_2, i32 *, 4) = 0;
    M2C_FIELD(temp_r0_2, i32 *, 8) = (i32)D_080E4FA0;
    func_080E4A38(arg0 + 0x83C);
    M2C_FIELD(arg0, i32 *, 0x974) = 0;
    M2C_FIELD(arg0, i32 *, 0x980) = (i32) M2C_FIELD(sp14, i32 *, 0);
    flag=M2C_FIELD(sp14,u8*,4);
    M2C_FIELD(arg0,u8*,0x988)=flag;
    return arg0;
}
