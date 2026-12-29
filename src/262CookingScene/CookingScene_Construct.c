/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_Construct func_08007130
#define TilePaletteManager_PalettePool_AllocHandle func_08007374
#define TilePaletteManager_TilePool_Construct func_0800787C
#define TilePaletteManager_TilePool_AllocHandle func_08007B5C
#define SoundManager_Unresolved_08008B5C func_08008B5C
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct Tail94 {void *v; u16 a; u8 b,c;} Tail94;
static inline u8 Tail94Init(Tail94 *p,void *v) {u32 z; p->v=v;z=0;p->a=0;p->b=z;p->c=z;return z;}
typedef struct Bits94 {u16 a; u16 v[8]; u16 bits:12; u16 flag:1; u16 rest:3;} Bits94;
static inline void Bits94Init(Bits94 *p) {u16 zero; i32 i;p->a=0;p->bits=0;p->flag=0;zero=0;for(i=7;i>=0;i--)p->v[i]=zero;}
static inline void Bits94Init2(Bits94 *p) {u16 zero; i32 i;p->a=0;p->bits=0;p->flag=0;zero=0;for(i=7;i>=0;i--)p->v[i]=zero;}
typedef struct Reset94 { i16 a,b,c,d,e; i32 f; u8 g,h; i32 i; u8 j; } Reset94;
static inline void Reset94Init(Reset94 *p) {p->a=0;p->b=0;p->c=0;p->d=0;p->e=0;p->f=0;p->g=0;p->h=0;p->i=0;p->j=0;}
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

void TilePaletteManager_PalettePool_Construct(void *);                       /* extern */
i32 TilePaletteManager_PalettePool_AllocHandle(void *);                           /* extern */
void *TilePaletteManager_TilePool_Construct(void *);                       /* extern */
i32 TilePaletteManager_TilePool_AllocHandle(void *, i32);                      /* extern */
void SoundManager_Unresolved_08008B5C(void *, i32);                  /* extern */
i32 func_0800BFB4(void *);                           /* extern */
i32 func_0800BFBC(void *);                           /* extern */
i32 func_0800BFC4(void *);                           /* extern */
i32 func_0800BFCC(void *);                           /* extern */
i32 func_0800BFD4(void *);                           /* extern */
i32 func_0800BFDC(void *);                           /* extern */
i32 func_0800BFE4(void *);                           /* extern */
i32 func_0800BFEC(void *);                           /* extern */
void func_0800EFCC(i32 *);                        /* extern */
i32 func_0800F5D8(void *);                           /* extern */
void *func_0805E410(void *, void *);                  /* extern */
void func_0805E568(void *, void *, i32, i32);     /* extern */
void func_080CCD88(void *);                             /* extern */

