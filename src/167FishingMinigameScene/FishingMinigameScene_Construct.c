/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_Construct func_08007130
#define TilePaletteManager_PalettePool_AllocHandle func_08007374
#define TilePaletteManager_PalettePool_ReleaseHandle func_080073E8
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
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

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
M2C_UNK TilePaletteManager_PalettePool_ReleaseHandle(void *, i32);                  /* extern */
M2C_UNK TilePaletteManager_PaletteHandleSet_Init(M2C_UNK *);                    /* extern */
M2C_UNK TilePaletteManager_PaletteHandleSet_Destroy(M2C_UNK *, i32);               /* extern */
M2C_UNK TilePaletteManager_TilePool_Construct(void *);                       /* extern */
i32 TilePaletteManager_TilePool_AllocHandle(void *, i32);                      /* extern */
M2C_UNK TilePaletteManager_TileHandleSet_Init(M2C_UNK *);                    /* extern */
M2C_UNK TilePaletteManager_TileHandleSet_Destroy(M2C_UNK *, i32);               /* extern */
M2C_UNK SceneContext_ConstructWithInputConfig(void *,void *);                       /* extern */
M2C_UNK SoundManager_Unresolved_08008B5C(void *, i32);                  /* extern */
i32 func_08050A4C(i32, i32, i32, i32,i32,void*,void*);               /* extern */
M2C_UNK func_0805E410(void *, i32);                  /* extern */
M2C_UNK func_0805E568(void *, void *, i32, i32);     /* extern */
i16 func_0809AC60(void *);                           /* extern */

