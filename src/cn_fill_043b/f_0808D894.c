#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

#define HZ(x) (((u32)(u16)(u32)(x))>>16)
typedef struct { u16 v; struct { u8 q[3]; } z[0]; } Item2;
typedef struct { u32 w; struct { u8 q[3]; } z[0]; } Word4;
extern u8 D_083ED9FC[];
void *func_0800BA80(void *, i32);
i32 func_0800DF34(u8 *);
i32 func_0800DF64(u8 *);
void func_0800E008(void *, u32, i32);
i32 func_0800E038(void *);
u8 func_0800E05C(void *);
u32 func_0800E070(void *);
void func_0800E084(void *, i32);
void func_0800EFCC(void *);
void func_0800F020(void *, u32);
u32 func_0800F0C8(void *);
u8 func_0800F238(void *);
void func_0800F370(void *);
void func_0800F3C8(void *, u32);
u32 *func_0800FCBC(void *, i32);
void func_080CAB14(void *, i32, void *, u32, i32);
void func_080CB270(void *, i32);
void func_080CB300(void *, void *, u32, i32);
void func_080CB8C4(void *);
void func_080CBF38(void *, i32, void *, u32, i32);
void func_080CC558(void *, i32, u32);
i32 func_080CD994(void *, i32, i32);
void func_080CE4E0(void *);
i32 func_080CE864(void *);
void *func_080D314C(void *, const void *, u32);
#define PV(o) (*(void **)(p + (o)))
#define CURPAGE (*(i32 *)(*(u8 **)(p + 0x94) + 0xBC))

