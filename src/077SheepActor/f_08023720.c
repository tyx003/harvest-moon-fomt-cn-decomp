#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct { i32 v[3]; } V3;
typedef struct { i32 v[2]; } V2;
typedef struct { i16 x, y; } P16;
typedef struct { u32 cnt : 16; u32 kind : 7; u32 flag : 1; u32 timer : 8; } St28;
typedef struct { u32 lo : 16; u32 mid : 8; u32 hi : 8; } W60;
extern u8 D_080F04D4[];
i32 func_0801FEC4(void *);
void func_0801FF04(void *, i32 *);
void func_08023D44(void *, i32, i32);
i32 func_08023DB4(void *);
void func_0809ACE0(void *, i32);
i32 func_0809AF3C(void *);
i32 func_0809AF44(void *);
i32 func_0809B2E8(void *);
i32 func_0809B914(void *);
i32 func_0809B938(void *);
u32 func_0809AF54(void *);
void func_0809AFB4(void *, i32);
void func_0809B070(void *);
void func_0809B07C(void *);
void func_0809B040(void *);
void func_0809B328(void *);
void func_0809B378(void *, void *);
u32 func_080AB1C0(i32);
i32 func_080AB1DC(i32, i32);
i32 func_080AB264(void *, i32);
void func_080AB294(i32 *);
void func_080AB308(i32 *);
void func_080AB380(i32 *);
void func_080AB3FC(i32 *);
void func_080AB4C8(i32 *, void *, i32);
i32 func_080AB678(i32, i32, i32, i32, i32 *, i32);
i32 func_080AB890(i32, i32, i32, i32, i32 *, i32);
P16 func_0800CE38(void);
P16 func_08009AE4(void);
void func_0801FC0C(void *, i32, i32, i32);
i32 *func_080D30C8(void **, i32);
void *func_080D30CC(void *, void *, void *);