typedef struct {i16 a,b,c,d,e;i32 f;u8 g,h;i32 i;u8 j;} Reset52;
static inline void reset52(void *p){Reset52 *q=p;q->a=0;q->b=0;q->c=0;q->d=0;q->e=0;q->f=0;q->g=0;q->h=0;q->i=0;q->j=0;}
static inline void init52(void*p,void*r,i32 n){func_0805E568(p,r,n,256);}
typedef struct {i16 x,y;} Point52;
static inline void point52(Point52*p,i32 x,i32 y){p->x=x;p->y=y;}
typedef struct {u8 pad[0x2264]; i16 f;} D2264;
void *func_08052088(void *arg0, void *arg1, u8 arg2) {
    i32 sp0;
    M2C_UNK *sp4;
    M2C_UNK *sp8;
    struct {M2C_UNK c,d;i16 xy[2];} frame;
    i32 sp18;
    void *temp_r2;
    void *temp_r0;
    void *sp1C;
    void *sp20;
    i32 *var_r5_3;
    i32 temp_r8;
    i32 var_r5_2;
    i32 var_r6;
    u32 var_r6_2;
        void *temp_r0_10;
    void *temp_r0_11;
    void *temp_r0_12;
    void *temp_r0_2;
    void *temp_r0_3;
    void *temp_r0_4;
    void *temp_r0_5;
    void *temp_r0_6;
    void *temp_r0_7;
    void *temp_r0_8;
    void *temp_r0_9;
    void *temp_r1;
    void *temp_r1_2;
    void *temp_r1_3;
        void *temp_r2_2;
    void *temp_r2_3;
    void *temp_r4;
    void *temp_r4_10;
    void *temp_r4_11;
    void *temp_r4_12;
    void *temp_r4_13;
    void *temp_r4_14;
    void *temp_r4_15;
    void *temp_r4_16;
    void *temp_r4_17;
    void *temp_r4_18;
    void *temp_r4_19;
    void *temp_r4_20;
    void *temp_r4_21;
    void *temp_r4_2;
    void *temp_r4_3;
    void *temp_r4_4;
    void *temp_r4_5;
    void *temp_r4_6;
    void *temp_r4_7;
    void *temp_r4_8;
    void *temp_r4_9;
    void *temp_r6;
    void *var_r4;
    void *var_r5;

    sp18 = (i32) arg2;
    point52((Point52*)frame.xy,30,1);
    SceneContext_ConstructWithInputConfig(arg0,&frame.xy);
    M2C_FIELD(arg0, i32 *, 4) = 0x080E6D74;
    M2C_FIELD(arg0, void **, 8) = arg1;
    M2C_FIELD(arg0, i32 *, 0xC) = 0;
    temp_r8 = func_080005D4(4);
    TilePaletteManager_TileHandleSet_Init(&frame.c);
    TilePaletteManager_PaletteHandleSet_Init(&frame.d);
    sp0 = M2C_FIELD(arg0, i32 *, 0xC);
    sp4 = &frame.c;
    sp8 = &frame.d;
    M2C_FIELD(arg0, i32 *, 0x10) = func_08050A4C(temp_r8, 0, 0x1F, 0,sp0,sp4,sp8);
    TilePaletteManager_PaletteHandleSet_Destroy(&frame.d, 2);
    TilePaletteManager_TileHandleSet_Destroy(&frame.c, 2);
    SoundManager_Unresolved_08008B5C(arg0 + 0x14, 1);
    SoundManager_Unresolved_08008B5C(arg0 + 0x18, 0);
    SoundManager_Unresolved_08008B5C(arg0 + 0x1C, 2);
    temp_r6 = arg0 + 0x20;
    func_0805E410(temp_r6, 0x08311B84);
    temp_r1 = arg0 + 0x50;
    func_0805E410(temp_r1, 0x084B3FAC);
    temp_r2 = arg0 + 0x80;
    sp1C = temp_r2;
    func_0805E410(temp_r2, 0x084C65BC);
    func_0805E410(arg0 + 0xB0, 0x084C4718);
    func_0805E410(arg0 + 0xE0, 0x084C3FAC);
    func_0805E410(arg0 + 0x110, 0x084C3840);
    temp_r2_2 = arg0 + 0x140;
    func_0805E410(temp_r2_2, 0x083ED9FC);
    func_0805E410(arg0 + 0x170, 0x084C0850);
    temp_r2_3 = arg0 + 0x1A0;
    func_0805E410(temp_r2_3, 0x084C4E84);
    temp_r0 = arg0 + 0x1D0;
    sp20 = temp_r0;
    func_0805E410(temp_r0, 0x084A3678);
    init52(arg0 + 0x200,temp_r6,0x8E);
    temp_r0_2 = arg0 + 0x214;
    reset52(temp_r0_2);
    M2C_FIELD(arg0, i8 *, 0x234) = 0;
    init52(arg0 + 0x238,temp_r6,0x33B);
    temp_r0_3 = arg0 + 0x24C;
    reset52(temp_r0_3);
    M2C_FIELD(arg0, i8 *, 0x26C) = 0;
    init52(arg0 + 0x270,temp_r1,0);
    temp_r0_4 = arg0 + 0x284;
    reset52(temp_r0_4);
    M2C_FIELD(arg0, i8 *, 0x2A4) = 0;
    init52(arg0 + 0x2A8,sp1C,0);
    temp_r0_5 = arg0 + 0x2BC;
    reset52(temp_r0_5);
    M2C_FIELD(arg0, i8 *, 0x2DC) = 0;
    init52(arg0 + 0x2E0,temp_r6,0x91A);
    temp_r0_6 = arg0 + 0x2F4;
    reset52(temp_r0_6);
    M2C_FIELD(arg0, i8 *, 0x314) = 0;
    init52(arg0 + 0x318,temp_r2_2,0xC9);
    temp_r0_7 = arg0 + 0x32C;
    reset52(temp_r0_7);
    M2C_FIELD(arg0, i8 *, 0x34C) = 0;
    init52(arg0 + 0x350,temp_r2_3,1);
    temp_r0_8 = arg0 + 0x364;
    reset52(temp_r0_8);
    M2C_FIELD(arg0, i8 *, 0x384) = 0;
    init52(arg0 + 0x388,temp_r2_3,2);
    temp_r0_9 = arg0 + 0x39C;
    reset52(temp_r0_9);
    M2C_FIELD(arg0, i8 *, 0x3BC) = 0;
    init52(arg0 + 0x3C0,temp_r6,0x641);
    temp_r0_10 = arg0 + 0x3D4;
    reset52(temp_r0_10);
    M2C_FIELD(arg0, i8 *, 0x3F4) = 0;
    init52(arg0 + 0x3F8,sp20,2);
    temp_r0_11 = arg0 + 0x40C;
    reset52(temp_r0_11);
    M2C_FIELD(arg0, i8 *, 0x42C) = 0;
    init52(arg0 + 0x430,temp_r2_2,0xA7);
    temp_r0_12 = arg0 + 0x444;
    reset52(temp_r0_12);
    M2C_FIELD(arg0, i8 *, 0x464) = 0;
    temp_r4 = arg0 + 0x468;
    TilePaletteManager_TilePool_Construct(temp_r4);
    M2C_FIELD(temp_r4, i32 *, 4) = TilePaletteManager_TilePool_AllocHandle(temp_r4, 4);
    temp_r4_2 = arg0 + 0x470;
    TilePaletteManager_PalettePool_Construct(temp_r4_2);
    M2C_FIELD(temp_r4_2, i32 *, 4) = TilePaletteManager_PalettePool_AllocHandle(temp_r4_2);
    temp_r4_3 = arg0 + 0x478;
    TilePaletteManager_TilePool_Construct(temp_r4_3);
    M2C_FIELD(temp_r4_3, i32 *, 4) = TilePaletteManager_TilePool_AllocHandle(temp_r4_3, 7);
    temp_r4_4 = arg0 + 0x480;
    TilePaletteManager_PalettePool_Construct(temp_r4_4);
    M2C_FIELD(temp_r4_4, i32 *, 4) = TilePaletteManager_PalettePool_AllocHandle(temp_r4_4);
    temp_r4_5 = arg0 + 0x488;
    TilePaletteManager_TilePool_Construct(temp_r4_5);
    M2C_FIELD(temp_r4_5, i32 *, 4) = TilePaletteManager_TilePool_AllocHandle(temp_r4_5, 3);
    temp_r4_6 = arg0 + 0x490;
    TilePaletteManager_PalettePool_Construct(temp_r4_6);
    M2C_FIELD(temp_r4_6, i32 *, 4) = TilePaletteManager_PalettePool_AllocHandle(temp_r4_6);
    temp_r4_7 = arg0 + 0x498;
    TilePaletteManager_TilePool_Construct(temp_r4_7);
    M2C_FIELD(temp_r4_7, i32 *, 4) = TilePaletteManager_TilePool_AllocHandle(temp_r4_7, 6);
    temp_r4_8 = arg0 + 0x4A0;
    TilePaletteManager_PalettePool_Construct(temp_r4_8);
    M2C_FIELD(temp_r4_8, i32 *, 4) = TilePaletteManager_PalettePool_AllocHandle(temp_r4_8);
    temp_r4_9 = arg0 + 0x4A8;
    TilePaletteManager_TilePool_Construct(temp_r4_9);
    M2C_FIELD(temp_r4_9, i32 *, 4) = TilePaletteManager_TilePool_AllocHandle(temp_r4_9, 2);
    temp_r4_10 = arg0 + 0x4B0;
    TilePaletteManager_PalettePool_Construct(temp_r4_10);
    M2C_FIELD(temp_r4_10, i32 *, 4) = TilePaletteManager_PalettePool_AllocHandle(temp_r4_10);
    temp_r4_11 = arg0 + 0x4B8;
    TilePaletteManager_TilePool_Construct(temp_r4_11);
    M2C_FIELD(temp_r4_11, i32 *, 4) = TilePaletteManager_TilePool_AllocHandle(temp_r4_11, 2);
    temp_r4_12 = arg0 + 0x4C0;
    TilePaletteManager_PalettePool_Construct(temp_r4_12);
    M2C_FIELD(temp_r4_12, i32 *, 4) = TilePaletteManager_PalettePool_AllocHandle(temp_r4_12);
    temp_r4_13 = arg0 + 0x4C8;
    TilePaletteManager_TilePool_Construct(temp_r4_13);
    M2C_FIELD(temp_r4_13, i32 *, 4) = TilePaletteManager_TilePool_AllocHandle(temp_r4_13, 3);
    temp_r4_14 = arg0 + 0x4D0;
    TilePaletteManager_TilePool_Construct(temp_r4_14);
    M2C_FIELD(temp_r4_14, i32 *, 4) = TilePaletteManager_TilePool_AllocHandle(temp_r4_14, 3);
    temp_r4_15 = arg0 + 0x4D8;
    TilePaletteManager_PalettePool_Construct(temp_r4_15);
    M2C_FIELD(temp_r4_15, i32 *, 4) = TilePaletteManager_PalettePool_AllocHandle(temp_r4_15);
    temp_r4_16 = arg0 + 0x4E0;
    TilePaletteManager_TilePool_Construct(temp_r4_16);
    M2C_FIELD(temp_r4_16, i32 *, 4) = TilePaletteManager_TilePool_AllocHandle(temp_r4_16, 3);
    temp_r4_17 = arg0 + 0x4E8;
    TilePaletteManager_PalettePool_Construct(temp_r4_17);
    M2C_FIELD(temp_r4_17, i32 *, 4) = 0;
    temp_r4_18 = arg0 + 0x4F0;
    TilePaletteManager_TilePool_Construct(temp_r4_18);
    M2C_FIELD(temp_r4_18, i32 *, 4) = TilePaletteManager_TilePool_AllocHandle(temp_r4_18, 3);
    temp_r4_19 = arg0 + 0x4F8;
    TilePaletteManager_PalettePool_Construct(temp_r4_19);
    M2C_FIELD(temp_r4_19, i32 *, 4) = 0;
    var_r5 = arg0 + 0x500;
    for (var_r6 = 3; var_r6 != -1; var_r6--) {
        TilePaletteManager_TilePool_Construct(var_r5);
        M2C_FIELD(var_r5, i32 *, 4) = TilePaletteManager_TilePool_AllocHandle(var_r5, 4);
        temp_r4_20 = var_r5 + 8;
        TilePaletteManager_PalettePool_Construct(temp_r4_20);
        M2C_FIELD(temp_r4_20, i32 *, 4) = 0;
        var_r5 += 0x10;
    }
    temp_r8 = (i32)(arg0 + 0x540);
    TilePaletteManager_TilePool_Construct(((void *)temp_r8));
    M2C_FIELD(((void *)temp_r8), i32 *, 4) = TilePaletteManager_TilePool_AllocHandle(((void *)temp_r8), 4);
    var_r4 = arg0 + 0x548;
    var_r5_2 = 1;
    do {
        TilePaletteManager_PalettePool_Construct(var_r4);
        M2C_FIELD(var_r4, i32 *, 4) = 0;
        var_r4 += 8;
        var_r5_2 -= 1;
    } while (var_r5_2 != var_r6);
    var_r6_2 = 0;
    var_r5_3 = ((void *)temp_r8) + 0xC;
    loop2:
    {
        temp_r4_21 = (var_r6_2 * 8) + ((void *)temp_r8) + 8;
        TilePaletteManager_PalettePool_ReleaseHandle(temp_r4_21, *var_r5_3);
        *var_r5_3 = TilePaletteManager_PalettePool_AllocHandle(temp_r4_21);
        var_r5_3 += 2;
        var_r6_2 += 1;
    } if (var_r6_2 <= 1U) goto loop2;
    temp_r8 = 2;
    {i32 z;u8 *d=arg0+0x2324;z=0;*d=(u8) sp18;
    temp_r1_3 = arg0 + 0x23A0;
    M2C_FIELD(temp_r1_3, i32 *, 0) = 0x080E6D80;
    {i32 bz=0;
    M2C_FIELD(temp_r1_3, i16 *, 4) = z;
    ((D2264*)arg0)->f = (i16) ((u32) (M2C_FIELD(M2C_FIELD(arg0, void **, 8), i32 *, 0x1C9C) << 0xB) >> 0x18);
    M2C_FIELD(arg0, i16 *, 0x2266) = func_0809AC60(M2C_FIELD(arg0, void **, 8) + 0x1C70);
    M2C_FIELD(arg0, i32 *, 0x225C) = z;
    M2C_FIELD(arg0, i32 *, 0x2260) = z;
    M2C_FIELD(arg0, i8 *, 0x1D58) = bz;
    M2C_FIELD(arg0, i8 *, 0x1D59) = bz;
    M2C_FIELD(arg0, i16 *, 0x22C8) = z;
    M2C_FIELD(arg0, i16 *, 0x22CA) = z;
    {i16 v=(i16) ((u32) ((u16) M2C_FIELD(M2C_FIELD(arg0, void **, 8), i32 *, 0x1C9C) << 0x16) >> 0x16);M2C_FIELD(arg0, i16 *, 0x22C6) = v;}
    M2C_FIELD(arg0, i8 *, 0x22CC) = 7;
    M2C_FIELD(arg0, i8 *, 0x22CD) = bz;
    M2C_FIELD(arg0, i8 *, 0x22CE) = bz;
    M2C_FIELD(arg0, i8 *, 0x2325) = bz;
    {i8 v=(i8) ((u32) (M2C_FIELD(M2C_FIELD(arg0, void **, 8), u8 *, 0x1C9D) << 0x1B) >> 0x1D);M2C_FIELD(arg0, i8 *, 0x2326) = v;}
    M2C_FIELD(arg0, i8 *, 0x2321) = bz;
    M2C_FIELD(arg0, i16 *, 0x232C) = temp_r8;
    }}
    return arg0;
}