void func_0808D894(u8 *p, i32 index, i32 page)
{
    void *c1, *c2, *c3, *c4, *c6, *c7, *c8, *c9, *c10, *c11, *c12, *c13, *c14, *c15, *c16, *c17, *c19, *c20, *c21, *c22, *c23, *c24;
    i32 at1, at2, at3, at4, at5, at6, at7, at8, at9, at10, at11, at12;
    Item2 item;
    Word4 t8;
    Word4 t12;
    u8 b0, b1, b2, b3, b4, b5, b6, b7;

    if (index == 0) {
        u8 *h1; i32 pos1;
        *(h1 = &b0) = func_0800F238(PV(0xFC));
        pos1 = func_080CD994(p, page, CURPAGE);
        func_080D314C(&item, func_0800BA80(PV(0x104), pos1), 2);
        if (!func_0800E05C(&item)) {
            *(h1 = &b1) = func_0800E038(&item);
            if (func_0800DF34(&b0) == func_0800DF34(&b1)) {
               
                func_0800E084(func_0800BA80(PV(0x104), pos1), 1);
                func_0800F370(PV(0xFC));
                func_080CB8C4(PV(0x78));
                c1 = PV(0x7C); at1 = func_080CD994(p, page, 0);
                func_080CC558(c1, at1, func_0800E070(func_0800BA80(PV(0x104), pos1)));
            } else {
                void *s; void *m;
                s = func_0800BA80(PV(0x104), pos1);
                func_0800E008(&t8, b0, 1);
                func_080D314C(s, &t8, 2);
                func_0800F370(PV(0xFC));
                func_0800F3C8(PV(0xFC), b1);
                c2 = PV(0x78); m = D_083ED9FC;
                func_080CB300(c2, m, (u16)func_0800DF64(&b1), 1);
                c3 = PV(0x7C); at2 = func_080CD994(p, page, 0);
                func_080CBF38(c3, at2, m, (u16)func_0800DF64(&b0), 1);
            }
        } else {
            void *s;
            s = func_0800BA80(PV(0x104), pos1);
            func_0800E008(&t8, b0, 1);
            func_080D314C(s, &t8, 2);
            func_0800F370(PV(0xFC));
            func_080CB8C4(PV(0x78));
            c4 = PV(0x7C); at3 = func_080CD994(p, page, 0);
            func_080CBF38(c4, at3, D_083ED9FC, (u16)func_0800DF64(&b0), 1);
        }
    } else if (index <= 8) {
        u8 *h2; i32 pos2;
        {
            void *c5 = PV(0x100);
            *(h2 = &b2) = func_0800F0C8(func_0800FCBC(c5, func_080CD994(p, index, 0)));
        }
        pos2 = func_080CD994(p, page, CURPAGE);
        func_080D314C(&item, func_0800BA80(PV(0x104), pos2), 2);
        if (!func_0800E05C(&item)) {
            *(h2 = &b3) = func_0800E038(&item);
            if (func_0800DF34(&b2) == func_0800DF34(&b3)) {
                u32 *r;
                func_0800E084(func_0800BA80(PV(0x104), pos2), 1);
                c6 = PV(0x100); r = func_0800FCBC(c6, func_080CD994(p, index, 0));
                func_0800EFCC(&t12);
                *r = t12.w;
                c7 = PV(0x78); func_080CB270(c7, func_080CD994(p, index, 0));
                c8 = PV(0x7C); at4 = func_080CD994(p, page, 0);
                func_080CC558(c8, at4, func_0800E070(func_0800BA80(PV(0x104), pos2)));
            } else {
                void *s; u32 *r;
                s = func_0800BA80(PV(0x104), pos2);
                func_0800E008(&t12, b2, 1);
                func_080D314C(s, &t12, 2);
                c9 = PV(0x100); r = func_0800FCBC(c9, func_080CD994(p, index, 0));
                func_0800F020(&t12, b3);
                *r = t12.w;
                c10 = PV(0x78); at5 = func_080CD994(p, index, 0);
                func_080CAB14(c10, at5, D_083ED9FC, (u16)func_0800DF64(&b3), 1);
                c11 = PV(0x7C); at6 = func_080CD994(p, page, 0);
                func_080CBF38(c11, at6, D_083ED9FC, (u16)func_0800DF64(&b2), 1);
            }
        } else {
            void *s; u32 *r;
            s = func_0800BA80(PV(0x104), pos2);
            func_0800E008(&t12, b2, 1);
            func_080D314C(s, &t12, 2);
            c12 = PV(0x100); r = func_0800FCBC(c12, func_080CD994(p, index, 0));
            func_0800EFCC(&t12);
            *r = t12.w;
            c13 = PV(0x78); func_080CB270(c13, func_080CD994(p, index, 0));
            c14 = PV(0x7C); at7 = func_080CD994(p, page, 0);
            func_080CBF38(c14, at7, D_083ED9FC, (u16)func_0800DF64(&b2), 1);
        }
    } else {
        u8 *h3; i32 pos3;
        if (index == page)
            page = 0;
        pos3 = func_080CD994(p, index, func_080CE864(PV(0x90)));
        func_080D314C(&item, func_0800BA80(PV(0x104), pos3), 2);
        if (page == 0) {
            h3 = &b4; *(h3 = &b5) = func_0800F238(PV(0xFC));
            if (!func_0800E05C(&item)) {
                void *s; void *m;
                *(h3 = &b4) = func_0800E038(func_0800BA80(PV(0x104), pos3));
                if (func_0800DF34(&b4) == func_0800DF34(&b5))
                    goto end;
                func_0800F370(PV(0xFC));
                func_0800F3C8(PV(0xFC), b4);
                s = func_0800BA80(PV(0x104), pos3);
                func_0800E008(&t8, b5, 1);
                func_080D314C(s, &t8, 2);
                c15 = PV(0x78); m = D_083ED9FC;
                func_080CB300(c15, m, (u16)func_0800DF64(&b4), 1);
                { i32 cur = CURPAGE; if (cur != func_080CE864(PV(0x90)))
                    goto end; }
                c16 = PV(0x7C); at8 = func_080CD994(p, index, 0);
                func_080CBF38(c16, at8, m, (u16)func_0800DF64(&b5), 1);
            } else {
                void *s;
                s = func_0800BA80(PV(0x104), pos3);
                func_0800E008(&t8, b5, 1);
                func_080D314C(s, &t8, 2);
                func_0800F370(PV(0xFC));
                func_080CB8C4(PV(0x78));
                { i32 cur = CURPAGE; if (cur != func_080CE864(PV(0x90)))
                    goto end; }
                c17 = PV(0x7C); at9 = func_080CD994(p, index, 0);
                func_080CBF38(c17, at9, D_083ED9FC, (u16)func_0800DF64(&b5), 1);
            }
        } else {
            {
                void *c18 = PV(0x100);
                h3 = &b6; *(h3 = &b7) = func_0800F0C8(func_0800FCBC(c18, func_080CD994(p, page, 0)));
            }
            if (!func_0800E05C(&item)) {
                void *s; u32 *r;
                *(h3 = &b6) = func_0800E038(func_0800BA80(PV(0x104), pos3));
                if (func_0800DF34(&b6) == func_0800DF34(&b7))
                    goto end;
                c19 = PV(0x100); r = func_0800FCBC(c19, func_080CD994(p, page, 0));
                func_0800F020(&t8, b6);
                *r = t8.w;
                s = func_0800BA80(PV(0x104), pos3);
                func_0800E008(&t8, b7, 1);
                func_080D314C(s, &t8, 2);
                c20 = PV(0x78); at10 = func_080CD994(p, page, 0);
                func_080CAB14(c20, at10, D_083ED9FC, (u16)func_0800DF64(&b6), 1);
                { i32 cur = CURPAGE; if (cur != func_080CE864(PV(0x90)))
                    goto end; }
                c21 = PV(0x7C); at11 = func_080CD994(p, index, 0);
                func_080CBF38(c21, at11, D_083ED9FC, (u16)func_0800DF64(&b7), 1);
            } else {
                void *s; u32 *r;
                s = func_0800BA80(PV(0x104), pos3);
                func_0800E008(&t8, b7, 1);
                func_080D314C(s, &t8, 2);
                c22 = PV(0x100); r = func_0800FCBC(c22, func_080CD994(p, page, 0));
                func_0800EFCC(&t8);
                *r = t8.w;
                c23 = PV(0x78); func_080CB270(c23, func_080CD994(p, page, 0));
                { i32 cur = CURPAGE; if (cur != func_080CE864(PV(0x90)))
                    goto end; }
                c24 = PV(0x7C); at12 = func_080CD994(p, index, 0);
                func_080CBF38(c24, at12, D_083ED9FC, (u16)func_0800DF64(&b7), 1);
            }
        }
    }
end:
    func_080CE4E0(PV(0x90));
}
