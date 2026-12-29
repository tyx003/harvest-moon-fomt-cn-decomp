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

typedef struct {i32 a;i16 b;} RecordBC;
static inline void initBC(RecordBC *p){p->a=0;p->b=0;}
void *func_080BC36C(void *arg0, void *arg1) {
    M2C_UNK spC;
    M2C_UNK sp10;
    i32 temp_r1;
    u8 flag;
    i32 var_r0;
    void *temp_r0;
    void *temp_r0_2;
    void *temp_r5;
    void *temp_r5_10;
    void *temp_r5_11;
    void *temp_r5_2;
    void *temp_r5_3;
    void *temp_r5_4;
    void *temp_r5_5;
    void *temp_r5_6;
    void *temp_r5_7;
    void *temp_r5_8;
    void *temp_r5_9;

    SceneContext_Construct();
    M2C_FIELD(arg0, i32 *, 4) = 0x080E7968;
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
    M2C_FIELD(arg0, i32 *, 0x424) = func_0805E410(func_080005D4(0x30), 0x083ED9FC);
    M2C_FIELD(arg0, i32 *, 0x428) = func_0805E410(func_080005D4(0x30), 0x084C6708);
    M2C_FIELD(arg0, i32 *, 0x42C) = func_0805E410(func_080005D4(0x30), 0x08311B84);
    M2C_FIELD(arg0, i32 *, 0x430) = func_0805E410(func_080005D4(0x30), 0x084A3678);
    M2C_FIELD(arg0, i32 *, 0x434) = func_0805E410(func_080005D4(0x30), 0x084B1FCC);
    M2C_FIELD(arg0, i32 *, 0x438) = func_0805E410(func_080005D4(0x30), 0x084C3840);
    temp_r5_2 = func_080005D4(0x10);
    temp_r1 = SceneContext_GetDisplayRegs(arg0);
    M2C_FIELD(temp_r5_2, i32 *, 0) = 0;
    M2C_FIELD(temp_r5_2, i32 *, 4) = 0;
    M2C_FIELD(temp_r5_2, i32 *, 8) = 0x080E4FC0;
    ScreenFade_StateConstruct(temp_r5_2 + 0xC, temp_r1);
    M2C_FIELD(arg0, void **, 0x43C) = temp_r5_2;
    M2C_FIELD(arg0, i32 *, 0x460) = 0;
    M2C_FIELD(arg0, i32 *, 0x464) = 0;
    initBC(arg0 + 0x468);
    initBC(arg0 + 0x470);
    initBC(arg0 + 0x478);
    initBC(arg0 + 0x480);
    M2C_FIELD(arg0, i32 *, 0x488) = 0;
    M2C_FIELD(arg0, i32 *, 0x48C) = 0;
    initBC(arg0 + 0x490);
    initBC(arg0 + 0x498);
    initBC(arg0 + 0x4A0);
    initBC(arg0 + 0x4A8);
    M2C_FIELD(arg0, i32 *, 0x4B0) = 0;
    M2C_FIELD(arg0, i32 *, 0x4B4) = 0;
    initBC(arg0 + 0x4B8);
    initBC(arg0 + 0x4C0);
    initBC(arg0 + 0x4C8);
    initBC(arg0 + 0x4D0);
    M2C_FIELD(arg0, i32 *, 0x4D8) = 0;
    M2C_FIELD(arg0, i32 *, 0x4DC) = 0;
    initBC(arg0 + 0x4E0);
    initBC(arg0 + 0x4E8);
    initBC(arg0 + 0x4F0);
    initBC(arg0 + 0x4F8);
    M2C_FIELD(arg0, i32 *, 0x500) = 0;
    M2C_FIELD(arg0, i32 *, 0x504) = 0;
    initBC(arg0 + 0x508);
    initBC(arg0 + 0x510);
    initBC(arg0 + 0x518);
    initBC(arg0 + 0x520);
    M2C_FIELD(arg0, i32 *, 0x528) = 0;
    M2C_FIELD(arg0, i32 *, 0x52C) = 0;
    initBC(arg0 + 0x530);
    initBC(arg0 + 0x538);
    initBC(arg0 + 0x540);
    initBC(arg0 + 0x548);
    M2C_FIELD(arg0, i32 *, 0x550) = 0;
    M2C_FIELD(arg0, i32 *, 0x554) = 0;
    initBC(arg0 + 0x558);
    initBC(arg0 + 0x560);
    initBC(arg0 + 0x568);
    initBC(arg0 + 0x570);
    SoundManager_Unresolved_08008B5C(arg0 + 0x578, 0);
    SoundManager_Unresolved_08008B5C(arg0 + 0x57C, 1);
    SoundManager_Unresolved_08008B5C(arg0 + 0x580, 2);
    SoundManager_Unresolved_08008B5C(arg0 + 0x584, 3);
    temp_r0 = arg0 + 0x588;
    M2C_FIELD(arg0, i32 *, 0x588) = 0;
    M2C_FIELD(temp_r0, i32 *, 4) = 0;
    M2C_FIELD(temp_r0, i32 *, 8) = 0x080E4FB0;
    temp_r0_2 = arg0 + 0x594;
    M2C_FIELD(arg0, i32 *, 0x594) = 0;
    M2C_FIELD(temp_r0_2, i32 *, 4) = 0;
    M2C_FIELD(temp_r0_2, i32 *, 8) = 0x080E4FA0;
    temp_r5_3 = arg0 + 0x5B0;
    TilePaletteManager_TilePool_Construct(temp_r5_3);
    M2C_FIELD(temp_r5_3, i32 *, 4) = 0;
    temp_r5_4 = arg0 + 0x5B8;
    TilePaletteManager_TilePool_Construct(temp_r5_4);
    M2C_FIELD(temp_r5_4, i32 *, 4) = 0;
    temp_r5_5 = arg0 + 0x5C0;
    TilePaletteManager_TilePool_Construct(temp_r5_5);
    M2C_FIELD(temp_r5_5, i32 *, 4) = 0;
    temp_r5_6 = arg0 + 0x5C8;
    TilePaletteManager_TilePool_Construct(temp_r5_6);
    M2C_FIELD(temp_r5_6, i32 *, 4) = 0;
    temp_r5_7 = arg0 + 0x5D0;
    TilePaletteManager_TilePool_Construct(temp_r5_7);
    M2C_FIELD(temp_r5_7, i32 *, 4) = 0;
    temp_r5_8 = arg0 + 0x5D8;
    TilePaletteManager_TilePool_Construct(temp_r5_8);
    M2C_FIELD(temp_r5_8, i32 *, 4) = 0;
    temp_r5_9 = arg0 + 0x5E0;
    TilePaletteManager_TilePool_Construct(temp_r5_9);
    M2C_FIELD(temp_r5_9, i32 *, 4) = 0;
    temp_r5_10 = arg0 + 0x5E8;
    TilePaletteManager_TilePool_Construct(temp_r5_10);
    M2C_FIELD(temp_r5_10, i32 *, 4) = 0;
    temp_r5_11 = arg0 + 0x5F0;
    TilePaletteManager_TilePool_Construct(temp_r5_11);
    M2C_FIELD(temp_r5_11, i32 *, 4) = 0;
    M2C_FIELD(arg0, i32 *, 0x604) = 0;
    M2C_FIELD(arg0, i32 *, 0x614) = (i32) M2C_FIELD(arg1, i32 *, 0);
    flag = M2C_FIELD(arg1, u8 *, 4);
    M2C_FIELD(arg0, u8 *, 0x61C) = flag;
    return arg0;
}
