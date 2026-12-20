#include "prelude.h"
i32 func_08021E68(void *);
#undef EC
i32 func_08021DDC(void *object, i32 arg1, u8 arg2);
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

#define HZ(x) (((u32)(u16)(u32)(x))>>16)
typedef struct { i32 v[3]; } V3;
typedef struct { i32 v[2]; } V2;
typedef struct { i16 x, y; } P16;
static inline void Set2(P16 *p, i32 x, i32 y) { p->x = x; p->y = y; }
static inline P16 *SetP(P16 *p, i32 x, i32 y) { p->x = x; p->y = y; return p; }
typedef struct { u32 lo : 16; u32 mid : 8; u32 hi : 8; } W60;
extern u8 D_080F019C[];
i32 func_0801FEC4(void *);
void func_0801FF04(void *, i32 *);
i32 func_0809B648(void *);
void func_0809B65C(void *, void *);
u32 func_080AB1C0(i32);
i32 func_080AB1DC(i32, i32);
i32 func_080AB264(void *, i32);
void func_080AB294(i32 *);
void func_080AB308(i32 *);
void func_080AB380(i32 *);
void func_080AB3FC(i32 *);
void func_080AB4C8(i32 *, void *, i32);
i32 func_080AB678(i32, i32, i32, i32, i32 *, i32);
void func_0801FC0C(void *, i32, i32, i32);
i32 *func_080D30C8(void *, i32);
void *func_080D30CC(void *, void *, void *);
void *func_080D314C(void *, const void *, u32);

typedef struct { i32 v[2]; struct{u8 q[3];} e[0]; } V2B;
static inline V2B *const AsV2(void *p){ return (V2B*)p; }
static inline void GetPos(void **vt0, void *out, void *obj) { void **vt=vt0; *AsV2(out)=((V2B(*)(void*))vt[3])(obj); }
static inline i32 Bound0(i32 *b) { i32 v,r; v=b[0]; if(v > b[10]) { func_080AB294(b); r=b[0]; } else r=v; return r; }
static inline i32 Bound1(i32 *b) { i32 v,r; v=b[1]; if(v < - b[10]) { func_080AB308(b); r=b[1]; } else r=v; return r; }
static inline i32 Bound2(i32 *b) { i32 v,r; v=b[2]; if(v < - b[10]) { func_080AB380(b); r=b[2]; } else r=v; return r; }
static inline i32 Bound3(i32 *b) { i32 v,r; v=b[3]; if(v > b[10]) { func_080AB3FC(b); r=b[3]; } else r=v; return r; }
static inline void InitBox(i32 *box, V3 *p, V2 *q, i32 limit, i32 w, i32 h) { box[0]=33; box[1]=-33; box[2]=-33; box[3]=33; *(V3 *)&box[5]=*p; *(V2 *)&box[8]=*q; box[10]=limit; box[11]=w; box[12]=h; }
#define Act(a,b,c) ((void(*)(void*,i32,i32))func_08021DDC)(a,b,c)
static inline i32 ab(i32 x) { if (x < 0) x = -x; return x; }
static inline i32 df(i32 p, i32 q) { return ab(p - q); }

