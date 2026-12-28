#define FarmTaskTarget_FindNearestAnimalCareTarget func_08032948
#include "prelude.h"
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

namespace BarnCalls { extern "C" u32 func_0800CE54(void *); extern "C" u32 func_0800CE88(void *, u32); extern "C" u32 func_0800CEB4(void *object, u32 index); }
typedef struct {u8 kind:4, rest:4; u8 index; u8 bytes[6];} Pair32;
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

extern "C" i32 func_0800C548(void *);                              /* extern */
extern "C" u32 func_0800C550(void *);                              /* extern */
extern "C" i32 CoopHasBushelForEntry(void *, u32);                         /* extern */
extern "C" i32 CoopGetChickenConst(void *, u32);                         /* extern */
extern "C" M2C_UNK func_0800C6D0(i32 *, void *, u32);              /* extern */
extern "C" i32 func_0800CE4C(void *);                           /* extern */
extern "C" u32 GetPregnancyStallCapacity__C4Barn(void *);                           /* extern */
extern "C" i32 func_0800CF40(void *, u32);                      /* extern */
extern "C" M2C_UNK func_0800D054(i32 *, void *, u32);           /* extern */
extern "C" M2C_UNK method_0800D0C0__C4BarnUi(i32 *, void *, u32);           /* extern */
extern "C" u32 func_0800D194(void *, u32);                      /* extern */
extern "C" i32 HasBeenFed__C9Livestock(i32);                              /* extern */
extern "C" i32 IsPregnant__C10BarnAnimal(i32);                              /* extern */
extern "C" i32 func_0809E3A0(void *, M2C_UNK *);                /* extern */
extern "C" i32 func_080D30C8(void *, i32);                      /* extern */
extern "C" void *func_080D30CC(void **, u32, i32);              /* extern */

