#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct {i32 unk0,unk4,unk8;} Triple;
i32 func_0800BA80(i32, i32);
i32 func_0800DF34(u8 *);
u16 func_0800DF64(u8 *);
void func_0800DFF0(u32 *);
void func_0800E008(u32 *, u32, i32);
u32 func_0800E038(u32 *);
i32 func_0800E05C(u32 *);
u32 func_0800E070(u32 *);
void func_0800E084(i32, u32);
void func_0800E0B4(i32, i32);
void func_0800EFCC(u32 *);
void func_0800F020(u32 *, u32);
i32 func_0800F04C(u32 *);
i32 func_0800F07C(u32 *);
u32 func_0800F0C8(u32 *);
i32 func_0800F0FC(u32 *);
i32 func_0800F170();
i32 func_0800F1E4(i32);
void func_0800F274(u32 *, i32);
void func_0800F370(i32);
u32 *func_0800FCBC(i32, i32);
void func_08050B54(void *, i32, i32, i32);
u8 func_0808C510(void *, i32, i32);
Triple *func_080CAAF8(i32, i32);
void func_080CAB14(i32, i32, i32, u16, u32);
void func_080CAE4C(i32, i32, i32, i32, u32);
void func_080CB270(i32, i32);
void func_080CB8C4(i32);
void func_080CBF38(i32, i32, i32, u16, u32);
void func_080CC558(i32, i32, u32);
void func_080CC5FC(i32, i32);
i32 func_080CD994(void *, i32, i32);
i32 func_080CE864(i32);
extern u8 D_083ED9FC[];
void *func_080D314C(void *, const void *, u32);
#define MEM(p,n) (*(i32 *)((u8 *)(p)+(n)))
#define WORD(n) frame[((n)-4)/4]
#define BYTE(n) (((u8 *)frame)[(n)-4])

