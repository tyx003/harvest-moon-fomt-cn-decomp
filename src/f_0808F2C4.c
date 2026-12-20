#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct {u32 a,b,c;} Triple;
typedef struct {u8 a,b;} TS;
#define MEM(p,n) (*(i32 *)((u8 *)(p)+(n)))
#define WORD(n) frame[((n)-4)/4]
#define BYTE(n) (((u8 *)frame)[(n)-4])
extern i32 D_08118CF0;
u32 *func_0800B580(i32, i32);
i32 func_0800DB10(void *);
u16 func_0800DB40(void *);
void func_0800DBA8(u32 *);
u32 func_0800DBF0(u32 *);
i32 func_0800DC14(void *);
u32 func_0800DC28();
void func_0800DC3C(u32 *, u32);
void func_0800DC6C(u32 *, u32);
u8 func_0800E530(i32, u32);
u32 *func_0800FDF8(i32, i32);
void func_0800FE04(u32 *, i32, i32);
void func_08050B54(void *, i32, i32, i32);
u8 func_0808EBC0(void *, i32, i32);
u32 func_080CA524(u32 *);
void *func_080CAAF8(i32, i32);
void *func_080CAB0C(i32);
void func_080CAB14();
void func_080CAE4C();
void func_080CB158(i32, i32, u32);
void func_080CB1EC(i32, u32);
void func_080CB270(i32, i32);
void func_080CB5E4(i32, u32, u32, u32);
void func_080CB8C4(i32);
void *func_080CBF1C(i32, i32);
void func_080CBF38();
void func_080CC250();
void func_080CC558(i32, i32, u32);
void func_080CC5FC(i32, i32);
i32 func_080CD994(void *, i32, i32);
i32 func_080CD9D4(void *, u32);
i32 func_080CE864(i32);
void func_080D314C(u32 *, u32 *, i32);
static inline void TSCopy(u32 *d, u32 *s) { func_080D314C(d, s, 2); }

