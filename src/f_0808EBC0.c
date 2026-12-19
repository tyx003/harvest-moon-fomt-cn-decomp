#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct { i32 a, b, c; } RecF;

i32 func_0800E530(i32, i32);
void *func_0800B580(void *, i32);
i32 func_0800DB10(void *);
i32 func_0800DB40(void *);
void func_0800DBA8(void *);
u32 func_0800DBF0(void *);
i32 func_0800DC14(void *);
u32 func_0800DC28(void *);
void func_0800DC3C(void *, u32);
void func_0800DC6C(void *, u32);
void *func_0800FDF8(void *, i32);
void func_0800FE04(void *, void *, i32);
void func_08050B54(void *, u32, i32, i32);
i32 func_080CA524(RecF *);
RecF *func_080CAAF8(void *, i32);
RecF *func_080CAB0C(void *);
void func_080CAE4C(void *, i32, i32, i32, i32);
void func_080CB158(void *, i32, i32);
void func_080CB1EC(void *, i32);
void func_080CB270(void *, i32);
void func_080CB300(void *, u32, i32, i32);
void func_080CB5E4(void *, i32, i32, i32);
void func_080CB8C4(void *);
void func_080CBF38(void *, i32, u32, i32, i32);
void func_080CC558(void *, i32, i32);
void func_080CC5FC(void *, i32);
i32 func_080CD994(void *, i32, i32);
i32 func_080CD9D4(void *, u32);
i32 func_080CE864(void *);
extern u32 D_08118CF0;
void *func_080D314C(void *, const void *, u32);

static inline i32 transfer_empty(RecF *p) { i32 e = 0; if (!p->b || !p->c) e = 1; return e; }
static inline i32 HeldEmpty(u8 *p, void ***out) { void **q; i32 r; q = (void **)(p + 252); r = (u32)func_0800DC14(*q) << 24; *out = q; return r; }
static inline i32 equal_int(i32 a, i32 b) { i32 r = 0; if (a == b) r = 1; return r; }
typedef struct {
    RecF cur; u32 out; RecF selected; u32 stack, other, out2;
    u8 id1, id2, id3, id4, id5, id6, id7, id8;
} FrameF;
#define EMPTY(x) ((u32)func_0800DC14(x) << 24)
#define PTR(off) (*(void **)(p + (off)))
#define INDEX(s) func_080CD994(p, s, 0)
#define ACTIVE() (*(i32 *)(*(u8 **)(p + 0x94) + 0xBC))
typedef struct { u8 v; } __attribute__((packed)) RetB;
typedef union { u32 w; RetB b; } ResU;

