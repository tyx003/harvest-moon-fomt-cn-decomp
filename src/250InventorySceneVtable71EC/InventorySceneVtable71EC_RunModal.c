/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_Release func_0800718C
#define TilePaletteManager_PalettePool_ReleaseHandle func_080073E8
#define TilePaletteManager_Unresolved_080079F0 func_080079F0
#define TilePaletteManager_TilePool_ReleaseHandle func_08007C30
#define SceneContext_SetDisplayFlagAndWait func_0800872C
#define SceneContext_UpdateFrame func_080087D0
#define SceneContext_InputUpdateKeys func_080088C0
#define SceneContext_InputGetNewKeys func_080088D4
#define SceneContext_InputGetRepeatKeys func_080088DC
#define SceneContext_GetTransferQueue func_08008918
#define SceneContext_GetDisplayRegs func_08008920
#define SceneContext_GetTaskQueue func_08008948
#define SoundManager_PlaySongById func_08008B74
#define ScreenFade_StateConstruct func_08009308
#define ScreenFade_StartTowardZero func_08009354
#define ScreenFade_StartTowardFull func_08009380
#include "prelude.h"
#undef EC
void func_08090EF0();
i32 func_0800F170();
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct { i8 v; } Tool;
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

u32 SceneContext_InputGetRepeatKeys(void *);                            /* extern */
i32 SceneContext_InputGetNewKeys(void *);                    /* extern */
M2C_UNK SceneContext_InputUpdateKeys(void *);                    /* extern */
i32 func_0800DC14(i32);                          /* extern */
M2C_UNK SoundManager_PlaySongById(void *, i32);             /* extern */
M2C_UNK func_0800FCBC(i32, i32);                /* extern */
i32 func_0800FDF8(i32, i32);                    /* extern */
u32 func_080D3330(M2C_UNK *);                        /* extern */
i32 func_0800DB10(Tool *);                                    /* extern */
Tool func_0800DBF0(i32);                           /* extern */
M2C_UNK func_0800DC6C(i32, i32);          /* extern */
M2C_UNK func_0804E98C(u32, M2C_UNK *, i32); /* extern */
M2C_UNK func_080D314C(void *, M2C_UNK *, u32);             /* extern */
void *func_080005D4(i32);                            /* extern */
M2C_UNK func_08000608(void *);                       /* extern */
M2C_UNK TilePaletteManager_PalettePool_Release(void *, i32);                  /* extern */
M2C_UNK TilePaletteManager_PalettePool_ReleaseHandle(void *, i32);                  /* extern */
M2C_UNK TilePaletteManager_Unresolved_080079F0(void *, i32);                  /* extern */
M2C_UNK TilePaletteManager_TilePool_ReleaseHandle(void *, i32);                  /* extern */
M2C_UNK SceneContext_SetDisplayFlagAndWait(void *);                       /* extern */
M2C_UNK SceneContext_UpdateFrame(void *);                       /* extern */
i32 SceneContext_GetTransferQueue(void *);                           /* extern */
void *SceneContext_GetDisplayRegs(void *);                         /* extern */
void *SceneContext_GetTaskQueue(void *);                         /* extern */
M2C_UNK ScreenFade_StateConstruct(void *, void *);               /* extern */
M2C_UNK ScreenFade_StartTowardZero(void *, i32, i32, i32);        /* extern */
void ScreenFade_StartTowardFull(void *, i32, i32, i32);           /* extern */
i32 func_0800DF34(Tool *);                                 /* extern */
Tool func_0800E530(i32, Tool);                           /* extern */
M2C_UNK func_0800EB0C(i32, i32);                     /* extern */
u32 func_0800EF48();                                 /* extern */
i32 func_0800F04C();                                 /* extern */
u32 func_0800F07C();                                 /* extern */
Tool func_0800F0C8();                                  /* extern */
u32 func_0800F1E4(i32);                              /* extern */
Tool func_0800F238(i32);                               /* extern */
i32 func_0800F5D8(i32);                              /* extern */
M2C_UNK func_08050B18(void *, void *);               /* extern */
i32 func_08050B7C(void *);                           /* extern */
M2C_UNK func_08050B98(void *, i32, i32, i32, i32, i32, i32, i32);        /* extern */
M2C_UNK func_08050BDC(void *, i32);                  /* extern */
M2C_UNK func_08050BE8(void *);                       /* extern */
M2C_UNK func_08090B0C(void *, i32);                  /* extern */
M2C_UNK func_08090BD4(void *, i32);                  /* extern */
M2C_UNK func_08090DC0(void *, i32);                  /* extern */
i32 func_08090F1C(void *, Tool);                       /* extern */
u32 func_08090F60(void *, i32, i32);                 /* extern */
u32 func_08090FE0(void *, i32, i32);                 /* extern */
typedef struct __attribute__((packed)){u8 value;u8 empty[0];} Flag92;
void *func_080CA7D4(void *, i32, void *, i32, i32, Flag92);       /* extern */
M2C_UNK func_080CA8A0(void *);                       /* extern */
void *func_080CB96C(void *, i32, void *, i32, i32, Flag92);       /* extern */
M2C_UNK func_080CBB20(void *);                       /* extern */
void *func_080CD1C0(void *, void *, i32);            /* extern */
M2C_UNK func_080CD254(void *);                       /* extern */
M2C_UNK func_080CD318(void *);                       /* extern */
M2C_UNK func_080CD410(void *);                       /* extern */
M2C_UNK func_080CD4E0(void *);                       /* extern */
M2C_UNK func_080CD58C(void *);                       /* extern */
i32 func_080CD994(void *, i32, i32);                 /* extern */
M2C_UNK func_080CDAA4(void *);                       /* extern */
M2C_UNK func_080CDAD4(void *);                       /* extern */
void *func_080CE410(void *, void *);                 /* extern */
M2C_UNK func_080CE494(void *, i32, i32);             /* extern */
M2C_UNK func_080CE4E0(void *);                       /* extern */
M2C_UNK func_080CE4F8(void *);                       /* extern */
i32 func_080CE860(void *);                           /* extern */