static inline void GetPos(void **vt0, void *out, void *obj) { void **vt=vt0; func_080D30CC(out,obj,vt[3]); }
typedef struct { i32 v[2]; struct{u8 q[3];} e[0]; } V2B;
static inline V2B *const AsV2(void *p){ return (V2B*)p; }
static inline i32 Bound0(i32 *b) { i32 v,r; v=b[0]; if(v > b[10]) { func_080AB294(b); r=b[0]; } else r=v; return r; }
static inline i32 Bound1(i32 *b) { i32 v,r; v=b[1]; if(v < - b[10]) { func_080AB308(b); r=b[1]; } else r=v; return r; }
static inline i32 Bound2(i32 *b) { i32 v,r; v=b[2]; if(v < - b[10]) { func_080AB380(b); r=b[2]; } else r=v; return r; }
static inline i32 Bound3(i32 *b) { i32 v,r; v=b[3]; if(v > b[10]) { func_080AB3FC(b); r=b[3]; } else r=v; return r; }
static inline void InitBox0(i32 *box, V3 *p, V2 *q, i32 limit, i32 zero) { box[0]=17; box[1]=-17; box[2]=-17; box[3]=17; *(V3 *)&box[5]=*p; *(V2 *)&box[8]=*q; box[10]=limit; box[11]=zero; box[12]=zero; }
static inline P16 PA(void) { return func_0800CE38(); }
static inline P16 PB(void) { return func_08009AE4(); }
static inline P16 *idp(P16 *p) { return p; }
static inline i32 ab(i32 x) { if (x < 0) x = -x; return x; }
static inline i32 df(i32 p, i32 q) { return ab(p - q); }
void func_08023720(u8 *a, u8 *b) {
    void **ctx = *(void ***)a;
    u8 *st = *(u8 **)(a + 0x34);
    i32 kind = *(u16 *)(a + 4);
    V3 sp8;
    i32 box[13];
    i16 pt[2];
    V2 pos;
    V2 tmp;
    i32 t2[2];
    i32 t3[2];
    W60 w60;
    W60 w60b;
    u32 c0, c1;
    void *o1, *o2;
    if (kind == 2 && b[4] != 0) {
        c0 = func_0809AF54(st);
        func_0809AFB4(st, 1);
        c1 = func_0809AF54(st);
        if (c0 <= 0xB3 && c1 > 0xB3 && *func_080D30C8(ctx, *(i32 *)((u8 *)*ctx + 0x144)) != 0 && (u8)func_0809AF3C(st) == 0)
            func_0809B070(st);
        if (c0 <= 0xEF && c1 > 0xEF) {
            void **fn = (void **)((u8 *)*ctx + 0x108);
            i32 x = *(i16 *)(a + 0xA), y = *(i16 *)(a + 0xE);
            pt[0] = x;
            pt[1] = y;
            if ((u8)(i32)func_080D30CC(ctx, pt, *fn)) func_0809B328(st);
        }
        if (c0 <= 0x12B && c1 > 0x12B && *func_080D30C8(ctx, *(i32 *)((u8 *)*ctx + 0x144)) == 0) {
            if ((u8)func_0809AF3C(st) != 0 && func_080AB1C0(100) <= 0x1D) func_0809B07C(st);
            func_0809ACE0(st, 1);
        }
    }
    do sp8=((V3(*)(void*,i32))(*(void**)((u8*)*ctx+0x34)))(ctx,kind); while(0);
    GetPos(*(void ***)((u8 *)a+0x14),&tmp,a);
    pos = tmp;
    InitBox0(box,&sp8,&pos,16,0);
    o1 = func_080D30CC(ctx, 0, *(void **)((u8 *)*ctx + 0x40));
    o2 = func_080D30CC(ctx, (void *)0x4A, *(void **)((u8 *)*ctx + 0x40));
    if (o1 != 0 && *(u16 *)((u8 *)o1 + 4) == kind) {
        {void **vt=*(void ***)((u8 *)o1+0x14); do{*AsV2(t2)=((V2B(*)(void*))vt[3])(o1);}while(0);}
        func_080AB4C8(box, t2, 0);
    }
    if (o2 != 0 && *(u16 *)((u8 *)o2 + 4) == kind) {
        {void **vt=*(void ***)((u8 *)o2+0x14); *AsV2(t3)=((V2B(*)(void*))vt[3])(o2);}
        func_080AB4C8(box, t3, 0);
    }
    switch (*(i32 *)(st + 0x28)) {
    case 0: {
        u8 *p28 = st + 0x2C;
        u32 cnt = *(u16 *)p28;
        if (cnt != 0) {
            i32 dx = *(i32 *)(a + 0x18);
            i32 dy = *(i32 *)(a + 0x1C);
            i32 hit = 0;
            i32 v, r;
            if (dx < 0) {
                r=Bound2(box);
                if (r > -16) goto set;
            }
            if (dx > 0) {
                v = box[3];
                if (v > box[10]) { func_080AB3FC(box); r = box[3]; } else r = v;
                if (r <= 15) goto set;
            }
            if (dy < 0) {
                r=Bound1(box);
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
        } else if ((u8)func_0801FEC4(a) != 0) {
            u32 bb;
            i32 f;
            i32 g;
            i32 idx;
            i32 age;
            u32 roll;
            i32 scale;
            u8 *q;
            u8 *e;
            bb = ((u8 *)func_080D30C8(ctx, *(i32 *)((u8 *)*ctx + 0x144)))[0x0A];
            bb=(bb<<27)>>27;
            f = ((u32)(bb - 6) > 0xE);
            q = D_080F04D4 + f * 0xE0;
            age = (u8)func_0809AF44(st) * 0x1C;
            if ((u8)func_0809B2E8(st)) q += age + 0xA8;
            else if ((u8)func_0809B938(st)) q += age + 0x70;
            else q = q + func_0809B914(st) * 0x38 + age;
            idx = func_080AB264(q, 7);
            e = q + idx * 4;
            scale=60;
            roll = func_080AB1C0(e[2] * scale);
            cnt = e[1] * scale + roll;
            g = a[0x20];
            {i32 r = func_080AB1C0(4);
            if (r != 0 && r != 3) g = func_080AB1DC(g, r);}
            func_08023D44(a, idx, g);
            p28[2] = idx;
        }
        *(u16 *)p28 = cnt;
        break;
    }
    case 1: {
        St28 *p = (St28 *)(st + 0x2C);
        u32 c = p->cnt;
        u32 k;
        u32 tm;
        void *o;
        if (c != 0) c--;
        k = p->kind;
        if (k != 0) k--;
        tm = p->timer;
        if (tm != 0) tm--;
        if (c != 0) {
            if (p->flag) o = func_080D30CC(ctx, (void *)0x2D, *(void **)((u8 *)*ctx + 0x40));
            else o = o1;
            if (o != 0 && *(u16 *)((u8 *)o + 4) == kind) {
                if (tm == 0) {
                    i32 y1, x1, x2, y2, m; x1 = *(i16 *)(a + 0xA); y1 = *(i16 *)(a + 0xE); x2 = *(i16 *)((u8 *)o + 0xA); y2 = *(i16 *)((u8 *)o + 0xE); m = 1;
                    if (k != 0) m = 6;
                    {i32 dir;u32 facing=a[0x20];dir=func_080AB890(x1,y1,x2,y2,box,facing);func_08023D44(a,m,dir);}
                    do{tm = func_080AB1C0(0x1E) + 1;}while(0);
                }
                p->cnt = c;
                p->kind = k;
                p->timer = tm;
                break;
            }
        }
        w60.lo = 0xB4;
        w60.mid = 0;
        func_0809B378(st, &w60);
        func_08023D44(a, func_08023DB4(a), a[0x20]);
        break;
    }
    case 2: {
        u16 *p = (u16 *)(st + 0x2C);
        u32 c = p[0];
        u32 n;
        if (c != 0) c--;
        n = p[1];
        if (n != 0) n--;
        if (c != 0 && o1 != 0 && *(u16 *)((u8 *)o1 + 4) == kind) {
            i32 x = *(i16 *)(a + 0xA);
            i32 y = *(i16 *)(a + 0xE);
            i32 tx = *(i16 *)((u8 *)o1 + 0xA);
            i32 ty = *(i16 *)((u8 *)o1 + 0xE);
            if (ab(tx - x) > 15 || ab(ty - y) > 15) {
                if (n == 0 || (ab(((i16 *)p)[2] - x) <= 15 && ab(((i16 *)p)[3] - y) <= 15)) {
                    {u32 facing=a[0x20]; func_08023D44(a, 1, func_080AB678(x, y, tx, ty, box, facing));}
                    n = func_080AB1C0(0x1E) + 1;
                    ((i16 *)p)[2] = tx;
                    ((i16 *)p)[3] = ty;
                }
                p[0] = c;
                p[1] = n;
                break;
            }
        }
        w60b.lo = 0xB4;
        w60b.mid = 0;
        func_0809B378(st, &w60b);
        func_08023D44(a, func_08023DB4(a), a[0x20]);
        break;
    }
    case 3: {
        u16 *p = (u16 *)(st + 0x2C);
        u32 d = a[0x20];
        i32 x = *(i16 *)(a + 0xA);
        i32 y = *(i16 *)(a + 0xE);
        if (kind == 37 && d == 0) {
            P16 q1 = PA(); P16 *r1 = &q1;
            if (df(r1->y, y - 8) <= 7) {
                P16 q2 = PB(); P16 *r2 = &q2;
                func_0801FC0C(a, 2, r2->x, r2->y + 16);
            }
        } else if (kind == 2 && d == 1) {
            P16 q3 = PB(); P16 *r3 = idp(&q3);
            if (ab(r3->x - x) <= 15 && df(r3->y, y + 8) <= 7) {
                P16 q4 = PA(); P16 *r4 = &q4;
                func_0801FC0C(a, 37, r4->x, r4->y - 32);
                func_0809B040(st);
            }
        }
        if (*p != 0) (*p)--;
        else {
            W60 w60c;
            w60c.lo = 0xB4;
            w60c.mid = 0;
            func_0809B378(st, &w60c);
            func_08023D44(a, func_08023DB4(a), a[0x20]);
        }
        break;
    }
    }
    func_0801FF04(a, box);
    a[0x30] = 0;
    if (*(u16 *)(a + 0x24) != 0) (*(u16 *)(a + 0x24))--;
    else *(u16 *)(a + 0x24) = *(u16 *)(a + 0x26);
    {
        void *ow = *(void **)(a + 0x10);
        if (ow != 0) func_080D30C8(ow, *(i32 *)((u8 *)*(void **)((u8 *)ow + 4) + 12));
    }
}