void func_08021580(u8 *a)
{
    void **ctx = *(void ***)a;
    if (a[0x3E] == 0) {
        u8 *st;
        i32 near;
        i32 kind;
        V3 sp8;
        i32 box[13];
        i32 box2[13];
        V2 pos;
        V2 t84;
        i32 t1[2];
        i32 t2[2];
        i32 t3[2];
        i32 t4[2];
        W60 w60;
        P16 q1;
        P16 q2;
        W60 w60b;
        i32 wx, wy, flag;
        void *o1, *o2;

        st = *(u8 **)(a + 0x34);
        near = func_0809B648(st);
        kind = *(u16 *)(a + 4);
        sp8 = ((V3(*)(void*,i32))(*(void**)((u8*)*ctx+0x34)))(ctx,kind);
        GetPos(*(void ***)(a + 0x14), &pos, a);
        {
            i32 f = 0, k = 0;
            if (kind <= 8) k = 1;
            if (k && near == 1) f = 1;
            flag = f;
        }
        if (flag) wx = ((i16 *)&pos)[2] - ((i16 *)&pos)[0] + 16; else wx = 0;
        if (flag) wy = ((i16 *)&pos)[3] - ((i16 *)&pos)[1] + 16; else wy = 0;
        InitBox(box, &sp8, &pos, 32, wx, wy);
        o1 = func_080D30CC(ctx, 0, *(void **)((u8 *)*ctx + 0x40));
        o2 = func_080D30CC(ctx, (void *)0x4A, *(void **)((u8 *)*ctx + 0x40));
        if (a[0x3D] != 0) {
            i32 z = 0;
            if (*(u16 *)(a + 0x24) == 0) z = 1;
            if (z) {
                i32 w2, h2;
                a[0x3D] = 0;
                *(i32 *)(a + 8) = *(i16 *)(a + 0x38) << 16;
                *(i32 *)(a + 0xC) = *(i16 *)(a + 0x3A) << 16;
                GetPos(*(void ***)(a + 0x14), &t84, a);
                pos = t84;
                w2 = ((i16 *)&pos)[2] - ((i16 *)&pos)[0] + 16;
                do { h2 = ((i16 *)&pos)[3] - ((i16 *)&pos)[1] + 16; } while (0);
                InitBox(box2, &sp8, &pos, 32, w2, h2);
                func_080D314C((i32 *)((u8 *)&sp8 + (HZ(a) + 12)), box2, 52);
                if (o1 != 0 && *(u16 *)((u8 *)o1 + 4) == kind) {
                    GetPos(*(void ***)((u8 *)o1 + 0x14), t1, o1);
                    func_080AB4C8(box, t1, 1);
                }
                if (o2 != 0 && *(u16 *)((u8 *)o2 + 4) == kind) {
                    GetPos(*(void ***)((u8 *)o2 + 0x14), t2, o2);
                    func_080AB4C8(box, t2, 0);
                }
                goto reset;
            }
        }
        if (o1 != 0 && *(u16 *)((u8 *)o1 + 4) == kind) {
            GetPos(*(void ***)((u8 *)o1 + 0x14), t3, o1);
            func_080AB4C8((i32 *)((u8 *)&sp8 + (HZ(a) + 12)), t3, 1);
        }
        if (o2 != 0 && *(u16 *)((u8 *)o2 + 4) == kind) {
            GetPos(*(void ***)((u8 *)o2 + 0x14), t4, o2);
            func_080AB4C8((i32 *)((u8 *)&sp8 + (HZ(a) + 12)), t4, 0);
        }
        if (a[0x3D] == 0 && near == 1) {
            i32 x0 = *(i16 *)(a + 0xA);
            i32 y0 = *(i16 *)(a + 0xE);
            i32 dx = *(i32 *)(a + 0x18);
            i32 dy = *(i32 *)(a + 0x1C);
            i32 x = x0, y = y0;
            if (dy > 0) {
                if (Bound0(box) == 0) {
                    if (box[0] > box[10]) func_080AB294(box);
                    {u8 *fl = (u8 *)box; if (fl[16]) y += wy;}
                }
            }
            if (dy < 0) {
                if (Bound1(box) == 0) {
                    if (box[1] < -box[10]) func_080AB308(box);
                    {u8 *fl = (u8 *)box; if (fl[17]) y -= wy;}
                }
            }
            if (dx < 0) {
                if (Bound2(box) == 0) {
                    if (box[2] < -box[10]) func_080AB380(box);
                    {u8 *fl = (u8 *)box; if (fl[18]) x -= wx;}
                }
            }
            if (dx > 0) {
                if (Bound3(box) == 0) {
                    if (box[3] > box[10]) func_080AB3FC(box);
                    {u8 *fl = (u8 *)box; if (fl[19]) x += wx;}
                }
            }
            if (x != x0 || y != y0) {
                *(i16 *)(a + 0x38) = x;
                *(i16 *)(a + 0x3A) = y;
                a[0x3D] = 1;
                Act(a, 6, a[0x20]);
            }
        }
        switch (*(i32 *)(st + 0x20)) {
        case 0: {
            u8 *p24 = st + 0x24;
            u32 cnt = *(u16 *)(st + 0x24);
            if (cnt != 0) {
                i32 dx = *(i32 *)(a + 0x18);
                i32 dy = *(i32 *)(a + 0x1C);
                i32 hit = 0;
                i32 v, r;
                if (dx < 0) {
                    r = Bound2(box);
                    if (r > -16) goto set;
                }
                if (dx > 0) {
                    v = box[3];
                    if (v > box[10]) { func_080AB3FC(box); r = box[3]; } else r = v;
                    if (r <= 15) goto set;
                }
                if (dy < 0) {
                    r = Bound1(box);
                    if (r > -16) goto set;
                }
                if (dy > 0) {
                    v = box[0];
                    if (v > box[10]) { func_080AB294(box); r = box[0]; } else r = v;
                    if (r <= 15) goto set;
                }
                goto done;
            set:
                hit = 1;
            done:
                if (hit) cnt = 0; else cnt--;
            } else if (a[0x3D] == 0 && (u8)func_0801FEC4(a) != 0) {
                u32 bb;
                i32 f, idx, scale;
                i32 g;
                u8 *q, *e;
                bb = ((u8 *)func_080D30C8(ctx, *(i32 *)((u8 *)*ctx + 0x144)))[0x0A];
                bb = (bb << 27) >> 27;
                f = ((u32)(bb - 6) > 0xE);
                q = (u8 *)(f * 0x38 + (func_0809B648(st) * 0x1C + (i32)D_080F019C + HZ(f)));
                idx = func_080AB264(q, 7);
                e = q + idx * 4;
                scale = 60;
                cnt = e[1] * scale + func_080AB1C0(e[2] * scale);
                g = a[0x20];
                {i32 r = func_080AB1C0(4);
                if (r != 0 && r != 3) g = func_080AB1DC(g, r);}
                p24[2] = idx;
                Act(a, idx, g);
            }
            *(u16 *)p24 = cnt;
            break;
        }
        case 1: {
            u16 *p = (u16 *)(st + 0x24);
            u32 c = *(u16 *)(st + 0x24);
            u32 n;
            if (c != 0) c--;
            n = p[1];
            if (n != 0) n--;
            if (c != 0 && o1 != 0 && *(u16 *)((u8 *)o1 + 4) == kind) {
                i32 x = *(i16 *)(a + 0xA);
                i32 y = *(i16 *)(a + 0xE);
                i32 ty, tx = *(i16 *)((u8 *)o1 + 0xA);
                ty = *(i16 *)((u8 *)o1 + 0xE);
                if (ab(tx - x) > 15 || ab(ty - y) > 15) {
                    if (a[0x3D] == 0) {
                        if (n == 0 || (ab(((i16 *)p)[2] - x) <= 15 && ab(((i16 *)p)[3] - y) <= 15)) {
                            {u32 facing=a[0x20]; Act(a, 2, func_080AB678(x, y, tx, ty, box, facing));}
                            n = func_080AB1C0(0x1E) + 1;
                            ((i16 *)p)[2] = tx;
                            ((i16 *)p)[3] = ty;
                        }
                    }
                    p[0] = c;
                    p[1] = n;
                    break;
                }
            }
            w60.lo = 0xB4;
            w60.mid = 0;
            func_0809B65C(st, &w60);
        reset:
            Act(a, func_08021E68(a), a[0x20]);
            break;
        }
        case 2: {
            u16 *p = (u16 *)(st + 0x24);
            u32 d = a[0x20];
            i32 x = *(i16 *)(a + 0xA);
            i32 y = *(i16 *)(a + 0xE);
            /* direct P16 objects */
            Set2(&q1, 120, 208);
            SetP(&q2, 0x2F0, 132);
            if (kind == 9 && d == 0) {
                if (df(q1.y, y - 8) <= 7)
                    func_0801FC0C(a, 2, 0x2F0, 0x94);
            } else if (kind == 2 && d == 1) {
                if (ab(q2.x - x) <= 15 && df(q2.y, y + 8) <= 7)
                    func_0801FC0C(a, 9, q1.x, ({P16 *qq = (P16 *)((u8 *)&sp8 + (HZ(a) + 168)); qq->y;}) - 32);
            }
            if (*p != 0) (*p)--;
            else {
                w60b.lo = 0xB4;
                w60b.mid = 0;
                func_0809B65C(st, &w60b);
                Act(a, func_08021E68(a), a[0x20]);
            }
            break;
        }
        }
        {i32 *b; u8 f = a[0x3D]; b = box; if (f) b = 0; func_0801FF04(a, b);}
    }
    a[0x30] = 0;
    if (*(u16 *)(a + 0x24) != 0) (*(u16 *)(a + 0x24))--;
    else *(u16 *)(a + 0x24) = *(u16 *)(a + 0x26);
    {
        void *ow = *(void **)(a + 0x10);
        {u32 z = HZ(ow); if (z) { *(u32 *)a = ((u32)ow + 1) * (((u32)ow + 2) * ((u32)ow + 3)); }}
        if (ow != 0) func_080D30C8(ow, *(i32 *)((u8 *)*(void **)((u8 *)ow + 4) + 12));
    }
}