extern const u8 D_080FFCCC[];
extern const u8 D_080FFCDC[];
extern const u8 D_080FFCE4[];
extern const u8 D_080FFD04[];
extern const u8 D_080FFD08[];
static inline u8 Less(u32 a, u32 b) { u8 r = 0; if (a < b) r = 1; return r; }
static inline void StrAssign(u8 *dst, const u8 *src, u32 cap) {
    u32 n = func_080D3330((void *)src);
    if (n > cap) { n = cap; }
    func_080D314C(dst, (void *)src, n);
    dst[n] = 0;
}
static inline u8 *StrAppend(u8 *dst, const u8 *src) {
    u32 len = func_080D3330((void *)dst);
    u8 *end = dst + len;
    u32 room = 0x9F - len;
    if (room != 0) { StrAssign(end, src, room); }
    return dst;
}
#define HZ(p) ((const u8 *)((u32)(p) + (((u32)(u16)(u32)(p)) >> 16)))
static inline void StrAssignX(u8 *dst, const u8 *lensrc, const u8 *src, u32 cap) {
    u32 n = func_080D3330((void *)lensrc);
    if (n > cap) { n = cap; }
    func_080D314C(dst, (void *)src, n);
    dst[n] = 0;
}
static inline u8 *StrAppendX(u8 *dst, const u8 *lensrc, const u8 *src) {
    u32 len = func_080D3330((void *)dst);
    u8 *end = dst + len;
    u32 room = 0x9F - len;
    if (room != 0) { StrAssignX(end, lensrc, src, room); }
    return dst;
}
#define F92(p,o) (*(u32*)((u8*)(p)+(o)))
void func_080D30CC(void *,i32,void *);
static inline void Own92(u8 **slot,u8 *value){u8 *old=*slot;if(value!=old){if(old)func_080D30CC(old,3,(void*)F92(F92(old,0x210),8));}*slot=value;}
static inline void OwnA(u8 **s,u8 *n){u8 *old=*s;if(n!=old&&old){u8 *m;F92(old,0x24)=0x080E4E68;m=old+0x1C;TilePaletteManager_PalettePool_ReleaseHandle(m,F92(m,4));TilePaletteManager_PalettePool_Release(m,2);m-=8;TilePaletteManager_TilePool_ReleaseHandle(m,F92(m,4));TilePaletteManager_Unresolved_080079F0(m,2);func_08000608(old);}*s=n;}
static inline void OwnB(u8 **s,u8 *n){u8 *old=*s;if(n!=old&&old){u8 *m=old+0x74;TilePaletteManager_PalettePool_ReleaseHandle(m,F92(m,4));TilePaletteManager_PalettePool_Release(m,2);m-=8;TilePaletteManager_TilePool_ReleaseHandle(m,F92(m,4));TilePaletteManager_Unresolved_080079F0(m,2);F92(old,4)=0x080E4E68;func_08000608(old);}*s=n;}
void **func_0809106C(void **arg0, void *arg1);