static inline void SetK(u8*p,i32 k){*p=(*p&-16)|k;}
#define SETK(k) SetK((u8*)&sp8,k)
static inline void SetKM(u8*p,i32 k,i32 m){*p=(*p&m)|k;}
#define SETKM(k,m) SetKM((u8*)&sp8,k,m)
extern "C" Pair32 FarmTaskTarget_FindNearestAnimalCareTarget(i32 sp2C, void **arg2, i32 sp30, i32 arg4, i32 arg5, void *arg6) {
    Pair32 sp0;
    Pair32 sp8;
    volatile i32 sp10;
    volatile i32 sp14;
    volatile i32 sp18;
    volatile i32 sp1C;
    volatile i32 sp20;
    volatile i32 sp24;
    void *sp28;
    i32 sp2C_;
    i32 sp30_;
    u32 sp34;
    u32 sp38;
    u32 sp3C;
    u32 sp40;
    i32 M; void *sp44; u8 *p8; i32 temp_r1_c; i32 ma,mb;i16 *point1;
    i32 temp_r0_10;
    i32 temp_r0_12;
    i32 temp_r0_14;
    i32 temp_r0_2;
    i32 temp_r0_4;
    i32 temp_r0_6;
    i32 temp_r0_8;
    i32 temp_r1;
    i32 temp_r1_10;
    i32 temp_r1_3;
    i32 temp_r1_4;
    i32 temp_r1_6;
    i32 temp_r1_8;
    i32 var_r8;
    u32 temp_r0;
    u32 temp_r0_3;
    u32 temp_r0_7;
    u32 temp_r1_11;
    u32 temp_r1_9;
    u32 temp_r2;
    u32 temp_r4;
    u32 temp_r5;
    u32 var_r0;
    u32 var_r0_2;
    u32 var_r3;
    u32 var_r3_2;
    u32 var_r4;
    u32 var_r4_2;
    u32 var_r4_3;
    u32 var_r4_5;
    u32 var_r5;
    u32 var_r5_2;
    u32 var_r5_3;
    u32 var_r6;
    u32 var_r6_2;
    u32 var_r9;
    u8 temp_r1_2;
    u8 temp_r1_5;
    void *temp_r0_11;
    void *temp_r0_5;
    void *temp_r0_9;
    void *temp_r7;
    void *var_r2;
    void *var_r2_2;




    sp0.kind=0;
    sp34 = 0;
    if (sp30 != 0x25) {

    } else {
        temp_r7 = (void *)((u8 *)sp2C + 0x5DC);
        if (func_0800CE4C(temp_r7) == 0) {

        } else {
            sp38 = 0;
            var_r6 = 0;
            temp_r0 = GetPregnancyStallCapacity__C4Barn(temp_r7);
            if (sp34 < temp_r0) {point1=(i16*)&sp14; M=-16;
                do {
                    temp_r4 = (u32) ~func_0800D194(temp_r7, var_r6) >> 0x1F;
                    if ((BarnCalls::func_0800CEB4(temp_r7, var_r6) << 0x18) != 0) {
                        if (temp_r4 == 0) {
                            sp38 += 1;
                        }
                    } else if ((temp_r4 != 0) && ((method_0800D0C0__C4BarnUi((i32 *)&sp10, temp_r7, var_r6), sp14 = sp10, temp_r1 = point1[0] - arg4, temp_r0_2 = point1[1] - arg5, temp_r5 = (temp_r1 * temp_r1) + (temp_r0_2 * temp_r0_2), ((M2C_FIELD(&sp0, u8 *, 0) << 0x1C) == 0)) || (temp_r5 < sp34))) {
                        {u8 *q=(u8*)&sp8; u8 v[1]; v[0]=*q; *q=(M&v[0])|5;}
                        sp8.index=(u8) var_r6;
                        if ((func_0809E3A0(arg6, (M2C_UNK *)&sp8) << 0x18) == 0) {
                            sp0=sp8;
                            sp34 = temp_r5;
                        }
                    }
                    var_r6 += 1;
                } while (var_r6 < temp_r0);
            }
            var_r9 = 0;
            temp_r0_3 = BarnCalls::func_0800CE54((void *)((u8 *)sp2C + 0x5DC));
            u32 bi = 0;
            if (var_r9 < temp_r0_3) {
                do {
                    temp_r0_4 = func_0800CF40(temp_r7, bi);
                    if (temp_r0_4 != 0) {
                        {i32 *vt=(i32*)*arg2; u32 id=bi+0x36; temp_r0_5=(void*)func_080D30CC(arg2,id,vt[17]);}
                        if ((temp_r0_5 != NULL) && (M2C_FIELD(temp_r0_5, u16 *, 4) == 0x25) && ((HasBeenFed__C9Livestock(temp_r0_4) << 0x18) == 0) && ((IsPregnant__C10BarnAnimal(temp_r0_4) << 0x18) == 0)) {
                            var_r9 += 1;
                        }
                    }
                    bi += 1;
                } while (bi < temp_r0_3);
            }
            if (var_r9 == 0) {

            } else {
                sp3C = temp_r0_3;
                var_r8 = 0;
                var_r4 = 0;
                if (var_r8 < temp_r0_3) {
                    do {
                        if ((BarnCalls::func_0800CE88(temp_r7, var_r4) << 0x18) != 0) {
                            sp38 += 1;
                        } else if (var_r4 <= 0xFU) {
                            var_r8 |= 1 << (0x1F & var_r4);
                        }
                        var_r4 += 1;
                    } while (var_r4 < sp3C);
                }
                if (var_r9 > sp38) {
                    var_r3 = 0;
                    
                    do {
                        if (((u32) (M2C_FIELD((u8*)arg6+var_r3*8, u8 *, 0) << 0x1C) >> 0x1C) == 4) {
                            sp38 += 1;
                            temp_r1_2 = M2C_FIELD((u8*)arg6+var_r3*8, u8 *, 1);
                            if ((u32) temp_r1_2 <= 0xFU) {
                                var_r8 &= ~(1 << (temp_r1_2 & 0x1F));
                            }
                        }

                        var_r3 += 1;
                    } while (var_r3 <= 6U);
                    if (var_r9 > sp38) {
                        var_r4_2 = 0;
                        if (var_r4_2 < sp3C) {
                            sp44 = (void *)&sp1C;
                            do {
                                p8=(u8*)&sp8; ma=-16; var_r0 = 0;
                                if (var_r4_2 <= 0xFU) {
                                    temp_r1_3 = (1 << (0x1F & var_r4_2)) & var_r8;
                                    var_r0 = (u32) ((0 - temp_r1_3) | temp_r1_3) >> 0x1F;
                                }
                                if ((var_r0 != 0) && ((func_0800D054((i32 *)&sp18, temp_r7, var_r4_2), sp1C = sp18, temp_r1_4 = M2C_FIELD(sp44, i16 *, 0) - arg4, temp_r0_6 = M2C_FIELD(sp44, i16 *, 2) - arg5, temp_r2 = (temp_r1_4 * temp_r1_4) + (temp_r0_6 * temp_r0_6), ((M2C_FIELD(&sp0, u8 *, 0) << 0x1C) == 0)) || (temp_r2 < sp34))) {
                                    SetKM(p8,4,ma);
                                    sp8.index=(u8) var_r4_2;
                                    sp0=sp8;
                                    sp34 = temp_r2;
                                }
                                var_r4_2 += 1;
                            } while (var_r4_2 < sp3C);
                        }
                    }
                }
            }
        }
    }
    if (sp30 != 0x11) {

    } else {
        temp_r7 = (void *)((u8 *)sp2C + 0x3FC);
        if (func_0800C548(temp_r7) == 0) {

        } else {
            temp_r0_7 = func_0800C550(temp_r7);
            var_r9 = 0;
            var_r5_2 = 0;
            if (var_r9 < temp_r0_7) {
                do {
                    temp_r0_8 = CoopGetChickenConst(temp_r7, var_r5_2);
                    if (temp_r0_8 != 0) {
                        {i32 *vt=(i32*)*arg2; u32 id=var_r5_2+0x2E; temp_r0_9=(void*)func_080D30CC(arg2,id,vt[17]);}
                        if ((temp_r0_9 != NULL) && (M2C_FIELD(temp_r0_9, u16 *, 4) == 0x11) && ((HasBeenFed__C9Livestock(temp_r0_8) << 0x18) == 0)) {
                            var_r9 += 1;
                        }
                    }
                    var_r5_2 += 1;
                } while (var_r5_2 < temp_r0_7);
            }
            if (var_r9 != 0) {
                sp40 = temp_r0_7;
                var_r5_3 = 0;
                var_r8 = 0;
                var_r4_3 = 0;
                if (var_r8 < temp_r0_7) {
                    do {
                        if ((CoopHasBushelForEntry(temp_r7, var_r4_3) << 0x18) != 0) {
                            var_r5_3 += 1;
                        } else if (var_r4_3 <= 7U) {
                            var_r8 |= 1 << (0x1F & var_r4_3);
                        }
                        var_r4_3 += 1;
                    } while (var_r4_3 < sp40);
                }
                if (var_r9 > var_r5_3) {
                    var_r3_2 = 0;
                    
                    do {
                        if (((u32) (M2C_FIELD((u8*)arg6+var_r3_2*8, u8 *, 0) << 0x1C) >> 0x1C) == 3) {
                            var_r5_3 += 1;
                            temp_r1_5 = M2C_FIELD((u8*)arg6+var_r3_2*8, u8 *, 1);
                            if ((u32) temp_r1_5 <= 7U) {
                                var_r8 &= ~(1 << (temp_r1_5 & 0x1F));
                            }
                        }

                        var_r3_2 += 1;
                    } while (var_r3_2 <= 6U);
                    if (var_r9 > var_r5_3) {
                        var_r4_2 = 0;
                        if (var_r4_2 < sp40) {
                            sp44 = (void*)&sp24;
                            do {
                                p8=(u8*)&sp8; ma=-16; var_r0_2 = 0;
                                if (var_r4_2 <= 7U) {
                                    temp_r1_6 = (1 << (0x1F & var_r4_2)) & var_r8;
                                    var_r0_2 = (u32) ((0 - temp_r1_6) | temp_r1_6) >> 0x1F;
                                }
                                if ((var_r0_2 != 0) && ((func_0800C6D0((i32*)&sp20, temp_r7, var_r4_2), sp24 = sp20, temp_r1_c = M2C_FIELD(sp44, i16 *, 0) - arg4, temp_r0_10 = M2C_FIELD(sp44, i16 *, 2) - arg5, temp_r2 = (temp_r1_c * temp_r1_c) + (temp_r0_10 * temp_r0_10), ((M2C_FIELD(&sp0, u8 *, 0) << 0x1C) == 0)) || (temp_r2 < sp34))) {
                                    SetKM(p8,3,ma);
                                    sp8.index=(u8) var_r4_2;
                                    sp0=sp8;
                                    sp34 = temp_r2;
                                }
                                var_r4_2 += 1;
                            } while (var_r4_2 < sp40);
                        }
                    }
                }
            }
        }
    }
    var_r6_2 = 0x36; mb=-16;
    do {
        temp_r0_11 = func_080D30CC(arg2, var_r6_2, M2C_FIELD(*arg2, i32 *, 0x44));
        if ((temp_r0_11 != NULL) && (M2C_FIELD(temp_r0_11, u16 *, 4) == sp30) && (((func_080D30C8(temp_r0_11, M2C_FIELD(M2C_FIELD(temp_r0_11, void **, 0x14), i32 *, 0x50)) << 0x18) != 0) || ((func_080D30C8(temp_r0_11, M2C_FIELD(M2C_FIELD(temp_r0_11, void **, 0x14), i32 *, 0x54)) << 0x18) != 0) || ((func_080D30C8(temp_r0_11, M2C_FIELD(M2C_FIELD(temp_r0_11, void **, 0x14), i32 *, 0x58)) << 0x18) != 0))) {
            u32 d;
            temp_r1_8 = M2C_FIELD(temp_r0_11, i16 *, 0xA) - arg4; temp_r0_12 = M2C_FIELD(temp_r0_11, i16 *, 0xE) - arg5; temp_r1_9 = (temp_r1_8 * temp_r1_8) + (temp_r0_12 * temp_r0_12);
            lbl36: d = temp_r1_9;
            if (((M2C_FIELD(&sp0, u8 *, 0) << 0x1C) == 0) || (temp_r1_9 < sp34)) {
            SETKM(6,mb);
            sp8.index=(u8) (var_r6_2 - 0x36);
            if ((func_0809E3A0(arg6, (M2C_UNK *)&sp8) << 0x18) == 0) {
                sp0=sp8;
                sp34 = d;
            }
            }
        }
        var_r6_2 += 1;
    } while (var_r6_2 <= 0x45U);
    var_r4_5 = 0x2E;
    do {
        func_080D30CC(arg2, var_r4_5, M2C_FIELD(*arg2, i32 *, 0x44));
        var_r4_5 += 1;
    } while (var_r4_5 <= 0x35U);
    var_r5 = 0x4C; mb=-16;
    do {
        void *e4c;
        e4c = func_080D30CC(arg2, var_r5, M2C_FIELD(*arg2, i32 *, 0x44));
        if ((e4c != NULL) && (M2C_FIELD(e4c, u16 *, 4) == sp30)) {
            u32 d;
            temp_r1_10 = M2C_FIELD(e4c, i16 *, 0xA) - arg4; temp_r0_14 = M2C_FIELD(e4c, i16 *, 0xE) - arg5; temp_r1_11 = (temp_r1_10 * temp_r1_10) + (temp_r0_14 * temp_r0_14);
            d = temp_r1_11;
            if (((M2C_FIELD(&sp0, u8 *, 0) << 0x1C) == 0) || (temp_r1_11 < sp34)) {
            SETKM(8,mb);
            sp8.index=(u8) (var_r5 - 0x4C);
            if ((func_0809E3A0(arg6, (M2C_UNK *)&sp8) << 0x18) == 0) {
                sp0=sp8;
                sp34 = d;
            }
            }
        }
        var_r5 += 1;
    } while (var_r5 <= 0x53U);
    return sp0;
}