typedef struct { u8 v; } __attribute__((packed)) RetB;
typedef union { u32 w; RetB b; } ResU;
RetB func_0808F2C4(void *arg0, i32 arg1, i32 arg2) {
    u32 frame[17];
    ResU result;
    i32 *pageSlot;
    u32 *recordA;
    i32 targetIndex;
    u32 *recordB;
    u32 *recordC;
    i32 sourceSlot;
    i32 *sourcePage;
    i32 *storage;
    i32 *targetPage;
    u32 *recordD;
    u32 *recordE;
    i32 idx;
    i32 idx2;
    i32 o_1;
    i32 a_1;
    i32 id_1;
    i32 a_2;
    u32 n_1;
    u32 * p_1;
    u32 * p_2;
    i32 o_2;
    i32 k_1;
    i32 o_3;
    i32 o_4;
    i32 k_2;
    i32 o_5;
    i32 o_6;
    i32 k_3;
    i32 a_3;
    i32 b_1;
    u32 fifth_1;
    u32 * p_3;
    i32 o_7;
    i32 k_4;
    i32 a_4;
    i32 b_2;
    u32 fifth_2;
    i32 o_8;
    i32 o_9;
    i32 o_10;
    i32 o_11;
    i32 o_12;
    i32 o_13;
    i32 o_14;
    i32 o_15;
    i32 k_5;
    i32 a_5;
    i32 b_3;
    u32 fifth_3;
    i32 o_16;
    i32 o_17;
    i32 o_18;
    i32 o_19;
    i32 k_6;
    i32 a_6;
    i32 b_4;
    u32 fifth_4;
    i32 id_2;
    i32 a_7;
    u32 n_2;
    i32 o_20;
    u32 * p_4;
    i32 o_21;
    u32 * p_5;
    i32 a_8;
    i32 k_7;
    i32 o_22;
    i32 o_23;
    i32 o_24;
    i32 o_25;
    i32 a_9;
    i32 k_8;
    i32 o_26;
    i32 a_10;
    i32 k_9;
    i32 o_27;
    i32 o_28;
    i32 o_29;
    i32 o_30;
    i32 k_10;
    i32 a_11;
    i32 b_5;
    u32 fifth_5;
    i32 o_31;
    i32 k_11;
    i32 a_12;
    i32 b_6;
    u32 fifth_6;
    i32 o_32;
    i32 o_33;
    i32 o_34;
    i32 o_35;
    u32 * p_6;
    i32 o_36;
    i32 o_37;
    i32 k_12;
    i32 a_13;
    i32 b_7;
    u32 fifth_7;
    i32 o_38;
    i32 o_39;
    i32 o_40;
    i32 k_13;
    i32 a_14;
    i32 b_8;
    u32 fifth_8;
    i32 id_3;
    i32 a_15;
    u32 n_3;
    u32 * p_7;
    i32 o_41;
    u32 * p_8;
    i32 o_42;
    i32 k_14;
    i32 o_43;
    i32 o_44;
    i32 a_16;
    i32 k_15;
    i32 o_45;
    i32 o_46;
    i32 k_16;
    i32 o_47;
    i32 o_48;
    i32 k_17;
    i32 a_17;
    i32 b_9;
    u32 fifth_9;
    i32 o_49;
    i32 k_18;
    i32 a_18;
    i32 b_10;
    u32 fifth_10;
    i32 o_50;
    i32 o_51;
    u32 * p_9;
    u32 t1_1;
    i32 o_52;
    i32 o_53;
    u16 h_1;
    i32 a_19;
    i32 k_19;
    u32 fifth_11;
    u32 * p_10;
    i32 o_54;
    u16 h_2;
    i32 a_20;
    i32 k_20;
    u32 fifth_12;
    i32 o_55;
    i32 o_56;
    i32 id_4;
    i32 a_21;
    u32 n_4;
    i32 o_57;
    u32 * p_11;
    u32 * p_12;
    i32 a_22;
    i32 k_21;
    i32 o_58;
    i32 o_59;
    i32 o_60;
    i32 o_61;
    i32 a_23;
    i32 k_22;
    i32 o_62;
    i32 o_63;
    i32 o_64;
    i32 k_23;
    i32 o_65;
    u32 t1_2;
    u32 t2_1;
    u16 h_3;
    i32 a_24;
    i32 k_24;
    u32 fifth_13;
    i32 o_66;
    u16 h_4;
    i32 a_25;
    i32 k_25;
    u32 fifth_14;
    u32 * p_13;
    u32 t1_3;
    i32 o_67;
    i32 o_68;
    u16 h_5;
    i32 a_26;
    i32 k_26;
    u32 fifth_15;
    u32 * p_14;
    u16 h_6;
    i32 a_27;
    i32 k_27;
    u32 fifth_16;
    i32 o_69;
    i32 o_70;
    i32 id_5;
    i32 a_28;
    u32 n_5;
    u32 * p_15;
    u32 * p_16;
    i32 o_71;
    i32 k_28;
    i32 o_72;
    i32 o_73;
    i32 o_74;
    i32 k_29;
    i32 o_75;
    i32 o_76;
    i32 k_30;
    u32 t1_4;
    u32 t2_2;
    u16 h_7;
    i32 a_29;
    i32 k_31;
    u32 fifth_17;
    i32 o_77;
    u16 h_8;
    i32 a_30;
    i32 k_32;
    u32 fifth_18;

    result.w = 1;
    if (arg2 == 0) {
        result.w = func_0808EBC0(arg0, arg1, func_080CE864(MEM(arg0,0x90)));
    } else if (arg1 == 0) {
        if (arg2 <= 8) {
            result.w = func_0808EBC0(arg0, arg2, 0);
        } else {
            *(Triple *)&WORD(4) = *(Triple *)func_080CAB0C(MEM(arg0,0x78));
            recordD = &WORD(0x10);
            o_1 = MEM(arg0,0x7C);
            *(Triple *)recordD = *(Triple *)func_080CBF1C(o_1, func_080CD994(arg0, arg2, 0));
            { u32 *d = &WORD(0x1C); TSCopy(d, (void *)MEM(arg0,0xFC)); }
            pageSlot = arg0 + 0x94;
            idx = func_080CD994(arg0, arg2, MEM(*pageSlot,0xBC));
            { u32 *d = &WORD(0x20); TSCopy(d, func_0800B580(MEM(arg0,0x104), idx)); }
            if ((func_0800DC14((void *)MEM(arg0,0xFC)) << 0x18) != 0) {
                func_0808EBC0(arg0, arg2, MEM(*pageSlot,0xBC));
            } else if ((func_080CD9D4(arg0, func_0800DBF0(&WORD(0x1C))) << 0x18) != 0) {
                func_08050B54(arg0 + 0x80, D_08118CF0, 0, 0);
                MEM(arg0,0x108) = result.w;
                result.w = 0;
            } else {
                a_1 = 0;
                if (WORD(0x14) == 0 || WORD(0x18) == 0) {
                    a_1 = 1;
                }
                if (a_1 == 0) {
                    BYTE(0x34) = func_0800DBF0(&WORD(0x1C));
                    id_1 = func_0800DB10(&BYTE(0x34));
                    BYTE(0x35) = func_0800DBF0(&WORD(0x20));
                    a_2 = id_1 == func_0800DB10(&BYTE(0x35));
                    if (a_2 != 0) {
                        n_1 = 0x63 - func_0800DC28(&WORD(0x20));
                        if (n_1 >= func_0800DC28(&WORD(0x1C))) {
                            p_1 = func_0800B580(MEM(arg0,0x104), idx);
                            func_0800DC3C(p_1, func_0800DC28(&WORD(0x1C)));
                            p_2 = (void *)(MEM(arg0,0xFC));
                            func_0800DBA8(&WORD(0x24));
                            TSCopy(p_2, &WORD(0x24));
                            o_2 = MEM(arg0,0x7C);
                            k_1 = func_080CD994(arg0, arg2, 0);
                            func_080CC558(o_2, k_1, func_0800DC28(func_0800B580(MEM(arg0,0x104), idx)));
                            func_080CB8C4(MEM(arg0,0x78));
                        } else {
                            func_0800DC3C(func_0800B580(MEM(arg0,0x104), idx), n_1);
                            func_0800DC6C((void *)MEM(arg0,0xFC), n_1);
                            o_3 = MEM(arg0,0x78);
                            func_080CB1EC(o_3, func_0800DC28(MEM(arg0,0xFC)));
                            o_4 = MEM(arg0,0x7C);
                            k_2 = func_080CD994(arg0, arg2, 0);
                            func_080CC558(o_4, k_2, func_0800DC28(func_0800B580(MEM(arg0,0x104), idx)));
                        }
                    } else {
                        TSCopy((void *)MEM(arg0,0xFC), &WORD(0x20));
                        TSCopy(func_0800B580(MEM(arg0,0x104), idx), &WORD(0x1C));
                        o_5 = MEM(arg0,0x78);
                        func_080CB5E4(o_5, WORD(0x14), WORD(0x18), func_080CA524(&WORD(0x10)));
                        o_6 = MEM(arg0,0x7C);
                        k_3 = func_080CD994(arg0, arg2, 0);
                        a_3 = WORD(8);
                        b_1 = WORD(0xC);
                        fifth_1 = func_080CA524(&WORD(4));
                        func_080CC250(o_6, k_3, a_3, b_1, fifth_1);
                    }
                } else {
                    p_3 = (void *)(MEM(arg0,0xFC));
                    func_0800DBA8(&WORD(0x24));
                    TSCopy(p_3, &WORD(0x24));
                    TSCopy(func_0800B580(MEM(arg0,0x104), idx), &WORD(0x1C));
                    func_080CB8C4(MEM(arg0,0x78));
                    o_7 = MEM(arg0,0x7C);
                    k_4 = func_080CD994(arg0, arg2, 0);
                    a_4 = WORD(8);
                    b_2 = WORD(0xC);
                    fifth_2 = func_080CA524(&WORD(4));
                    func_080CC250(o_7, k_4, a_4, b_2, fifth_2);
                }
            }
        }
    } else if (arg1 <= 8) {
        if (arg2 <= 8) {
            o_8 = MEM(arg0,0x100);
            { u32 *d = &WORD(4); TSCopy(d, func_0800FDF8(o_8, func_080CD994(arg0, arg1, 0))); }
            { u32 *d = &WORD(8); o_9 = MEM(arg0,0x100); TSCopy(d, func_0800FDF8(o_9, func_080CD994(arg0, arg2, 0))); }
            recordA = &WORD(0xC);
            o_10 = MEM(arg0,0x78);
            *(Triple *)recordA = *(Triple *)func_080CAAF8(o_10, func_080CD994(arg0, arg1, 0));
            recordE = &WORD(0x28);
            o_11 = MEM(arg0,0x78);
            *(Triple *)recordE = *(Triple *)func_080CAAF8(o_11, func_080CD994(arg0, arg2, 0));
            if ((func_0800DC14(&WORD(4)) << 0x18) != 0 && (func_0800DC14(&WORD(8)) << 0x18) != 0) {
            } else if ((func_0800DC14(&WORD(4)) << 0x18) != 0) {
                o_12 = MEM(arg0,0x100);
                TSCopy(func_0800FDF8(o_12, func_080CD994(arg0, arg1, 0)), &WORD(8));
                o_13 = MEM(arg0,0x100);
                { i32 kk = func_080CD994(arg0, arg2, 0); func_0800FE04(&WORD(0x18), o_13, kk); }
                o_14 = MEM(arg0,0x78);
                func_080CB270(o_14, func_080CD994(arg0, arg2, 0));
                o_15 = MEM(arg0,0x78);
                k_5 = func_080CD994(arg0, arg1, 0);
                a_5 = WORD(0x2C);
                b_3 = WORD(0x30);
                fifth_3 = func_080CA524(recordE);
                func_080CAE4C(o_15, k_5, a_5, b_3, fifth_3);
            } else if ((func_0800DC14(&WORD(8)) << 0x18) != 0) {
                o_16 = MEM(arg0,0x100);
                TSCopy(func_0800FDF8(o_16, func_080CD994(arg0, arg2, 0)), &WORD(4));
                o_17 = MEM(arg0,0x100);
                { i32 kk = func_080CD994(arg0, arg1, 0); func_0800FE04(&WORD(0x18), o_17, kk); }
                o_18 = MEM(arg0,0x78);
                func_080CB270(o_18, func_080CD994(arg0, arg1, 0));
                o_19 = MEM(arg0,0x78);
                k_6 = func_080CD994(arg0, arg2, 0);
                a_6 = WORD(0x10);
                b_4 = WORD(0x14);
                fifth_4 = func_080CA524(recordA);
                func_080CAE4C(o_19, k_6, a_6, b_4, fifth_4);
            } else {
                BYTE(0x36) = func_0800DBF0(&WORD(4));
                id_2 = func_0800DB10(&BYTE(0x36));
                BYTE(0x37) = func_0800DBF0(&WORD(8));
                a_7 = id_2 == func_0800DB10(&BYTE(0x37));
                if (a_7 != 0) {
                    n_2 = 0x63 - func_0800DC28(&WORD(8));
                    if (n_2 > func_0800DC28(&WORD(4))) {
                        o_20 = MEM(arg0,0x100);
                        p_4 = func_0800FDF8(o_20, func_080CD994(arg0, arg2, 0));
                        func_0800DC3C(p_4, func_0800DC28(&WORD(4)));
                        o_21 = MEM(arg0,0x100);
                        p_5 = func_0800FDF8(o_21, func_080CD994(arg0, arg1, 0));
                        func_0800DBA8(&WORD(0x18));
                        TSCopy(p_5, &WORD(0x18));
                        a_8 = MEM(arg0,0x78);
                        k_7 = func_080CD994(arg0, arg2, 0);
                        o_22 = MEM(arg0,0x100);
                        func_080CB158(a_8, k_7, func_0800DC28(func_0800FDF8(o_22, func_080CD994(arg0, arg2, 0))));
                        o_23 = MEM(arg0,0x78);
                        func_080CB270(o_23, func_080CD994(arg0, arg1, 0));
                    } else {
                        o_24 = MEM(arg0,0x100);
                        func_0800DC3C(func_0800FDF8(o_24, func_080CD994(arg0, arg2, 0)), n_2);
                        o_25 = MEM(arg0,0x100);
                        func_0800DC6C(func_0800FDF8(o_25, func_080CD994(arg0, arg1, 0)), n_2);
                        a_9 = MEM(arg0,0x78);
                        k_8 = func_080CD994(arg0, arg1, 0);
                        o_26 = MEM(arg0,0x100);
                        func_080CB158(a_9, k_8, func_0800DC28(func_0800FDF8(o_26, func_080CD994(arg0, arg1, 0))));
                        a_10 = MEM(arg0,0x78);
                        k_9 = func_080CD994(arg0, arg2, 0);
                        o_27 = MEM(arg0,0x100);
                        func_080CB158(a_10, k_9, func_0800DC28(func_0800FDF8(o_27, func_080CD994(arg0, arg2, 0))));
                    }
                } else {
                    o_28 = MEM(arg0,0x100);
                    TSCopy(func_0800FDF8(o_28, func_080CD994(arg0, arg1, 0)), &WORD(8));
                    o_29 = MEM(arg0,0x100);
                    TSCopy(func_0800FDF8(o_29, func_080CD994(arg0, arg2, 0)), &WORD(4));
                    o_30 = MEM(arg0,0x78);
                    k_10 = func_080CD994(arg0, arg1, 0);
                    a_11 = WORD(0x2C);
                    b_5 = WORD(0x30);
                    fifth_5 = func_080CA524(recordE);
                    func_080CAE4C(o_30, k_10, a_11, b_5, fifth_5);
                    o_31 = MEM(arg0,0x78);
                    k_11 = func_080CD994(arg0, arg2, 0);
                    a_12 = WORD(0x10);
                    b_6 = WORD(0x14);
                    fifth_6 = func_080CA524(recordA);
                    func_080CAE4C(o_31, k_11, a_12, b_6, fifth_6);
                }
            }
        } else {
            targetIndex = func_080CD994(arg0, arg2, MEM(MEM(arg0,0x94),0xBC));
            o_32 = MEM(arg0,0x100);
            { u32 *d = &WORD(4); TSCopy(d, func_0800FDF8(o_32, func_080CD994(arg0, arg1, 0))); }
            { u32 *d = &WORD(8); TSCopy(d, func_0800B580(MEM(arg0,0x104), targetIndex)); }
            recordB = &WORD(0xC);
            o_33 = MEM(arg0,0x78);
            *(Triple *)recordB = *(Triple *)func_080CAAF8(o_33, func_080CD994(arg0, arg1, 0));
            recordC = &WORD(0x18);
            o_34 = MEM(arg0,0x7C);
            *(Triple *)recordC = *(Triple *)func_080CBF1C(o_34, func_080CD994(arg0, arg2, 0));
            if ((func_0800DC14(&WORD(4)) << 0x18) != 0 && (func_0800DC14(&WORD(8)) << 0x18) != 0) {
            } else if ((func_0800DC14(&WORD(4)) << 0x18) != 0) {
                o_35 = MEM(arg0,0x100);
                TSCopy(func_0800FDF8(o_35, func_080CD994(arg0, arg1, 0)), &WORD(8));
                p_6 = func_0800B580(MEM(arg0,0x104), targetIndex);
                func_0800DBA8(&WORD(0x24));
                TSCopy(p_6, &WORD(0x24));
                o_36 = MEM(arg0,0x7C);
                func_080CC5FC(o_36, func_080CD994(arg0, arg2, 0));
                o_37 = MEM(arg0,0x78);
                k_12 = func_080CD994(arg0, arg1, 0);
                a_13 = WORD(0x1C);
                b_7 = WORD(0x20);
                fifth_7 = func_080CA524(recordC);
                func_080CAE4C(o_37, k_12, a_13, b_7, fifth_7);
            } else if ((func_0800DC14(&WORD(8)) << 0x18) != 0) {
                TSCopy(func_0800B580(MEM(arg0,0x104), targetIndex), &WORD(4));
                o_38 = MEM(arg0,0x100);
                { i32 kk = func_080CD994(arg0, arg1, 0); func_0800FE04(&WORD(0x24), o_38, kk); }
                o_39 = MEM(arg0,0x78);
                func_080CB270(o_39, func_080CD994(arg0, arg1, 0));
                o_40 = MEM(arg0,0x7C);
                k_13 = func_080CD994(arg0, arg2, 0);
                a_14 = WORD(0x10);
                b_8 = WORD(0x14);
                fifth_8 = func_080CA524(recordB);
                func_080CC250(o_40, k_13, a_14, b_8, fifth_8);
            } else {
                BYTE(0x38) = func_0800DBF0(&WORD(4));
                id_3 = func_0800DB10(&BYTE(0x38));
                BYTE(0x39) = func_0800DBF0(&WORD(8));
                a_15 = id_3 == func_0800DB10(&BYTE(0x39));
                if (a_15 != 0) {
                    n_3 = 0x63 - func_0800DC28(&WORD(8));
                    if (n_3 > func_0800DC28(&WORD(4))) {
                        p_7 = func_0800B580(MEM(arg0,0x104), targetIndex);
                        func_0800DC3C(p_7, func_0800DC28(&WORD(4)));
                        o_41 = MEM(arg0,0x100);
                        p_8 = func_0800FDF8(o_41, func_080CD994(arg0, arg1, 0));
                        func_0800DBA8(&WORD(0x24));
                        TSCopy(p_8, &WORD(0x24));
                        o_42 = MEM(arg0,0x7C);
                        k_14 = func_080CD994(arg0, arg2, 0);
                        func_080CC558(o_42, k_14, func_0800DC28(func_0800B580(MEM(arg0,0x104), targetIndex)));
                        o_43 = MEM(arg0,0x78);
                        func_080CB270(o_43, func_080CD994(arg0, arg1, 0));
                    } else {
                        o_44 = MEM(arg0,0x100);
                        func_0800DC6C(func_0800FDF8(o_44, func_080CD994(arg0, arg1, 0)), n_3);
                        func_0800DC3C(func_0800B580(MEM(arg0,0x104), targetIndex), n_3);
                        a_16 = MEM(arg0,0x78);
                        k_15 = func_080CD994(arg0, arg1, 0);
                        o_45 = MEM(arg0,0x100);
                        func_080CB158(a_16, k_15, func_0800DC28(func_0800FDF8(o_45, func_080CD994(arg0, arg1, 0))));
                        o_46 = MEM(arg0,0x7C);
                        k_16 = func_080CD994(arg0, arg2, 0);
                        func_080CC558(o_46, k_16, func_0800DC28(func_0800B580(MEM(arg0,0x104), targetIndex)));
                    }
                } else {
                    o_47 = MEM(arg0,0x100);
                    TSCopy(func_0800FDF8(o_47, func_080CD994(arg0, arg1, 0)), &WORD(8));
                    TSCopy(func_0800B580(MEM(arg0,0x104), targetIndex), &WORD(4));
                    o_48 = MEM(arg0,0x78);
                    k_17 = func_080CD994(arg0, arg1, 0);
                    a_17 = WORD(0x1C);
                    b_9 = WORD(0x20);
                    fifth_9 = func_080CA524(recordC);
                    func_080CAE4C(o_48, k_17, a_17, b_9, fifth_9);
                    o_49 = MEM(arg0,0x7C);
                    k_18 = func_080CD994(arg0, arg2, 0);
                    a_18 = WORD(0x10);
                    b_10 = WORD(0x14);
                    fifth_10 = func_080CA524(recordB);
                    func_080CC250(o_49, k_18, a_18, b_10, fifth_10);
                }
            }
        }
    } else {
        sourcePage = arg0 + 0x90;
        sourceSlot = func_080CD994(arg0, arg1, func_080CE864(*sourcePage));
        if (arg2 <= 8) {
            storage = arg0 + 0x104;
            { u32 *d = &WORD(4); TSCopy(d, func_0800B580(*storage, sourceSlot)); }
            { u32 *d = &WORD(8); o_50 = MEM(arg0,0x100); TSCopy(d, func_0800FDF8(o_50, func_080CD994(arg0, arg2, 0))); }
            if ((func_0800DC14(&WORD(4)) << 0x18) != 0 && (func_0800DC14(&WORD(8)) << 0x18) != 0) {
            } else if ((func_0800DC14(&WORD(4)) << 0x18) != 0) {
                TSCopy(func_0800B580(*storage, sourceSlot), &WORD(8));
                o_51 = MEM(arg0,0x100);
                p_9 = func_0800FDF8(o_51, func_080CD994(arg0, arg2, 0));
                func_0800DBA8(&WORD(0xC));
                TSCopy(p_9, &WORD(0xC));
                t1_1 = func_0800DBF0(&WORD(8));
                o_52 = MEM(arg0,0x78);
                func_080CB270(o_52, func_080CD994(arg0, arg2, 0));
                o_53 = MEM(MEM(arg0,0x94),0xBC);
                if (o_53 == func_080CE864(*sourcePage)) {
                    BYTE(0x3A) = func_0800E530(MEM(arg0,0x8) + 0x1BD8, t1_1);
                    h_1 = func_0800DB40(&BYTE(0x3A));
                    a_19 = MEM(arg0,0x7C);
                    k_19 = func_080CD994(arg0, arg1, 0);
                    fifth_11 = func_0800DC28(&WORD(8));
                    func_080CBF38(a_19, k_19, 0x083ED9FC, h_1, fifth_11);
                }
            } else if ((func_0800DC14(&WORD(8)) << 0x18) != 0) {
                p_10 = func_0800B580(*storage, sourceSlot);
                func_0800DBA8(&WORD(0xC));
                TSCopy(p_10, &WORD(0xC));
                o_54 = MEM(arg0,0x100);
                TSCopy(func_0800FDF8(o_54, func_080CD994(arg0, arg2, 0)), &WORD(4));
                { u32 tt = func_0800DBF0(&WORD(4)); BYTE(0x3B) = func_0800E530(MEM(arg0,0x8) + 0x1BD8, tt); }
                h_2 = func_0800DB40(&BYTE(0x3B));
                a_20 = MEM(arg0,0x78);
                k_20 = func_080CD994(arg0, arg2, 0);
                fifth_12 = func_0800DC28(&WORD(4));
                func_080CAB14(a_20, k_20, 0x083ED9FC, h_2, fifth_12);
                o_55 = MEM(MEM(arg0,0x94),0xBC);
                if (o_55 == func_080CE864(*sourcePage)) {
                    o_56 = MEM(arg0,0x7C);
                    func_080CC5FC(o_56, func_080CD994(arg0, arg1, 0));
                }
            } else {
                BYTE(0x3C) = func_0800DBF0(&WORD(4));
                id_4 = func_0800DB10(&BYTE(0x3C));
                BYTE(0x3D) = func_0800DBF0(&WORD(8));
                a_21 = id_4 == func_0800DB10(&BYTE(0x3D));
                if (a_21 != 0) {
                    n_4 = 0x63 - func_0800DC28(&WORD(8));
                    if (n_4 > func_0800DC28(&WORD(4))) {
                        o_57 = MEM(arg0,0x100);
                        p_11 = func_0800FDF8(o_57, func_080CD994(arg0, arg2, 0));
                        func_0800DC3C(p_11, func_0800DC28(&WORD(4)));
                        p_12 = func_0800B580(*storage, sourceSlot);
                        func_0800DBA8(&WORD(0xC));
                        TSCopy(p_12, &WORD(0xC));
                        a_22 = MEM(arg0,0x78);
                        k_21 = func_080CD994(arg0, arg2, 0);
                        o_58 = MEM(arg0,0x100);
                        func_080CB158(a_22, k_21, func_0800DC28(func_0800FDF8(o_58, func_080CD994(arg0, arg2, 0))));
                        o_59 = MEM(MEM(arg0,0x94),0xBC);
                        if (o_59 == func_080CE864(*sourcePage)) {
                            o_60 = MEM(arg0,0x7C);
                            func_080CC5FC(o_60, func_080CD994(arg0, arg1, 0));
                        }
                    } else {
                        o_61 = MEM(arg0,0x100);
                        func_0800DC3C(func_0800FDF8(o_61, func_080CD994(arg0, arg2, 0)), n_4);
                        func_0800DC6C(func_0800B580(*storage, sourceSlot), n_4);
                        a_23 = MEM(arg0,0x78);
                        k_22 = func_080CD994(arg0, arg2, 0);
                        o_62 = MEM(arg0,0x100);
                        func_080CB158(a_23, k_22, func_0800DC28(func_0800FDF8(o_62, func_080CD994(arg0, arg2, 0))));
                        o_63 = MEM(MEM(arg0,0x94),0xBC);
                        if (o_63 == func_080CE864(*sourcePage)) {
                            o_64 = MEM(arg0,0x7C);
                            k_23 = func_080CD994(arg0, arg1, 0);
                            func_080CC558(o_64, k_23, func_0800DC28(func_0800B580(*storage, sourceSlot)));
                        }
                    }
                } else {
                    o_65 = MEM(arg0,0x100);
                    TSCopy(func_0800FDF8(o_65, func_080CD994(arg0, arg2, 0)), &WORD(4));
                    TSCopy(func_0800B580(*storage, sourceSlot), &WORD(8));
                    t1_2 = func_0800DBF0(&WORD(4));
                    t2_1 = func_0800DBF0(&WORD(8));
                    BYTE(0x3E) = func_0800E530(MEM(arg0,0x8) + 0x1BD8, t1_2);
                    h_3 = func_0800DB40(&BYTE(0x3E));
                    a_24 = MEM(arg0,0x78);
                    k_24 = func_080CD994(arg0, arg2, 0);
                    fifth_13 = func_0800DC28(&WORD(4));
                    func_080CAB14(a_24, k_24, 0x083ED9FC, h_3, fifth_13);
                    o_66 = MEM(MEM(arg0,0x94),0xBC);
                    if (o_66 == func_080CE864(*sourcePage)) {
                        BYTE(0x3F) = func_0800E530(MEM(arg0,0x8) + 0x1BD8, t2_1);
                        h_4 = func_0800DB40(&BYTE(0x3F));
                        a_25 = MEM(arg0,0x7C);
                        k_25 = func_080CD994(arg0, arg1, 0);
                        fifth_14 = func_0800DC28(&WORD(8));
                        func_080CBF38(a_25, k_25, 0x083ED9FC, h_4, fifth_14);
                    }
                }
            }
        } else {
            targetPage = arg0 + 0x94;
            idx2 = func_080CD994(arg0, arg2, MEM(*targetPage,0xBC));
            { u32 *d = &WORD(4); TSCopy(d, func_0800B580(MEM(arg0,0x104), sourceSlot)); }
            { u32 *d = &WORD(8); TSCopy(d, func_0800B580(MEM(arg0,0x104), idx2)); }
            if ((func_0800DC14(&WORD(4)) << 0x18) != 0 && (func_0800DC14(&WORD(8)) << 0x18) != 0) {
            } else if ((func_0800DC14(&WORD(4)) << 0x18) != 0) {
                TSCopy(func_0800B580(MEM(arg0,0x104), sourceSlot), &WORD(8));
                p_13 = func_0800B580(MEM(arg0,0x104), idx2);
                func_0800DBA8(&WORD(0xC));
                TSCopy(p_13, &WORD(0xC));
                t1_3 = func_0800DBF0(&WORD(8));
                o_67 = MEM(arg0,0x7C);
                func_080CC5FC(o_67, func_080CD994(arg0, arg2, 0));
                o_68 = MEM(*targetPage,0xBC);
                if (o_68 == func_080CE864(*sourcePage)) {
                    BYTE(0x40) = func_0800E530(MEM(arg0,0x8) + 0x1BD8, t1_3);
                    h_5 = func_0800DB40(&BYTE(0x40));
                    a_26 = MEM(arg0,0x7C);
                    k_26 = func_080CD994(arg0, arg1, 0);
                    fifth_15 = func_0800DC28(&WORD(8));
                    func_080CBF38(a_26, k_26, 0x083ED9FC, h_5, fifth_15);
                }
            } else if ((func_0800DC14(&WORD(8)) << 0x18) != 0) {
                TSCopy(func_0800B580(MEM(arg0,0x104), idx2), &WORD(4));
                p_14 = func_0800B580(MEM(arg0,0x104), sourceSlot);
                func_0800DBA8(&WORD(0xC));
                TSCopy(p_14, &WORD(0xC));
                { u32 tt = func_0800DBF0(&WORD(4)); BYTE(0x41) = func_0800E530(MEM(arg0,0x8) + 0x1BD8, tt); }
                h_6 = func_0800DB40(&BYTE(0x41));
                a_27 = MEM(arg0,0x7C);
                k_27 = func_080CD994(arg0, arg2, 0);
                fifth_16 = func_0800DC28(&WORD(4));
                func_080CBF38(a_27, k_27, 0x083ED9FC, h_6, fifth_16);
                o_69 = MEM(*targetPage,0xBC);
                if (o_69 == func_080CE864(*sourcePage)) {
                    o_70 = MEM(arg0,0x7C);
                    func_080CC5FC(o_70, func_080CD994(arg0, arg1, 0));
                }
            } else {
                BYTE(0x42) = func_0800DBF0(&WORD(4));
                id_5 = func_0800DB10(&BYTE(0x42));
                BYTE(0x43) = func_0800DBF0(&WORD(8));
                a_28 = id_5 == func_0800DB10(&BYTE(0x43));
                if (a_28 != 0) {
                    n_5 = 0x63 - func_0800DC28(&WORD(8));
                    if (n_5 > func_0800DC28(&WORD(4))) {
                        p_15 = func_0800B580(MEM(arg0,0x104), idx2);
                        func_0800DC3C(p_15, func_0800DC28(&WORD(4)));
                        p_16 = func_0800B580(MEM(arg0,0x104), sourceSlot);
                        func_0800DBA8(&WORD(0xC));
                        TSCopy(p_16, &WORD(0xC));
                        o_71 = MEM(arg0,0x7C);
                        k_28 = func_080CD994(arg0, arg2, 0);
                        func_080CC558(o_71, k_28, func_0800DC28(func_0800B580(MEM(arg0,0x104), idx2)));
                        o_72 = MEM(*targetPage,0xBC);
                        if (o_72 == func_080CE864(*sourcePage)) {
                            o_73 = MEM(arg0,0x7C);
                            func_080CC5FC(o_73, func_080CD994(arg0, arg1, 0));
                        }
                    } else {
                        func_0800DC3C(func_0800B580(MEM(arg0,0x104), idx2), n_5);
                        func_0800DC6C(func_0800B580(MEM(arg0,0x104), sourceSlot), n_5);
                        o_74 = MEM(arg0,0x7C);
                        k_29 = func_080CD994(arg0, arg2, 0);
                        func_080CC558(o_74, k_29, func_0800DC28(func_0800B580(MEM(arg0,0x104), idx2)));
                        o_75 = MEM(*targetPage,0xBC);
                        if (o_75 == func_080CE864(*sourcePage)) {
                            o_76 = MEM(arg0,0x7C);
                            k_30 = func_080CD994(arg0, arg1, 0);
                            func_080CC558(o_76, k_30, func_0800DC28(func_0800B580(MEM(arg0,0x104), sourceSlot)));
                        }
                    }
                } else {
                    TSCopy(func_0800B580(MEM(arg0,0x104), sourceSlot), &WORD(8));
                    TSCopy(func_0800B580(MEM(arg0,0x104), idx2), &WORD(4));
                    t1_4 = func_0800DBF0(&WORD(4));
                    t2_2 = func_0800DBF0(&WORD(8));
                    BYTE(0x44) = func_0800E530(MEM(arg0,0x8) + 0x1BD8, t1_4);
                    h_7 = func_0800DB40(&BYTE(0x44));
                    a_29 = MEM(arg0,0x7C);
                    k_31 = func_080CD994(arg0, arg2, 0);
                    fifth_17 = func_0800DC28(&WORD(4));
                    func_080CBF38(a_29, k_31, 0x083ED9FC, h_7, fifth_17);
                    o_77 = MEM(*targetPage,0xBC);
                    if (o_77 == func_080CE864(*sourcePage)) {
                        BYTE(0x45) = func_0800E530(MEM(arg0,0x8) + 0x1BD8, t2_2);
                        h_8 = func_0800DB40(&BYTE(0x45));
                        a_30 = MEM(arg0,0x7C);
                        k_32 = func_080CD994(arg0, arg1, 0);
                        fifth_18 = func_0800DC28(&WORD(8));
                        func_080CBF38(a_30, k_32, 0x083ED9FC, h_8, fifth_18);
                    }
                }
            }
        }
    }
    return result.b;
}