#define sp60 ((void ***)((u8 *)arg1 + 0x8C))
#define sp64 ((void ***)((u8 *)arg1 + 0x90))
#define BUILD_RESULT(X, Y, G, Q) do {         void *mem_ = func_080005D4(0x20);         u32 old_ = M2C_FIELD(arg1, u32 *, 0x110); u8 f_; u32 w_;         M2C_FIELD(arg1, u32 *, 0x110) = var_r5;         f_ = M2C_FIELD(arg1, u8 *, 0x114); w_ = M2C_FIELD(arg1, u32 *, 8);         M2C_FIELD(mem_, i32 *, 0) = 0x080E5254;         sp1C = var_r5;         M2C_FIELD(mem_, u32 *, 4) = old_;         M2C_FIELD(mem_, u32 *, 8) = w_;         M2C_FIELD(mem_, i32 *, 0xC) = (X);         M2C_FIELD(mem_, i32 *, 0x10) = (Y);         M2C_FIELD(mem_, u32 *, 0x14) = (G);         M2C_FIELD(mem_, u32 *, 0x18) = (Q);         M2C_FIELD(mem_, u8 *, 0x1C) = f_;         sp18 = var_r5;         M2C_FIELD(arg0, void **, 0) = mem_;         if (sp14 != NULL)             M2C_FIELD(M2C_FIELD(sp14, void **, 8), M2C_UNK (**)(void *, i32), 0xC)(sp14, 3);         goto ret_;     } while (0)
void **func_0809106C(void **arg0, void *arg1) {
    u32 sp44;
    u32 sp48;
    i32 sp4C;
    i32 sp50;
    i32 sp54;
    i32 sp58;
    i32 sp5C;
    union {u32 align;u8 bytes[0x30];} frame;
#define sp10 M2C_FIELD(frame.bytes, i16 *, 0x0)
#define sp14 M2C_FIELD(frame.bytes, void * *, 0x4)
#define sp18 M2C_FIELD(frame.bytes, u32 *, 0x8)
#define sp1C M2C_FIELD(frame.bytes, u32 *, 0xC)
#define sp20 M2C_FIELD(frame.bytes, i32 *, 0x10)
#define sp34 M2C_FIELD(frame.bytes, i8 *, 0x24)
#define sp38 M2C_FIELD(frame.bytes, i8 *, 0x28)
#define sp3C M2C_FIELD(frame.bytes, i8 *, 0x2C)
    i32 *temp_r2_3;
    i32 *temp_r4_35;
    i32 *temp_r4_37;
    i32 *temp_r6_10;
    i32 *var_r1;
    i32 *var_r1_2;
    i32 *var_r1_4;
    i32 *var_r1_6;
    i32 temp_r0_24;
    i32 temp_r1_10;
    i32 temp_r1_13;
    i32 temp_r1_14;
    i32 temp_r1_4;
    i32 temp_r1_6;
    i32 temp_r1_7;
    i32 temp_r4;
    i32 temp_r4_12;
    i32 temp_r4_15;
    i32 temp_r4_16;
    i32 temp_r4_17;
    i32 temp_r4_19;
    i32 temp_r4_20;
    i32 temp_r4_21;
    i32 temp_r4_24;
    i32 temp_r4_25;
    i32 temp_r4_28;
    i32 temp_r4_29;
    i32 temp_r4_30;
    i32 temp_r4_40;
    i32 temp_r4_9;
    i32 temp_r5;
    i32 temp_r5_7;
    i32 temp_r5_8;
    i32 temp_r6_2;
    i32 temp_r6_3;
    i32 temp_r8;
    i32 temp_sb;
    i32 var_r0_2;
    i32 var_r0_3;
    i32 var_r1_5;
    i32 var_r2;
    i32 var_r4;
    i32 var_r5_3;
    u32 temp_r0_10;
    u32 temp_r0_11;
    u32 temp_r0_12;
    u32 temp_r0_13;
    u32 temp_r0_14;
    u32 temp_r0_15;
    u32 temp_r0_16;
    u32 temp_r0_17;
    u32 temp_r0_18;
    u32 temp_r0_19;
    u32 temp_r0_20;
    u32 temp_r0_21;
    u32 temp_r0_22;
    u32 temp_r0_23;
    u32 temp_r0_6;
    u32 temp_r0_8;
    u32 temp_r0_9;
    u32 temp_r3;
    u32 temp_r3_2;
    u32 temp_r5_10;
    u32 temp_r5_11;
    u32 temp_r5_12;
    u32 temp_r5_13;
    u32 temp_r5_9;
    u32 temp_r6_5;
    u32 temp_r6_6;
    u32 temp_r6_7;
    u32 temp_r6_8;
    u32 var_r2_2;
    u32 var_r4_2;
    u32 var_r4_4;
    u32 var_r4_5;
    u32 var_r4_6;
    u32 var_r4_7;
    u32 var_r4_8;
    u32 var_r5;
    u32 var_r5_2;
    u32 var_r5_4;
    u32 var_r5_5;
    u32 var_r5_6;
    u32 var_r5_7;
    u8 temp_r0_7;
    void *temp_r0;
    void *temp_r0_25;
    void *temp_r0_26;
    void *temp_r0_2;
    void *temp_r0_3;
    void *temp_r0_4;
    void *temp_r0_5;
    void *temp_r1;
    void *temp_r1_11;
    void *temp_r1_12;
    void *temp_r1_2;
    void *temp_r1_3;
    void *temp_r1_5;
    void *temp_r1_8;
    void *temp_r1_9;
    void *temp_r2;
    void *temp_r2_2;
    void *temp_r2_4;
    void *temp_r2_5;
    void *temp_r2_6;
    void *temp_r4_10;
    void *temp_r4_11;
    void *temp_r4_13;
    void *temp_r4_14;
    void *temp_r4_18;
    void *temp_r4_22;
    void *temp_r4_23;
    void *temp_r4_26;
    void *temp_r4_27;
    void *temp_r4_2;
    void *temp_r4_31;
    void *temp_r4_32;
    void *temp_r4_33;
    void *temp_r4_34;
    void *temp_r4_36;
    void *temp_r4_38;
    void *temp_r4_39;
    void *temp_r4_3;
    void *temp_r4_4;
    void *temp_r4_5;
    void *temp_r4_6;
    void *temp_r4_7;
    void *temp_r4_8;
    void *temp_r5_2;
    void *temp_r5_3;
    void *temp_r5_4;
    void *temp_r5_5;
    void *temp_r5_6;
    void *temp_r6;
    void *temp_r6_11;
    void *temp_r6_4;
    void *temp_r6_9;
    void *temp_r8_2;
    void *temp_r8_3;
    void *var_r0;
    void *var_r1_3;
    void *var_r4_3;

    SceneContext_SetDisplayFlagAndWait(arg1);
    func_080CDAA4(arg1);
    temp_r8 = func_0800F5D8(M2C_FIELD(arg1, i32 *, 0x104));
    {
        void *m = func_080005D4(0x29C);
        i32 a = SceneContext_GetTransferQueue(arg1);
        void *c = SceneContext_GetTaskQueue(arg1);
        Own92((u8 **)((u8 *)arg1 + 0x78), func_080CA7D4(m, a, c, temp_r8, 0x080FFAE4, (Flag92){1}));
    }
    func_080CA8A0(M2C_FIELD(arg1, void **, 0x78));
    func_08090B0C(arg1, temp_r8);
    {
        void *m = func_080005D4(0x32C);
        i32 a = SceneContext_GetTransferQueue(arg1);
        void *c = SceneContext_GetTaskQueue(arg1);
        Own92((u8 **)((u8 *)arg1 + 0x7C), func_080CB96C(m, a, c, temp_r8, 0x080FFAEC, (Flag92){1}));
    }
    func_080CBB20(M2C_FIELD(arg1, void **, 0x7C));
    func_08090BD4(arg1, temp_r8);
    OwnA((u8 **)((u8 *)arg1 + 0x8C), func_080CD1C0(func_080005D4(0x8C), arg1, 1));
    OwnB((u8 **)((u8 *)arg1 + 0x90), func_080CE410(func_080005D4(0x88), arg1));
    OwnB((u8 **)((u8 *)arg1 + 0x10C), func_080CE410(func_080005D4(0x88), arg1));
    func_08090DC0(arg1, M2C_FIELD(M2C_FIELD(sp60, void **, 0), i32 *, 4));
    temp_r0_4 = SceneContext_GetDisplayRegs(arg1);
    M2C_FIELD(&sp10, i16 *, 0) = 0x3F;
    M2C_FIELD(temp_r0_4, i16 *, 0x50) = 0x3F;
    temp_r4_8 = func_080005D4(0x10);
    temp_r1_3 = SceneContext_GetDisplayRegs(arg1);
    M2C_FIELD(temp_r4_8, i32 *, 0) = 0;
    M2C_FIELD(temp_r4_8, i32 *, 4) = 0;
    M2C_FIELD(temp_r4_8, i32 *, 8) = 0x080E4FC0;
    temp_r5_6 = (void *)(((u32)(temp_r4_8)) + 0xC);
    ScreenFade_StateConstruct(temp_r5_6, temp_r1_3);
    sp14 = temp_r4_8;
    ScreenFade_StartTowardZero(temp_r5_6, 0x889, 1, 1);
    temp_r0_5 = SceneContext_GetTaskQueue(arg1);
    M2C_FIELD(M2C_FIELD(temp_r0_5, void **, 8), M2C_UNK (**)(void *, void *), 0x10)(temp_r0_5, sp14);
    sp44 = 0;
    sp48 = 0;
    sp4C = 0x51;
    sp50 = 0x5F;
    sp54 = 0;
    sp58 = 0;
    sp5C = 0;
loop_16:
    SceneContext_UpdateFrame(arg1);
    SceneContext_InputUpdateKeys(arg1);
    func_080CDAD4(arg1);
    temp_r1_4 = M2C_FIELD(sp14, i32 *, 0);
    var_r5 = (u32) ((0 - temp_r1_4) | temp_r1_4) >> 0x1F;
    if (var_r5 != 0) {
        goto loop_16;
    }
    if (sp5C == 0) {
        goto block_19;
    }
    BUILD_RESULT(0x51, 0x5F, var_r5, var_r5);
block_19:
    temp_sb = M2C_FIELD(M2C_FIELD(sp60, void **, 0), i32 *, 4);
    if (M2C_FIELD(sp64, void **, 0) == NULL) {
        goto block_21;
    }
    func_080CE4F8(M2C_FIELD(arg1, void **, 0x10C));
block_21:
    temp_r0_6 = M2C_FIELD(arg1, u32 *, 0x108);
    if (temp_r0_6 > 7U) {
        goto loop_16;
    }
    switch (temp_r0_6) {case 0:goto switch_1_case_0;case 1:goto switch_1_case_1;case 2:goto switch_1_case_2;case 3:goto switch_1_case_3;case 4:goto switch_1_case_4;case 5:goto switch_1_case_5;case 6:goto switch_1_case_6;case 7:goto switch_1_case_7;default:goto loop_16;}
switch_1_case_0:
    if (!(u16)(SceneContext_InputGetRepeatKeys(arg1) & 0x40)) {
        goto block_25;
    }
    func_080CD254(M2C_FIELD(sp60, void **, 0));
    goto block_36;
block_25:
    if (!(u16)(SceneContext_InputGetRepeatKeys(arg1) & 0x80)) {
        goto block_27;
    }
    func_080CD318(M2C_FIELD(sp60, void **, 0));
    goto block_36;
block_27:
    if (!(u16)(SceneContext_InputGetRepeatKeys(arg1) & 0x10)) {
        goto block_29;
    }
    func_080CD4E0(M2C_FIELD(sp60, void **, 0));
    goto block_36;
block_29:
    if (!(u16)(SceneContext_InputGetRepeatKeys(arg1) & 0x20)) {
        goto block_31;
    }
    func_080CD410(M2C_FIELD(sp60, void **, 0));
    goto block_36;
block_31:
    var_r4 = 0;
    {
        u32 k, m;
        if ((k = SceneContext_InputGetRepeatKeys(arg1) >> 8, m = 1, m &= k) || (k = SceneContext_InputGetRepeatKeys(arg1) >> 8, m = 2, m &= k)) var_r4 = 1;
    }
    if (var_r4 == 0) {
        goto block_37;
    }
    func_080CD58C(M2C_FIELD(sp60, void **, 0));
block_36:
    SoundManager_PlaySongById((void *)(((u32)(arg1)) + 0xC), 0xCB);
    goto block_103;
block_37:
    if ((u16)(SceneContext_InputGetNewKeys(arg1) & 1)) {
        goto block_39;
    }
    goto block_96;
block_39:
    temp_r1_5 = M2C_FIELD(sp64, void **, 0);
    if (M2C_FIELD(temp_r1_5, u8 *, 0x84) == 0) {
        goto block_41;
    }
    goto block_72;
block_41:
    temp_r1_6 = M2C_FIELD(M2C_FIELD(sp60, void **, 0), i32 *, 4);
    if (temp_r1_6 <= 8) {
        goto block_49;
    }
    var_r5_2 = 1;
    if (temp_r1_6 != 9) {
        goto block_44;
    }
    temp_r0_7 = (u8)func_0800F170(M2C_FIELD(arg1, void **, 0x100));
    var_r5_2 = (u32) ((0 - temp_r0_7) | temp_r0_7) >> 0x1F;
    goto block_46;
block_44:
    temp_r4_9 = M2C_FIELD(arg1, i32 *, 0x104);
    func_0800FCBC(temp_r4_9, func_080CD994(arg1, temp_r1_6, 0));
    if ((func_0800F04C() << 0x18) != 0) {
        goto block_46;
    }
    var_r5_2 = 0;
block_46:
    if (var_r5_2 == 0) {
        goto block_48;
    }
    goto block_103;
block_48:
    temp_r4_10 = (void *)(((u32)(arg1)) + 0x80);
    func_08050B18(temp_r4_10, (void *)0x080FFAF4);
    func_08050BDC(temp_r4_10, 0xA8);
    SoundManager_PlaySongById((void *)(((u32)(arg1)) + 0xC), 0xC7);
    M2C_FIELD(arg1, i32 *, 0x108) = 5;
    goto block_103;
block_49:
    if (temp_r1_6 == 0) {
        goto block_51;
    }
    goto block_61;
block_51:
    if ((func_0800DC14(M2C_FIELD(arg1, i32 *, 0xFC)) << 0x18) == 0) {
        goto block_53;
    }
    goto block_103;
block_53:
    ((Tool *)&sp34)->v = func_0800DBF0(M2C_FIELD(arg1, i32 *, 0xFC)).v;
    if (func_0800DB10((Tool *)&sp34) > 0x2F) {
        goto block_60;
    }
    if ((((i32 (*)(void *, Tool))func_08090EF0)(arg1, func_0800DBF0(M2C_FIELD(arg1, i32 *, 0xFC))) << 0x18) == 0) {
        goto block_56;
    }
    temp_r4_11 = (void *)(((u32)(arg1)) + 0x80);
    func_08050B18(temp_r4_11, (void *)0x080FFB1C);
    func_08050BDC(temp_r4_11, 0xAA);
    SoundManager_PlaySongById((void *)(((u32)(arg1)) + 0xC), 0xC7);
    M2C_FIELD(arg1, i32 *, 0x108) = 5;
    goto block_103;
block_56:
    func_080CE494(M2C_FIELD(sp64, void **, 0), M2C_FIELD(M2C_FIELD(sp60, void **, 0), i32 *, 4), 0);
    ((Tool *)(frame.bytes + 0x25))->v = func_0800DBF0(M2C_FIELD(arg1, i32 *, 0xFC)).v;
    if (7 & func_0800DB10((Tool *)(frame.bytes + 0x25))) {
        goto block_58;
    }
    temp_r4_12 = ((u32)(M2C_FIELD(arg1, void **, 8))) + 0x1BD8;
    ((Tool *)(frame.bytes + 0x26))->v = func_0800E530(temp_r4_12, func_0800DBF0(M2C_FIELD(arg1, i32 *, 0xFC))).v;
    sp4C = func_0800DB10((Tool *)(frame.bytes + 0x26));
    sp58 = 1;
    goto block_59;
block_58:
    ((Tool *)(frame.bytes + 0x27))->v = func_0800DBF0(M2C_FIELD(arg1, i32 *, 0xFC)).v;
    sp4C = func_0800DB10((Tool *)(frame.bytes + 0x27));
block_59:
    temp_r4_13 = (void *)(((u32)(arg1)) + 0x80);
    func_08050B18(temp_r4_13, (void *)0x080FFB54);
    func_08050BDC(temp_r4_13, 0xA8);
    SoundManager_PlaySongById((void *)(((u32)(arg1)) + 0xC), 0xC5);
    M2C_FIELD(arg1, i32 *, 0x108) = 5;
    goto block_103;
block_60:
    temp_r4_14 = (void *)(((u32)(arg1)) + 0x80);
    func_08050B18(temp_r4_14, (void *)0x080FFB80);
    func_08050BDC(temp_r4_14, 0xA8);
    SoundManager_PlaySongById((void *)(((u32)(arg1)) + 0xC), 0xC7);
    M2C_FIELD(arg1, i32 *, 0x108) = 5;
    goto block_103;
block_61:
    temp_r4_15 = M2C_FIELD(arg1, i32 *, 0x104);
    if ((func_0800DC14(func_0800FDF8(temp_r4_15, func_080CD994(arg1, temp_r1_6, 0))) << 0x18) == 0) {
        goto block_63;
    }
    goto block_103;
block_63:
    temp_r6_2 = M2C_FIELD(M2C_FIELD(sp60, void **, 0), i32 *, 4);
    temp_r4_16 = M2C_FIELD(arg1, i32 *, 0x104);
    ((Tool *)&sp38)->v = func_0800DBF0(func_0800FDF8(temp_r4_16, func_080CD994(arg1, temp_r6_2, 0))).v;
    if (func_0800DB10((Tool *)&sp38) <= 0x2F) {
        goto block_65;
    }
    goto block_71;
block_65:
    temp_r4_17 = M2C_FIELD(arg1, i32 *, 0x104);
    if ((((i32 (*)(void *, Tool))func_08090EF0)(arg1, func_0800DBF0(func_0800FDF8(temp_r4_17, func_080CD994(arg1, temp_r6_2, 0)))) << 0x18) == 0) {
        goto block_67;
    }
    temp_r4_18 = (void *)(((u32)(arg1)) + 0x80);
    func_08050B18(temp_r4_18, (void *)0x080FFB1C);
    func_08050BDC(temp_r4_18, 0xA8);
    SoundManager_PlaySongById((void *)(((u32)(arg1)) + 0xC), 0xC7);
    M2C_FIELD(arg1, i32 *, 0x108) = 5;
    goto block_103;
block_67:
    func_080CE494(M2C_FIELD(sp64, void **, 0), M2C_FIELD(M2C_FIELD(sp60, void **, 0), i32 *, 4), 0);
    temp_r4_19 = M2C_FIELD(arg1, i32 *, 0x104);
    ((Tool *)(frame.bytes + 0x29))->v = func_0800DBF0(func_0800FDF8(temp_r4_19, func_080CD994(arg1, temp_r6_2, 0))).v;
    if (7 & func_0800DB10((Tool *)(frame.bytes + 0x29))) {
        goto block_69;
    }
    temp_r4_20 = ((u32)(M2C_FIELD(arg1, void **, 8))) + 0x1BD8;
    temp_r5_7 = M2C_FIELD(arg1, i32 *, 0x104);
    ((Tool *)(frame.bytes + 0x2A))->v = func_0800E530(temp_r4_20, func_0800DBF0(func_0800FDF8(temp_r5_7, func_080CD994(arg1, temp_r6_2, 0)))).v;
    sp4C = func_0800DB10((Tool *)(frame.bytes + 0x2A));
    sp58 = 1;
    goto block_70;
block_69:
    temp_r4_21 = M2C_FIELD(arg1, i32 *, 0x104);
    ((Tool *)(frame.bytes + 0x2B))->v = func_0800DBF0(func_0800FDF8(temp_r4_21, func_080CD994(arg1, temp_r6_2, 0))).v;
    sp4C = func_0800DB10((Tool *)(frame.bytes + 0x2B));
block_70:
    temp_r4_22 = (void *)(((u32)(arg1)) + 0x80);
    func_08050B18(temp_r4_22, (void *)0x080FFB54);
    func_08050BDC(temp_r4_22, 0xA8);
    SoundManager_PlaySongById((void *)(((u32)(arg1)) + 0xC), 0xC5);
    M2C_FIELD(arg1, i32 *, 0x108) = 5;
    goto block_103;
block_71:
    temp_r4_23 = (void *)(((u32)(arg1)) + 0x80);
    func_08050B18(temp_r4_23, (void *)0x080FFB80);
    func_08050BDC(temp_r4_23, 0xA8);
    SoundManager_PlaySongById((void *)(((u32)(arg1)) + 0xC), 0xC7);
    M2C_FIELD(arg1, i32 *, 0x108) = 5;
    goto block_103;
block_72:
    temp_r4_24 = M2C_FIELD(M2C_FIELD(sp60, void **, 0), i32 *, 4);
    if (temp_r4_24 != func_080CE860(temp_r1_5)) {
        goto block_74;
    }
    goto block_103;
block_74:
    temp_r1_7 = M2C_FIELD(M2C_FIELD(sp60, void **, 0), i32 *, 4);
    if (temp_r1_7 > 8) {
        goto block_83;
    }
    var_r5_3 = 0;
    if (temp_r1_7 != 0) {
        goto block_78;
    }
    if ((func_0800DC14(M2C_FIELD(arg1, i32 *, 0xFC)) << 0x18) != 0) {
        goto block_80;
    }
    goto block_82;
block_78:
    temp_r4_25 = M2C_FIELD(arg1, i32 *, 0x104);
    if ((func_0800DC14(func_0800FDF8(temp_r4_25, func_080CD994(arg1, temp_r1_7, 0))) << 0x18) != 0) {
        goto block_80;
    }
    var_r5_3 = 1;
block_80:
    if (var_r5_3 != 0) {
        goto block_82;
    }
    goto block_103;
block_82:
    temp_r4_26 = (void *)(((u32)(arg1)) + 0x80);
    func_08050B18(temp_r4_26, (void *)0x080FFB98);
    func_08050BDC(temp_r4_26, 0xA8);
    SoundManager_PlaySongById((void *)(((u32)(arg1)) + 0xC), 0xC7);
    M2C_FIELD(arg1, i32 *, 0x108) = 5;
    goto block_103;
block_83:
    if (temp_r1_7 != 9) {
        goto block_90;
    }
    if ((func_0800F170(M2C_FIELD(arg1, i32 *, 0x100)) << 0x18) == 0) {
        goto block_86;
    }
    goto block_103;
block_86:
    temp_r0_8 = func_0800F1E4(M2C_FIELD(arg1, i32 *, 0x100));
    if (temp_r0_8 != 1) {
        goto block_89;
    }
    if ((func_08090F1C(arg1, func_0800F238(M2C_FIELD(arg1, i32 *, 0x100))) << 0x18) == 0) {
        goto block_89;
    }
    func_080CE4E0(M2C_FIELD(arg1, void **, 0x10C));
    func_080CE494(M2C_FIELD(arg1, void **, 0x10C), M2C_FIELD(M2C_FIELD(sp60, void **, 0), i32 *, 4), 0);
    ((Tool *)&sp3C)->v = func_0800F238(M2C_FIELD(arg1, i32 *, 0x100)).v;
    sp50 = func_0800DF34((Tool *)&sp3C);
    SoundManager_PlaySongById((void *)(((u32)(arg1)) + 0xC), 0xC5);
    M2C_FIELD(arg1, u32 *, 0x108) = temp_r0_8;
    goto block_103;
block_89:
    temp_r4_27 = (void *)(((u32)(arg1)) + 0x80);
    func_08050B18(temp_r4_27, (void *)0x080FFB98);
    func_08050BDC(temp_r4_27, 0xA8);
    SoundManager_PlaySongById((void *)(((u32)(arg1)) + 0xC), 0xC7);
    M2C_FIELD(arg1, i32 *, 0x108) = 5;
    goto block_103;
block_90:
    temp_r4_28 = M2C_FIELD(arg1, i32 *, 0x104);
    func_0800FCBC(temp_r4_28, func_080CD994(arg1, temp_r1_7, 0));
    if ((func_0800F04C() << 0x18) == 0) {
        goto block_92;
    }
    goto block_103;
block_92:
    temp_r6_3 = M2C_FIELD(M2C_FIELD(sp60, void **, 0), i32 *, 4);
    temp_r4_29 = M2C_FIELD(arg1, i32 *, 0x104);
    func_0800FCBC(temp_r4_29, func_080CD994(arg1, temp_r6_3, 0));
    temp_r0_9 = func_0800F07C();
    if (temp_r0_9 != 1) {
        goto block_95;
    }
    temp_r4_30 = M2C_FIELD(arg1, i32 *, 0x104);
    func_0800FCBC(temp_r4_30, func_080CD994(arg1, temp_r6_3, 0));
    if ((func_08090F1C(arg1, func_0800F0C8()) << 0x18) == 0) {
        goto block_95;
    }
    func_080CE4E0(M2C_FIELD(arg1, void **, 0x10C));
    func_080CE494(M2C_FIELD(arg1, void **, 0x10C), M2C_FIELD(M2C_FIELD(sp60, void **, 0), i32 *, 4), 0);
    temp_r5_8 = M2C_FIELD(arg1, i32 *, 0x104);
    func_0800FCBC(temp_r5_8, func_080CD994(arg1, func_080CE860(M2C_FIELD(arg1, void **, 0x10C)), 0));
    ((Tool *)(frame.bytes + 0x2D))->v = func_0800F0C8().v;
    sp50 = func_0800DF34((Tool *)(frame.bytes + 0x2D));
    SoundManager_PlaySongById((void *)(((u32)(arg1)) + 0xC), 0xC5);
    M2C_FIELD(arg1, u32 *, 0x108) = temp_r0_9;
    goto block_103;
block_95:
    temp_r4_31 = (void *)(((u32)(arg1)) + 0x80);
    func_08050B18(temp_r4_31, (void *)0x080FFB98);
    func_08050BDC(temp_r4_31, 0xA8);
    SoundManager_PlaySongById((void *)(((u32)(arg1)) + 0xC), 0xC7);
    M2C_FIELD(arg1, i32 *, 0x108) = 5;
    goto block_103;
block_96:
    if (!((u16)(SceneContext_InputGetNewKeys(arg1) & 2))) {
        goto block_103;
    }
    temp_r1_8 = M2C_FIELD(arg1, void **, 0x10C);
    if (M2C_FIELD(temp_r1_8, u8 *, 0x84) == 0) {
        goto block_99;
    }
    func_080CE4E0(temp_r1_8);
    goto block_103;
block_99:
    temp_r1_9 = M2C_FIELD(sp64, void **, 0);
    if (M2C_FIELD(temp_r1_9, u8 *, 0x84) == 0) {
        goto block_101;
    }
    func_080CE4E0(temp_r1_9);
    sp58 = 0;
    goto block_103;
block_101:
    temp_r4_32 = (void *)(((u32)(arg1)) + 0x80);
    func_08050BDC(temp_r4_32, 0xA8);
    func_08050B18(temp_r4_32, (void *)0x080FFBF0);
    M2C_FIELD(arg1, i32 *, 0x108) = 7;
block_103:
    temp_r1_10 = M2C_FIELD(M2C_FIELD(sp60, void **, 0), i32 *, 4);
    if (temp_sb != temp_r1_10) {
        goto block_105;
    }
    goto loop_16;
block_105:
    func_08090DC0(arg1, temp_r1_10);
    goto loop_16;
switch_1_case_1:
    var_r4_2 = 0;
    var_r2 = 1;
    temp_r0_10 = (u32) sp4C >> 3;
    if (temp_r0_10 > 5U) {
        goto block_114;
    }
    switch (temp_r0_10) {case 0:goto switch_2_case_0;case 1:goto switch_2_case_1;case 2:goto switch_2_case_2;case 3:goto switch_2_case_3;case 4:goto switch_2_case_4;case 5:goto switch_2_case_5;default:goto block_114;}
switch_2_case_0:
    var_r2 = 1;
    goto block_114;
switch_2_case_1:
    var_r2 = 0;
    goto block_114;
switch_2_case_2:
    var_r2 = 2;
    goto block_114;
switch_2_case_3:
    var_r2 = 3;
    goto block_114;
switch_2_case_4:
    var_r2 = 4;
    goto block_114;
switch_2_case_5:
    var_r2 = 5;
block_114:
    temp_r0_11 = sp50 - 0x12;
    if (temp_r0_11 > 0xAU) {
        goto block_120;
    }
    switch (temp_r0_11) {case 0:goto switch_3_case_0;case 1:goto switch_3_case_1;case 2:goto switch_3_case_2;case 3:goto switch_3_case_3;case 10:goto switch_3_case_10;default:goto block_120;}
switch_3_case_0:
    var_r4_2 = 0x1770;
    goto block_120;
switch_3_case_1:
    var_r4_2 = 0x4650;
    goto block_120;
switch_3_case_2:
    var_r4_2 = 0x8CA0;
    goto block_120;
switch_3_case_3:
switch_3_case_10:
    var_r4_2 = 0xFFFF;
block_120:
    func_0800EB0C(((u32)(M2C_FIELD(arg1, void **, 8))) + 0x1BD8, var_r2);
    if (var_r4_2 <= func_0800EF48()) {
        goto block_122;
    }
    temp_r4_33 = (void *)(((u32)(arg1)) + 0x80);
    func_08050B18(temp_r4_33, (void *)0x080FFC24);
    func_08050BDC(temp_r4_33, 0xA8);
    func_080CE4E0(M2C_FIELD(arg1, void **, 0x10C));
    var_r1_2 = (i32 *)(((u32)(arg1)) + 0x108);
    goto block_198;
block_122:
    temp_r0_12 = func_08090F60(arg1, sp4C, sp50);
    if (temp_r0_12 == 2) {
        goto block_129;
    }
    if (temp_r0_12 > 2U) {
        goto block_126;
    }
    if (temp_r0_12 == 1) {
        goto block_128;
    }
    goto loop_16;
block_126:
    if (temp_r0_12 == 3) {
        goto block_130;
    }
    goto loop_16;
block_128:
    var_r4_3 = (void *)(((u32)(arg1)) + 0x80);
    var_r1_3 = (void *)0x080FFC50;
    func_08050B18(var_r4_3, var_r1_3);
    func_08050BDC(var_r4_3, 0xA8);
    func_080CE4E0(M2C_FIELD(arg1, void **, 0x10C));
    var_r1_2 = (i32 *)(((u32)(arg1)) + 0x108);
    goto block_198;
block_129:
    temp_r4_34 = (void *)(((u32)(arg1)) + 0x80);
    func_08050B18(temp_r4_34, (void *)0x080FFC88);
    func_08050BDC(temp_r4_34, 0xA8);
    sp54 = 1;
    M2C_FIELD(arg1, u32 *, 0x108) = 3U;
    goto loop_16;
block_130:
    var_r1_4 = (i32 *)(((u32)(arg1)) + 0x108);
    goto block_189;
switch_1_case_2:
    temp_r0_13 = sp50 - 0x12;
    if (temp_r0_13 > 0xAU) {
        goto block_139;
    }
    switch (temp_r0_13) {case 0:goto switch_4_case_0;case 1:goto switch_4_case_1;case 2:goto switch_4_case_2;case 3:goto switch_4_case_3;case 10:goto switch_4_case_10;default:goto block_139;}
switch_4_case_0:
    sp44 = 0x3E8;
    goto block_139;
switch_4_case_1:
    sp44 = 0x7D0;
    goto block_139;
switch_4_case_2:
    sp44 = 0xBB8;
    goto block_139;
switch_4_case_3:
    sp44 = 0x1388;
    goto block_139;
switch_4_case_10:
    sp44 = 0xC350;
block_139:
    {
        u8 *buf = (u8 *)arg1 + 0x118;
        u8 z = 0;
        *buf = z;
        StrAppend(buf, D_080FFCCC);
    }
    func_0804E98C(sp44, (void *)&sp20, 0);
    StrAppend(StrAppend((u8 *)arg1 + 0x118, (const u8 *)&sp20), D_080FFCDC);
    temp_r0_18 = func_08090FE0(arg1, sp4C, sp50);
    sp48 = temp_r0_18;
    func_0804E98C(temp_r0_18, (void *)&sp20, 0);
    StrAppend(StrAppend((u8 *)arg1 + 0x118, (const u8 *)&sp20), D_080FFCE4);
    if (Less(*(u32 *)((u8 *)M2C_FIELD(arg1, void **, 8) + 0x1AA8), sp44)) {
        StrAppendX(StrAppend((u8 *)arg1 + 0x118, D_080FFD04), HZ(D_080FFD08), D_080FFD08);
        func_080CE4E0(M2C_FIELD(arg1, void **, 0x10C));
        M2C_FIELD(arg1, i32 *, 0x108) = 5;
    } else {
        M2C_FIELD(arg1, i32 *, 0x108) = 3;
    }
    temp_r4_38 = (void *)(((u32)(arg1)) + 0x80);
    func_08050B18(temp_r4_38, (void *)(((u32)(arg1)) + 0x118));
    func_08050BDC(temp_r4_38, 0xA8);
    goto loop_16;
switch_1_case_3:
    if (M2C_FIELD(arg1, i32 *, 0x88) != 3) {
        goto loop_16;
    }
    temp_r4_39 = (void *)(((u32)(arg1)) + 0x80);
    func_08050BE8(temp_r4_39);
    func_08050B98(temp_r4_39, 0x080FFD44, 0x080FFD4C, 0, 0, 0, 0, 0);
    M2C_FIELD(arg1, u32 *, 0x108) = 4U;
    goto loop_16;
switch_1_case_4:
    if (M2C_FIELD(arg1, i32 *, 0x88) != 3) {
        goto loop_16;
    }
    var_r4_3 = (void *)(((u32)(arg1)) + 0x80);
    temp_r0_24 = func_08050B7C(var_r4_3);
    if (temp_r0_24 == 1) {
        goto block_187;
    }
    if (temp_r0_24 == 2) {
        goto block_196;
    }
    goto loop_16;
block_187:
    if (sp54 == 0) {
        goto block_190;
    }
    sp54 = 0;
    var_r1_4 = (i32 *)(((u32)(arg1)) + 0x108);
block_189:
    M2C_FIELD(var_r1_4, i32 *, 0) = 2;
    goto loop_16;
block_190:
    if (func_080CE860(M2C_FIELD(sp64, void **, 0)) != 0) {
        goto block_192;
    }
    func_0800DC6C(M2C_FIELD(arg1, i32 *, 0xFC), 1);
    goto block_193;
block_192:
    temp_r4_40 = M2C_FIELD(arg1, i32 *, 0x104);
    func_0800DC6C(func_0800FDF8(temp_r4_40, func_080CD994(arg1, func_080CE860(M2C_FIELD(sp64, void **, 0)), 0)), 1);
block_193:
    if (sp58 == 0) {
        goto block_195;
    }
    sp4C = ((u32) sp4C >> 3) * 8;
block_195:
    { u8 *o = sp14; i32 id = 0x889; ScreenFade_StartTowardFull(o + 0xC, id, 1, 1); }
    temp_r0_25 = SceneContext_GetTaskQueue(arg1);
    M2C_FIELD(M2C_FIELD(temp_r0_25, void **, 8), M2C_UNK (**)(void *, void *), 0x10)(temp_r0_25, sp14);
    M2C_FIELD(arg1, u32 *, 0x108) = 6U;
    goto loop_16;
block_196:
    var_r1_3 = (void *)0x080FFBF0;
block_197:
    func_08050B18(var_r4_3, var_r1_3);
    func_08050BDC(var_r4_3, 0xA8);
    func_080CE4E0(M2C_FIELD(arg1, void **, 0x10C));
    var_r1_2 = (i32 *)(((u32)(arg1)) + 0x108);
block_198:
    M2C_FIELD(var_r1_2, i32 *, 0) = 5;
    goto loop_16;
switch_1_case_5:
    if (M2C_FIELD(arg1, i32 *, 0x88) != 3) {
        goto loop_16;
    }
    func_08050BE8((void *)(((u32)(arg1)) + 0x80));
    func_08090DC0(arg1, M2C_FIELD(M2C_FIELD(sp60, void **, 0), i32 *, 4));
    M2C_FIELD(arg1, u32 *, 0x108) = 0U;
    goto loop_16;
switch_1_case_6:
    temp_r1_13 = M2C_FIELD(sp14, i32 *, 0);
    var_r5 = (u32) ((0 - temp_r1_13) | temp_r1_13) >> 0x1F;
    if (var_r5 != 0) {
        goto block_205;
    }
    BUILD_RESULT(sp4C, sp50, sp44, sp48);
switch_1_case_7:
block_205:
    if (M2C_FIELD(arg1, i32 *, 0x88) != 3) {
        goto loop_16;
    }
    temp_r1_14 = M2C_FIELD(sp14, i32 *, 0);
    if ((i32) ((0 - temp_r1_14) | temp_r1_14) < 0) {
        goto loop_16;
    }
    sp5C = 1;
    { i32 id = 0x889; ScreenFade_StartTowardFull((u8 *)sp14 + 0xC, id, 1, 1); }
    temp_r0_26 = SceneContext_GetTaskQueue(arg1);
    M2C_FIELD(M2C_FIELD(temp_r0_26, void **, 8), M2C_UNK (**)(void *, void *), 0x10)(temp_r0_26, sp14);
    goto loop_16;
ret_:
    return arg0;
}