typedef struct { u8 v; } __attribute__((packed)) RetB;
typedef union { u32 w; RetB b; } ResU;
RetB func_0808CA04(u8 *arg0, i32 arg1, i32 arg2) {
    u32 frame[14];
    ResU result;
    u32 hx;
    i32 *held;
    i32 *pageSlot;
    i32 idx;
    i32 *storage;
    i32 p_1;
    i32 o_1;
    i32 k_1;
    i32 id_1;
    i32 ne_1;
    i32 o_2;
    i32 k_2;
    Triple *recordA;
    i32 o_3;
    Triple *recordE;
    i32 o_4;
    i32 *items;
    i32 o_5;
    u32 *recB;
    i32 o_6;
    i32 o_7;
    i32 o_8;
    u32 *p_2;
    i32 o_9;
    i32 k_3;
    i32 o_10;
    i32 o_11;
    u32 *p_3;
    i32 o_12;
    i32 o_13;
    i32 o_14;
    i32 o_15;
    i32 o_16;
    i32 k_4;
    i32 o_17;
    i32 k_5;
    i32 *items2;
    i32 o_18;
    i32 idx2;
    i32 *storage2;
    i32 o_19;
    u32 *p_4;
    i32 o_20;
    i32 k_6;
    i32 o_21;
    i32 o_22;
    i32 k_7;
    i32 p_5;
    i32 o_23;
    u32 *p_6;
    i32 o_24;
    i32 o_25;
    i32 k_8;
    i32 id_2;
    i32 id_3;
    u32 n_1;
    i32 p_7;
    i32 o_26;
    u32 *p_8;
    i32 o_27;
    i32 k_9;
    i32 o_28;
    i32 k_10;
    i32 *storage3;
    i32 o_29;
    u32 *p_9;
    i32 o_30;
    i32 o_31;
    i32 k_11;
    i32 sourceSlot;
    i32 *sourcePage;
    i32 *storage4;
    i32 *items3;
    i32 o_32;
    i32 o_33;
    u32 *p_10;
    i32 o_34;
    i32 k_12;
    i32 o_35;
    i32 o_36;
    i32 k_13;
    i32 o_37;
    u32 *p_11;
    i32 p_12;
    i32 o_38;
    i32 o_39;
    i32 k_14;
    
    
    i32 id_4;
    i32 id_5;
    u32 n_2;
    i32 p_13;
    i32 o_40;
    u32 *p_14;
    i32 o_41;
    i32 k_15;
    i32 o_42;
    i32 k_16;
    i32 *targetPage;
    i32 *sourcePage2;
    i32 idx3;
    i32 *storage5;
    u32 *recC;
    i32 p_15;
    i32 o_43;
    i32 o_44;
    i32 k_17;
    u16 h_1;
    i32 p_16;
    i32 o_45;
    i32 k_18;
    u16 h_2;
    i32 o_46;
    i32 id_6;
    i32 a_1;
    u32 n_3;
    i32 p_17;
    i32 p_18;
    i32 o_47;
    i32 k_19;
    i32 o_48;
    i32 p_19;
    i32 p_20;
    i32 o_49;
    i32 k_20;
    i32 o_50;
    i32 k_21;
    i32 o_51;
    i32 k_22;
    u16 h_3;
    i32 o_52;
    i32 k_23;
    u16 h_4;

    result.w = 1;
    if (arg2 == 0) {
        result.w = func_0808C510(arg0, arg1, func_080CE864(MEM(arg0,0x90)));
    } else if (arg1 == 0) {
        if (arg2 <= 8) {
            func_0808C510(arg0, arg2, 0);
        } else {
            held = (i32 *)(arg0 + 0xFC);
            if ((func_0800F170(*held) << 0x18) != 0) {
                func_0808C510(arg0, arg2, MEM(MEM(arg0,0x94),0xBC));
            } else if (func_0800F1E4(*held) != 1) {
                result.w = 0;
            } else {
                func_0800F274(&WORD(4), *held);
                { u8 t = func_0800F0C8(&WORD(4)); hx = (u32)&BYTE(0x2C); *(u8 *)hx = t; }
                pageSlot = (i32 *)(arg0 + 0x94);
                idx = func_080CD994(arg0, arg2, MEM(*pageSlot,0xBC));
                func_080D314C(&WORD(8), (void *)func_0800BA80(MEM(arg0,0x104), idx), 2);
                if ((func_0800E05C(&WORD(8)) << 0x18) != 0) {
                    hx = 0;
                    if ((func_0800F0FC(&WORD(4)) << 0x18) == 0) {
                        func_0800F370(*held);
                        p_1 = func_0800BA80(MEM(arg0,0x104), idx);
                        func_0800E008(&WORD(0xC), func_0800F0C8(&WORD(4)), 1);
                        func_080D314C((void *)p_1, &WORD(0xC), 2);
                        func_080CB8C4(MEM(arg0,0x78));
                        o_1 = MEM(arg0,0x7C);
                        k_1 = func_080CD994(arg0, arg2, 0);
                        func_080CBF38(o_1, k_1, 0x083ED9FC, func_0800DF64(&BYTE(0x2C)), result.w);
                    } else {
                        func_08050B54(arg0 + 0x80, 0x080FFA54, 0, 0);
                        MEM(arg0,0x108) = result.w;
                        result.w = 0;
                    }
                } else {
                    id_1 = func_0800DF34((u8 *)hx);
                    BYTE(0x2D) = func_0800E038(&WORD(8));
                    ne_1 = id_1 != func_0800DF34(&BYTE(0x2D));
                    if (ne_1) {
                        if (func_0800E070(&WORD(8)) == 1) {
                            result.w = func_0808C510(arg0, arg2, MEM(*pageSlot,0xBC));
                        } else {
                            result.w = 0;
                        }
                    } else if (func_0800E070(&WORD(8)) == 0x63) {
                        result.w = 0;
                    } else if ((func_0800F0FC(&WORD(4)) << 0x18) == 0) {
                        func_0800F370(*held);
                        func_0800E084(func_0800BA80(MEM(arg0,0x104), idx), 1);
                        func_080CB8C4(MEM(arg0,0x78));
                        o_2 = MEM(arg0,0x7C);
                        k_2 = func_080CD994(arg0, arg2, 0);
                        func_080CC558(o_2, k_2, func_0800E070((u32 *)func_0800BA80(MEM(arg0,0x104), idx)));
                    } else {
                        func_08050B54(arg0 + 0x80, 0x080FFA54, 0, 0);
                        MEM(arg0,0x108) = result.w;
                        result.w = 0;
                    }
                }
            }
        }
    } else if (arg1 <= 8) {
        if (arg2 <= 8) {
            recordA = (Triple *)&WORD(0x10);
            o_3 = MEM(arg0,0x78);
            *recordA = *func_080CAAF8(o_3, func_080CD994(arg0, arg1, 0));
            recordE = (Triple *)&WORD(0x1C);
            o_4 = MEM(arg0,0x78);
            *recordE = *func_080CAAF8(o_4, func_080CD994(arg0, arg2, 0));
            items = (i32 *)(arg0 + 0x100);
            o_5 = *items;
            WORD(4) = *func_0800FCBC(o_5, func_080CD994(arg0, arg1, 0));
            recB = &WORD(8);
            o_6 = *items;
            *recB = *func_0800FCBC(o_6, func_080CD994(arg0, arg2, 0));
            if ((func_0800F04C(&WORD(4)) << 0x18) != 0 && (func_0800F04C(recB) << 0x18) != 0) {
            } else if ((func_0800F04C(&WORD(4)) << 0x18) != 0) {
                o_7 = *items;
                *func_0800FCBC(o_7, func_080CD994(arg0, arg1, 0)) = WORD(8);
                o_8 = *items;
                p_2 = func_0800FCBC(o_8, func_080CD994(arg0, arg2, 0));
                func_0800EFCC(&WORD(0x28));
                *p_2 = WORD(0x28);
                o_9 = MEM(arg0,0x78);
                k_3 = func_080CD994(arg0, arg1, 0);
                func_080CAE4C(o_9, k_3, WORD(0x20), WORD(0x24), result.w);
                o_10 = MEM(arg0,0x78);
                func_080CB270(o_10, func_080CD994(arg0, arg2, 0));
            } else {
                if ((func_0800F04C(recB) << 0x18) != 0) {
                    o_11 = *items;
                    p_3 = func_0800FCBC(o_11, func_080CD994(arg0, arg1, 0));
                    func_0800EFCC(&WORD(0x28));
                    *p_3 = WORD(0x28);
                    o_12 = *items;
                    *func_0800FCBC(o_12, func_080CD994(arg0, arg2, 0)) = WORD(4);
                    o_13 = MEM(arg0,0x78);
                    func_080CB270(o_13, func_080CD994(arg0, arg1, 0));
                } else {
                    o_14 = *items;
                    *func_0800FCBC(o_14, func_080CD994(arg0, arg1, 0)) = WORD(8);
                    o_15 = *items;
                    *func_0800FCBC(o_15, func_080CD994(arg0, arg2, 0)) = WORD(4);
                    o_16 = MEM(arg0,0x78);
                    k_4 = func_080CD994(arg0, arg1, 0);
                    func_080CAE4C(o_16, k_4, WORD(0x20), WORD(0x24), result.w);
                }
                o_17 = MEM(arg0,0x78);
                k_5 = func_080CD994(arg0, arg2, 0);
                func_080CAE4C(o_17, k_5, WORD(0x14), WORD(0x18), result.w);
            }
        } else {
            items2 = (i32 *)(arg0 + 0x100);
            o_18 = *items2;
            WORD(4) = *func_0800FCBC(o_18, func_080CD994(arg0, arg1, 0));
            idx2 = func_080CD994(arg0, arg2, MEM(MEM(arg0,0x94),0xBC));
            func_080D314C(&WORD(8), (void *)func_0800BA80(MEM(arg0,0x104), idx2), 2);
            if ((func_0800F04C(&WORD(4)) << 0x18) != 0) {
                if ((func_0800E05C(&WORD(8)) << 0x18) == 0) {
                    BYTE(0x2E) = func_0800E038(&WORD(8));
                    o_19 = *items2;
                    p_4 = func_0800FCBC(o_19, func_080CD994(arg0, arg1, 0));
                    func_0800F020(&WORD(0xC), BYTE(0x2E));
                    *p_4 = WORD(0xC);
                    func_0800E0B4(func_0800BA80(MEM(arg0,0x104), idx2), 1);
                    o_20 = MEM(arg0,0x78);
                    k_6 = func_080CD994(arg0, arg1, 0);
                    func_080CAB14(o_20, k_6, 0x083ED9FC, func_0800DF64(&BYTE(0x2E)), result.w);
                    if ((func_0800E05C((u32 *)func_0800BA80(MEM(arg0,0x104), idx2)) << 0x18) != 0) {
                        o_21 = MEM(arg0,0x7C);
                        func_080CC5FC(o_21, func_080CD994(arg0, arg2, 0));
                    } else {
                        o_22 = MEM(arg0,0x7C);
                        k_7 = func_080CD994(arg0, arg2, 0);
                        func_080CC558(o_22, k_7, func_0800E070((u32 *)func_0800BA80(MEM(arg0,0x104), idx2)));
                    }
                }
            } else if ((func_0800E05C(&WORD(8)) << 0x18) != 0) {
                if (func_0800F07C(&WORD(4)) != 1) {
                    result.w = 0;
                } else if ((func_0800F0FC(&WORD(4)) << 0x18) != 0) {
                    func_08050B54(arg0 + 0x80, 0x080FFA54, 0, 0);
                    MEM(arg0,0x108) = result.w;
                    result.w = 0;
                } else {
                    BYTE(0x2F) = func_0800F0C8(&WORD(4));
                    p_5 = func_0800BA80(MEM(arg0,0x104), idx2);
                    func_0800E008(&WORD(0xC), BYTE(0x2F), 1);
                    func_080D314C((void *)p_5, &WORD(0xC), 2);
                    o_23 = *items2;
                    p_6 = func_0800FCBC(o_23, func_080CD994(arg0, arg1, 0));
                    func_0800EFCC(&WORD(0xC));
                    *p_6 = WORD(0xC);
                    o_24 = MEM(arg0,0x78);
                    func_080CB270(o_24, func_080CD994(arg0, arg1, 0));
                    o_25 = MEM(arg0,0x7C);
                    k_8 = func_080CD994(arg0, arg2, 0);
                    func_080CBF38(o_25, k_8, 0x083ED9FC, func_0800DF64(&BYTE(0x2F)), result.w);
                }
            } else if (func_0800F07C(&WORD(4)) != 1) {
                result.w = 0;
            } else {
                BYTE(0x30) = func_0800F0C8(&WORD(4));
                BYTE(0x31) = func_0800E038(&WORD(8));
                id_2 = func_0800DF34(&BYTE(0x30));
                if (id_2 != func_0800DF34(&BYTE(0x31)) && func_0800E070(&WORD(8)) != 1) {
                    result.w = 0;
                } else if ((id_3 = func_0800DF34(&BYTE(0x30)), id_3 != func_0800DF34(&BYTE(0x31)))
                           && (n_1 = func_0800E070(&WORD(8))) == 1) {
                    if ((func_0800F0FC(&WORD(4)) << 0x18) != 0) {
                        func_08050B54(arg0 + 0x80, 0x080FFA54, 0, 0);
                        MEM(arg0,0x108) = n_1;
                        result.w = 0;
                    } else {
                        p_7 = func_0800BA80(MEM(arg0,0x104), idx2);
                        func_0800E008(&WORD(0xC), BYTE(0x30), 1);
                        func_080D314C((void *)p_7, &WORD(0xC), 2);
                        o_26 = MEM(arg0,0x100);
                        p_8 = func_0800FCBC(o_26, func_080CD994(arg0, arg1, 0));
                        func_0800F020(&WORD(0xC), BYTE(0x31));
                        *p_8 = WORD(0xC);
                        o_27 = MEM(arg0,0x78);
                        k_9 = func_080CD994(arg0, arg1, 0);
                        func_080CAB14(o_27, k_9, 0x083ED9FC, func_0800DF64(&BYTE(0x31)), n_1);
                        o_28 = MEM(arg0,0x7C);
                        k_10 = func_080CD994(arg0, arg2, 0);
                        func_080CBF38(o_28, k_10, 0x083ED9FC, func_0800DF64(&BYTE(0x30)), n_1);
                    }
                } else if (func_0800E070(&WORD(8)) == 0x63) {
                    result.w = 0;
                } else if ((func_0800F0FC(&WORD(4)) << 0x18) != 0) {
                    func_08050B54(arg0 + 0x80, 0x080FFA54, 0, 0);
                    MEM(arg0,0x108) = 1;
                    result.w = 0;
                } else {
                    storage3 = (i32 *)(arg0 + 0x104);
                    func_0800E084(func_0800BA80(*storage3, idx2), 1);
                    o_29 = MEM(arg0,0x100);
                    p_9 = func_0800FCBC(o_29, func_080CD994(arg0, arg1, 0));
                    func_0800EFCC(&WORD(0xC));
                    *p_9 = WORD(0xC);
                    o_30 = MEM(arg0,0x78);
                    func_080CB270(o_30, func_080CD994(arg0, arg1, 0));
                    o_31 = MEM(arg0,0x7C);
                    k_11 = func_080CD994(arg0, arg2, 0);
                    func_080CC558(o_31, k_11, func_0800E070((u32 *)func_0800BA80(*storage3, idx2)));
                }
            }
        }
    } else {
        sourcePage = (i32 *)(arg0 + 0x90);
        sourceSlot = func_080CD994(arg0, arg1, func_080CE864(*sourcePage));
        sourcePage2 = sourcePage;
        if (arg2 <= 8) {
            storage4 = (i32 *)(arg0 + 0x104);
            { u32 *d = &WORD(4); func_080D314C(d, (void *)func_0800BA80(*storage4, sourceSlot), 2); }
            items3 = (i32 *)(arg0 + 0x100);
            o_32 = *items3;
            { u32 *d = &WORD(8); *d = *func_0800FCBC(o_32, func_080CD994(arg0, arg2, 0)); }
            if ((func_0800E05C(&WORD(4)) << 0x18) != 0 && (func_0800F04C(&WORD(8)) << 0x18) != 0) {
            } else if ((func_0800F04C(&WORD(8)) << 0x18) != 0) {
                o_33 = *items3;
                p_10 = func_0800FCBC(o_33, func_080CD994(arg0, arg2, 0));
                func_0800F020(&WORD(0xC), func_0800E038(&WORD(4)));
                *p_10 = WORD(0xC);
                func_0800E0B4(func_0800BA80(*storage4, sourceSlot), 1);
                o_34 = MEM(arg0,0x78);
                k_12 = func_080CD994(arg0, arg2, 0);
                BYTE(0x32) = func_0800E038(&WORD(4));
                func_080CAB14(o_34, k_12, 0x083ED9FC, func_0800DF64(&BYTE(0x32)), result.w);
                if (func_080CE864(*sourcePage) == MEM(MEM(arg0,0x94),0xBC)) {
                    if ((func_0800E05C((u32 *)func_0800BA80(*storage4, sourceSlot)) << 0x18) != 0) {
                        o_35 = MEM(arg0,0x7C);
                        func_080CC5FC(o_35, func_080CD994(arg0, arg1, 0));
                    } else {
                        o_36 = MEM(arg0,0x7C);
                        k_13 = func_080CD994(arg0, arg1, 0);
                        func_080CC558(o_36, k_13, func_0800E070((u32 *)func_0800BA80(*storage4, sourceSlot)));
                    }
                }
            } else if ((func_0800E05C(&WORD(4)) << 0x18) != 0) {
                if (func_0800F07C(&WORD(8)) == 1) { if ((func_0800F0FC(&WORD(8)) << 0x18) != 0) {
                    func_08050B54(arg0 + 0x80, 0x080FFA54, 0, 0);
                    MEM(arg0,0x108) = result.w;
                    result.w = 0;
                } else {
                    o_37 = *items3;
                    p_11 = func_0800FCBC(o_37, func_080CD994(arg0, arg2, 0));
                    func_0800EFCC(&WORD(0xC));
                    *p_11 = WORD(0xC);
                    p_12 = func_0800BA80(*storage4, sourceSlot);
                    func_0800E008(&WORD(0xC), func_0800F0C8(&WORD(8)), 1);
                    func_080D314C((void *)p_12, &WORD(0xC), 2);
                    o_38 = MEM(arg0,0x78);
                    func_080CB270(o_38, func_080CD994(arg0, arg2, 0));
                    if (func_080CE864(*sourcePage) == MEM(MEM(arg0,0x94),0xBC)) {
                        o_39 = MEM(arg0,0x7C);
                        k_14 = func_080CD994(arg0, arg1, 0);
                        BYTE(0x33) = func_0800F0C8(&WORD(8));
                        func_080CBF38(o_39, k_14, 0x083ED9FC, func_0800DF64(&BYTE(0x33)), result.w);
                    }
                } } else {
                    result.w = 0;
                }
            } else if (func_0800F07C(&WORD(8)) != 1) {
                result.w = 0;
            } else {
                                BYTE(0x35) = func_0800F0C8(&WORD(8));
                                BYTE(0x34) = func_0800E038(&WORD(4));
                id_4 = func_0800DF34(&BYTE(0x34));
                if (id_4 != func_0800DF34(&BYTE(0x35)) && func_0800E070(&WORD(4)) != 1) {
                    result.w = 0;
                } else if ((id_5 = func_0800DF34(&BYTE(0x34)), id_5 != func_0800DF34(&BYTE(0x35)))
                           && (n_2 = func_0800E070(&WORD(4))) == 1) {
                    if ((func_0800F0FC(&WORD(8)) << 0x18) != 0) {
                        func_08050B54(arg0 + 0x80, 0x080FFA54, 0, 0);
                        MEM(arg0,0x108) = n_2;
                        result.w = 0;
                    } else {
                        p_13 = func_0800BA80(MEM(arg0,0x104), sourceSlot);
                        func_0800E008(&WORD(0xC), BYTE(0x35), 1);
                        func_080D314C((void *)p_13, &WORD(0xC), 2);
                        o_40 = MEM(arg0,0x100);
                        p_14 = func_0800FCBC(o_40, func_080CD994(arg0, arg2, 0));
                        func_0800F020(&WORD(0xC), BYTE(0x34));
                        *p_14 = WORD(0xC);
                        o_41 = MEM(arg0,0x78);
                        k_15 = func_080CD994(arg0, arg2, 0);
                        func_080CAB14(o_41, k_15, (i32)D_083ED9FC, func_0800DF64(&BYTE(0x34)), n_2);
                        if (func_080CE864(*sourcePage2) == MEM(MEM(arg0,0x94),0xBC)) {
                            o_42 = MEM(arg0,0x7C);
                            k_16 = func_080CD994(arg0, arg1, 0);
                            func_080CBF38(o_42, k_16, (i32)D_083ED9FC, func_0800DF64(&BYTE(0x35)), n_2);
                        }
                    }
                }
            }
        } else {
            targetPage = (i32 *)(arg0 + 0x94);
            idx3 = func_080CD994(arg0, arg2, MEM(*targetPage,0xBC));
            storage5 = (i32 *)(arg0 + 0x104);
            func_080D314C(&WORD(4), (void *)func_0800BA80(*storage5, sourceSlot), 2);
            recC = &WORD(8);
            func_080D314C(recC, (void *)func_0800BA80(*storage5, idx3), 2);
            if ((func_0800E05C(&WORD(4)) << 0x18) != 0 && (func_0800E05C(recC) << 0x18) != 0) {
            } else if ((func_0800E05C(&WORD(4)) << 0x18) != 0) {
                func_080D314C((void *)func_0800BA80(*storage5, sourceSlot), recC, 2);
                p_15 = func_0800BA80(*storage5, idx3);
                func_0800DFF0(&WORD(0xC));
                func_080D314C((void *)p_15, &WORD(0xC), 2);
                o_43 = MEM(arg0,0x7C);
                func_080CC5FC(o_43, func_080CD994(arg0, arg2, 0));
                if (func_080CE864(*sourcePage) == MEM(*targetPage,0xBC)) {
                    o_44 = MEM(arg0,0x7C);
                    k_17 = func_080CD994(arg0, arg1, 0);
                    BYTE(0x36) = func_0800E038(recC);
                    h_1 = func_0800DF64(&BYTE(0x36));
                    func_080CBF38(o_44, k_17, 0x083ED9FC, h_1, func_0800E070(recC));
                }
            } else if ((func_0800E05C(recC) << 0x18) != 0) {
                p_16 = func_0800BA80(*storage5, sourceSlot);
                func_0800DFF0(&WORD(0xC));
                func_080D314C((void *)p_16, &WORD(0xC), 2);
                func_080D314C((void *)func_0800BA80(*storage5, idx3), &WORD(4), 2);
                o_45 = MEM(arg0,0x7C);
                k_18 = func_080CD994(arg0, arg2, 0);
                BYTE(0x37) = func_0800E038(&WORD(4));
                h_2 = func_0800DF64(&BYTE(0x37));
                func_080CBF38(o_45, k_18, 0x083ED9FC, h_2, func_0800E070(&WORD(4)));
                if (func_080CE864(*sourcePage) == MEM(*targetPage,0xBC)) {
                    o_46 = MEM(arg0,0x7C);
                    func_080CC5FC(o_46, func_080CD994(arg0, arg1, 0));
                }
            } else {
                BYTE(0x38) = func_0800E038(&WORD(4));
                id_6 = func_0800DF34(&BYTE(0x38));
                BYTE(0x39) = func_0800E038(recC);
                a_1 = id_6 == func_0800DF34(&BYTE(0x39));
                if (a_1 != 0) {
                    n_3 = 0x63 - func_0800E070(recC);
                    if (n_3 >= func_0800E070(&WORD(4))) {
                        p_17 = func_0800BA80(*storage5, sourceSlot);
                        func_0800DFF0(&WORD(0xC));
                        func_080D314C((void *)p_17, &WORD(0xC), 2);
                        p_18 = func_0800BA80(*storage5, idx3);
                        func_0800E084(p_18, func_0800E070(&WORD(4)));
                        o_47 = MEM(arg0,0x7C);
                        k_19 = func_080CD994(arg0, arg2, 0);
                        func_080CC558(o_47, k_19, func_0800E070((u32 *)func_0800BA80(*storage5, idx3)));
                        if (func_080CE864(*sourcePage) == MEM(*targetPage,0xBC)) {
                            o_48 = MEM(arg0,0x7C);
                            func_080CC5FC(o_48, func_080CD994(arg0, arg1, 0));
                        }
                    } else {
                        p_19 = func_0800BA80(*storage5, sourceSlot);
                        func_0800E0B4(p_19, 0x63 - func_0800E070(recC));
                        p_20 = func_0800BA80(*storage5, idx3);
                        func_0800E084(p_20, 0x63 - func_0800E070(recC));
                        o_49 = MEM(arg0,0x7C);
                        k_20 = func_080CD994(arg0, arg2, 0);
                        func_080CC558(o_49, k_20, func_0800E070((u32 *)func_0800BA80(*storage5, idx3)));
                        if (func_080CE864(*sourcePage) == MEM(*targetPage,0xBC)) {
                            o_50 = MEM(arg0,0x7C);
                            k_21 = func_080CD994(arg0, arg1, 0);
                            func_080CC558(o_50, k_21, func_0800E070((u32 *)func_0800BA80(*storage5, sourceSlot)));
                        }
                    }
                } else {
                    func_080D314C((void *)func_0800BA80(*storage5, sourceSlot), recC, 2);
                    func_080D314C((void *)func_0800BA80(*storage5, idx3), &WORD(4), 2);
                    o_51 = MEM(arg0,0x7C);
                    k_22 = func_080CD994(arg0, arg2, 0);
                    BYTE(0x3A) = func_0800E038(&WORD(4));
                    h_3 = func_0800DF64(&BYTE(0x3A));
                    func_080CBF38(o_51, k_22, 0x083ED9FC, h_3, func_0800E070(&WORD(4)));
                    if (func_080CE864(*sourcePage) == MEM(*targetPage,0xBC)) {
                        o_52 = MEM(arg0,0x7C);
                        k_23 = func_080CD994(arg0, arg1, 0);
                        BYTE(0x3B) = func_0800E038(recC);
                        h_4 = func_0800DF64(&BYTE(0x3B));
                        func_080CBF38(o_52, k_23, 0x083ED9FC, h_4, func_0800E070(recC));
                    }
                }
            }
        }
    }
    return result.b;
}