RetB func_0808EBC0(u8 *p, i32 index, i32 page) {
    FrameF f;
    u32 result;
    RecF *selected;
    void **held; void **heldB;
    void **items;
    void **ruck;
    i32 pos;

    result = 1;
    if (index == 0) {
    } else if (index <= 8) {
        if (HeldEmpty(p, &held)) {
            f.cur = *func_080CAAF8(PTR(120), INDEX(index));
            if (!transfer_empty(&f.cur)) {
                func_080CB5E4(PTR(120), f.cur.b, f.cur.c, func_080CA524(&f.cur));
                func_080CB270(PTR(120), INDEX(index));
                { u32 *o = &f.out; void *it = PTR(256); func_0800FE04(o, it, INDEX(index));
                  func_080D314C(*held, o, 2); }
            }
        } else {
            f.cur = *func_080CAB0C(PTR(120));
            { RecF *selTmp; i32 chk; selTmp = &f.selected;
            *selTmp = *func_080CAAF8(PTR(120), INDEX(index));
            { u32 *st = &f.stack; func_080D314C(st, *held, 2);
            chk = (u32)func_080CD9D4(p, func_0800DBF0(st)) << 24; selected = selTmp;
            if (chk) {
                func_08050B54(p + 128, D_08118CF0, 0, 0);
                *(i32 *)(p + 264) = result;
                result = 0;
            } else { i32 e; e = 0; if (!f.selected.b || !f.selected.c) e = 1; if (!e) {
                i32 type; u32 *ot = &f.other; u32 *st2; items = (void **)(p + 256);
                func_080D314C(ot, func_0800FDF8(*items, INDEX(index)), 2);
                st2 = &f.stack;
                f.id1 = func_0800DBF0(st2); type = func_0800DB10(&f.id1);
                f.id2 = func_0800DBF0(ot);
                if (equal_int(type, func_0800DB10(&f.id2))) {
                    u32 space;
                    space = 99 - func_0800DC28(st2);
                    if (space >= func_0800DC28(ot)) {
                        func_0800DC3C(*held, func_0800DC28(ot));
                        { void *it = *items; i32 at = INDEX(index); func_0800FE04(&f.out2, it, at); }
                        func_080CB1EC(PTR(120), func_0800DC28(*held));
                        func_080CB270(PTR(120), INDEX(index));
                    } else {
                        func_0800DC3C(*held, space);
                        func_0800DC6C(func_0800FDF8(*items, INDEX(index)), space);
                        func_080CB1EC(PTR(120), func_0800DC28(*held));
                        { void *manager; i32 at; manager = PTR(120); at = INDEX(index); func_080CB158(manager, at, func_0800DC28(func_0800FDF8(*items, INDEX(index)))); }
                    }
                } else {
                    func_080CB5E4(PTR(120), f.selected.b, f.selected.c, func_080CA524(selected));
                    { void *manager; i32 at, b, c; manager = PTR(120); at = INDEX(index); b = f.cur.b; c = f.cur.c; func_080CAE4C(manager, at, b, c, func_080CA524(&f.cur)); }
                    { void *hv = *held; void *it = *items; i32 at = INDEX(index); u32 *o = &f.out2; func_0800FE04(o, it, at); func_080D314C(hv, o, 2); }
                    func_080D314C(func_0800FDF8(*items, INDEX(index)), &f.stack, 2);
                }
            } else {
                void **h;
                func_080CB8C4(PTR(120));
                { void *manager; i32 at, b, c; manager = PTR(120); at = INDEX(index); b = f.cur.b; c = f.cur.c; func_080CAE4C(manager, at, b, c, func_080CA524(&f.cur)); }
                h = held;
                func_080D314C(func_0800FDF8(PTR(256), INDEX(index)), *h, 2);
                { void *hv = *h; u32 *ot = &f.other; func_0800DBA8(ot); func_080D314C(hv, ot, 2); }
            } } }
            }
        }
    } else {
        pos = func_080CD994(p, index, page);
        ruck = (void **)(p + 260);
        func_080D314C(&f.cur, func_0800B580(*ruck, pos), 2);
        heldB = (void **)(p + 252);
        if (EMPTY(*heldB)) {
            i32 tool;
            if (EMPTY(&f.cur)) goto done;
            tool = func_0800DBF0(&f.cur);
            func_080D314C(*heldB, &f.cur, 2);
            { void *slot = func_0800B580(*ruck, pos); i32 *o = &f.cur.b; func_0800DBA8(o); func_080D314C(slot, o, 2); }
            f.id3 = func_0800E530(*(i32 *)(p + 8) + 0x1BD8, tool);
            { i32 id = (u16)func_0800DB40(&f.id3); void *manager = PTR(120); func_080CB300(manager, 0x083ED9FC, id, func_0800DC28(&f.cur)); }
            if (ACTIVE() != page) goto done;
            goto clear;
        }
        if ((u32)func_080CD9D4(p, func_0800DBF0(*heldB)) << 24) {
            func_08050B54(p + 128, D_08118CF0, 0, 0);
            *(i32 *)(p + 264) = result;
            result = 0;
            goto done;
        }
        if (EMPTY(&f.cur)) goto swap;
        {
        i32 type;
        f.id4 = func_0800DBF0(&f.cur); type = func_0800DB10(&f.id4);
        f.id5 = func_0800DBF0(*heldB);
        if (equal_int(type, func_0800DB10(&f.id5))) {
            u32 space;
            space = 99 - func_0800DC28(*heldB);
            if (space >= func_0800DC28(&f.cur)) {
                func_0800DC3C(*heldB, func_0800DC28(&f.cur));
                { void *slot = func_0800B580(*ruck, pos); i32 *o = &f.cur.b; func_0800DBA8(o); func_080D314C(slot, o, 2); }
                func_080CB1EC(PTR(120), func_0800DC28(*heldB));
                { i32 act = ACTIVE(); if (act == func_080CE864(PTR(0x90))) {
clear:
                    func_080CC5FC(PTR(124), INDEX(index));
                } }
            } else {
                func_0800DC3C(*heldB, space);
                func_0800DC6C(func_0800B580(*ruck, pos), space);
                func_080CB1EC(PTR(120), func_0800DC28(*heldB));
                { i32 act = ACTIVE(); if (act == func_080CE864(PTR(0x90))) {
                    void *manager; i32 at; manager = PTR(124); at = INDEX(index);
                    func_080CC558(manager, at, func_0800DC28(func_0800B580(*ruck, pos)));
                } }
            }
        } else {
            i32 tool, toolHeld;
            tool = func_0800DBF0(&f.cur);
            toolHeld = func_0800DBF0(*heldB);
            f.id6 = func_0800E530(*(i32 *)(p + 8) + 0x1BD8, tool);
            { i32 id = (u16)func_0800DB40(&f.id6); void *manager = PTR(120); func_080CB300(manager, 0x083ED9FC, id, func_0800DC28(&f.cur)); }
            { i32 act = ACTIVE(); if (act == func_080CE864(PTR(0x90))) {
                f.id7 = func_0800E530(*(i32 *)(p + 8) + 0x1BD8, toolHeld);
                { i32 id = (u16)func_0800DB40(&f.id7); void *manager = PTR(124); i32 at = INDEX(index);
                  func_080CBF38(manager, at, 0x083ED9FC, id, func_0800DC28(*heldB)); }
            } }
            func_080D314C(func_0800B580(*ruck, pos), *heldB, 2);
            func_080D314C(*heldB, &f.cur, 2);
        }
        }
    }
    goto done;
swap:
    {
            i32 tool;
            tool = func_0800DBF0(*heldB);
            func_080CB8C4(PTR(120));
            { i32 act = ACTIVE(); if (act == func_080CE864(PTR(0x90))) {
                f.id8 = func_0800E530(*(i32 *)(p + 8) + 0x1BD8, tool);
                { i32 id = (u16)func_0800DB40(&f.id8); void *manager = PTR(124); i32 at = INDEX(index);
                  func_080CBF38(manager, at, 0x083ED9FC, id, func_0800DC28(*heldB)); }
            } }
            func_080D314C(func_0800B580(*ruck, pos), *heldB, 2);
            { void *hv = *heldB; i32 *o = &f.cur.b; func_0800DBA8(o); func_080D314C(hv, o, 2); }
    }
done:
    { ResU r; r.w = result; return r.b; }
}