static inline void Init94(void *p,void *res,i32 n) {func_0805E568(p,res,n,256);}
void *func_08094594(void *arg0, void *arg1, u8 arg2) {
    i16 zeroTail[1]; void **pp;
    i32 sp0;
    i32 sp4;
    i16 *var_r0;
    i16 *var_r0_2;
    i32 *var_r4;
    i32 *var_r5_2;
    i32 var_r0_3;
    i32 var_r1;
    i32 var_r1_2;
    i32 var_r1_3;
    i32 var_r4_2;
    i32 var_r5;
    i8 *var_r0_4;
    void *temp_r0;
    void *temp_r0_2;
    void *temp_r0_3;
    void *temp_r0_4;
    void *temp_r0_5;
    void *temp_r0_6;
    void *temp_r0_7;
    void *temp_r0_8;
    void *temp_r1;
    void *temp_r1_2;
    void *temp_r1_3;
    void *temp_r1_4;
    void *temp_r2;
    void *temp_r5;
    void *temp_r5_10;
    void *temp_r5_2;
    void *temp_r5_3;
    void *temp_r5_4;
    void *temp_r5_5;
    void *temp_r5_6;
    void *temp_r5_7;
    void *temp_r5_8;
    void *temp_r5_9;
    void *temp_r6;

    sp4 = (i32) arg2;
    func_080CCD88(arg0);
    M2C_FIELD(arg0, i32 *, 4) = 0x080E7660;
    M2C_FIELD(arg0, void **, 0x8C) = arg1;
    SoundManager_Unresolved_08008B5C(arg0 + 0x8C + 4, 0);
    SoundManager_Unresolved_08008B5C(arg0 + 0x94, 2);
    temp_r6 = arg0 + 0x98;
    func_0805E410(temp_r6, (void *)0x082AD1F0);
    temp_r0 = arg0 + 0xC8;
    func_0805E410(temp_r0, (void *)0x084AE370);
    temp_r1 = arg0 + 0xF8;
    func_0805E410(temp_r1, (void *)0x084DABB8);
    temp_r2 = arg0 + 0x128;
    func_0805E410(temp_r2, (void *)0x084DA620);
    Init94(arg0 + 0x158, temp_r6, 3);
    temp_r0_2 = arg0 + 0x16C;
    Reset94Init(temp_r0_2);
    M2C_FIELD(arg0, i8 *, 0x18C) = 0;
    Init94(arg0 + 0x190, temp_r6, 2);
    temp_r0_3 = arg0 + 0x1A4;
    Reset94Init(temp_r0_3);
    M2C_FIELD(arg0, i8 *, 0x1C4) = 0;
    Init94(arg0 + 0x1C8, temp_r6, 0);
    temp_r0_4 = arg0 + 0x1DC;
    Reset94Init(temp_r0_4);
    M2C_FIELD(arg0, i8 *, 0x1FC) = 0;
    Init94(arg0 + 0x200, temp_r6, 1);
    temp_r0_5 = arg0 + 0x214;
    Reset94Init(temp_r0_5);
    M2C_FIELD(arg0, i8 *, 0x234) = 0;
    Init94(arg0 + 0x238, temp_r0, 0);
    temp_r0_6 = arg0 + 0x24C;
    Reset94Init(temp_r0_6);
    M2C_FIELD(arg0, i8 *, 0x26C) = 0;
    Init94(arg0 + 0x270, temp_r1, 1);
    temp_r0_7 = arg0 + 0x284;
    Reset94Init(temp_r0_7);
    M2C_FIELD(arg0, i8 *, 0x2A4) = 0;
    Init94(arg0 + 0x2A8, temp_r2, 0);
    temp_r0_8 = arg0 + 0x2BC;
    Reset94Init(temp_r0_8);
    M2C_FIELD(arg0, i8 *, 0x2DC) = 0;
    temp_r5 = arg0 + 0x2E0;
    TilePaletteManager_TilePool_Construct(temp_r5);
    M2C_FIELD(temp_r5, i32 *, 4) = TilePaletteManager_TilePool_AllocHandle(temp_r5, 2);
    temp_r5_2 = arg0 + 0x2E8;
    TilePaletteManager_PalettePool_Construct(temp_r5_2);
    M2C_FIELD(temp_r5_2, i32 *, 4) = 0;
    temp_r5_3 = arg0 + 0x2F0;
    TilePaletteManager_TilePool_Construct(temp_r5_3);
    M2C_FIELD(temp_r5_3, i32 *, 4) = TilePaletteManager_TilePool_AllocHandle(temp_r5_3, 2);
    temp_r5_4 = arg0 + 0x2F8;
    TilePaletteManager_PalettePool_Construct(temp_r5_4);
    M2C_FIELD(temp_r5_4, i32 *, 4) = TilePaletteManager_PalettePool_AllocHandle(temp_r5_4);
    temp_r5_5 = arg0 + 0x300;
    TilePaletteManager_TilePool_Construct(temp_r5_5);
    M2C_FIELD(temp_r5_5, i32 *, 4) = TilePaletteManager_TilePool_AllocHandle(temp_r5_5, 6);
    temp_r5_6 = arg0 + 0x308;
    TilePaletteManager_PalettePool_Construct(temp_r5_6);
    M2C_FIELD(temp_r5_6, i32 *, 4) = 0;
    temp_r5_7 = arg0 + 0x310;
    TilePaletteManager_TilePool_Construct(temp_r5_7);
    M2C_FIELD(temp_r5_7, i32 *, 4) = TilePaletteManager_TilePool_AllocHandle(temp_r5_7, 4);
    temp_r5_8 = arg0 + 0x318;
    TilePaletteManager_TilePool_Construct(temp_r5_8);
    M2C_FIELD(temp_r5_8, i32 *, 4) = TilePaletteManager_TilePool_AllocHandle(temp_r5_8, 4);
    temp_r5_9 = arg0 + 0x320;
    TilePaletteManager_PalettePool_Construct(temp_r5_9);
    M2C_FIELD(temp_r5_9, i32 *, 4) = 0;
    temp_r5_10 = arg0 + 0x328;
    TilePaletteManager_TilePool_Construct(temp_r5_10);
    M2C_FIELD(temp_r5_10, i32 *, 4) = TilePaletteManager_TilePool_AllocHandle(temp_r5_10, 7);
    Bits94Init2(arg0 + 0x334);
    {Bits94 *bp=arg0+0x348; u16 zero; i32 i; bp->a=0;bp->bits=0;bp->flag=0;  for(i=0;i<8;i++)bp->v[i]=0;}
    var_r0_3 = 7;
    do {
        var_r0_3 -= 1;
    } while (var_r0_3 != -1);
    var_r4 = arg0 + 0x2BB0;
    var_r5 = 7;
    do {
        func_0800EFCC(var_r4);
        var_r4++;
        var_r5 -= 1;
    } while (var_r5 != -1);
    {Tail94 *t=arg0 + 0x33D8; t->v=(void *)0x080E766C; zeroTail[0]=0; t->a=0; t->b=zeroTail[0]; t->c=zeroTail[0];}
    M2C_FIELD(arg0, u8 *, 0x35E) = (u8) sp4;
    {void **q=(void**)(arg0+0x8C);
    {u8 v; v=M2C_FIELD(*q, u8 *, 0x2C1A); M2C_FIELD(arg0,u8*,0x368)=v;}
    M2C_FIELD(arg0, u16 *, 0x330) = 0U;
    if ((func_0800BFB4((*q) + 0x1F4) << 0x18) != 0) {
        M2C_FIELD(arg0, u16 *, 0x330) = (u16) (M2C_FIELD(arg0, u16 *, 0x330) | 1);
    }
    if ((func_0800BFBC((*q) + 0x1F4) << 0x18) != 0) {
        M2C_FIELD(arg0, u16 *, 0x330) = (u16) (M2C_FIELD(arg0, u16 *, 0x330) | 2);
    }
    if ((func_0800BFC4((*q) + 0x1F4) << 0x18) != 0) {
        M2C_FIELD(arg0, u16 *, 0x330) = (u16) (M2C_FIELD(arg0, u16 *, 0x330) | 4);
    }
    if ((func_0800BFCC((*q) + 0x1F4) << 0x18) != 0) {
        M2C_FIELD(arg0, u16 *, 0x330) = (u16) (M2C_FIELD(arg0, u16 *, 0x330) | 8);
    }
    if ((func_0800BFD4((*q) + 0x1F4) << 0x18) != 0) {
        M2C_FIELD(arg0, u16 *, 0x330) = (u16) (M2C_FIELD(arg0, u16 *, 0x330) | 0x10);
    }
    if ((func_0800BFDC((*q) + 0x1F4) << 0x18) != 0) {
        M2C_FIELD(arg0, u16 *, 0x330) = (u16) (M2C_FIELD(arg0, u16 *, 0x330) | 0x20);
    }
    if ((func_0800BFE4((*q) + 0x1F4) << 0x18) != 0) {
        M2C_FIELD(arg0, u16 *, 0x330) = (u16) (M2C_FIELD(arg0, u16 *, 0x330) | 0x40);
    }
    if ((func_0800BFEC((*q) + 0x1F4) << 0x18) != 0) {
        M2C_FIELD(arg0, u16 *, 0x330) = (u16) (M2C_FIELD(arg0, u16 *, 0x330) | 0xF80);
    }
    /*QEND*/}
    M2C_FIELD(arg0, i32 *, 0x2BA0) = func_0800F5D8(M2C_FIELD(arg0, void **, 0x8C) + 0x1C38);
    var_r5_2 = arg0 + 0x2BB0;
    var_r4_2 = 7;
    do {
        func_0800EFCC(&sp0);
        *var_r5_2 = sp0;
        var_r5_2++;
        var_r4_2 -= 1;
    } while (var_r4_2 >= 0);
    {u8 zz = zeroTail[0]; var_r1_3 = 8;
    var_r0_4 = arg0 + 0x2BAF;
    do {
        *var_r0_4 = zz;
        var_r0_4 -= 1;
        var_r1_3 -= 1;
    } while (var_r1_3 >= 0);}
    M2C_FIELD(arg0, i16 *, 0x33D0) = 0;
    return arg0;
}
