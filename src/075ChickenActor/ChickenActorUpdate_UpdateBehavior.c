#define ChickenActorUpdate_UpdateBehavior func_08022278
#include "prelude.h"
/* ABI: sub_08022964 is an absolute/C++/asm alias; keep the original implicit-int call ABI. */
extern i32 sub_08022964();
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct { i32 v[3]; } V3;
typedef struct { i32 v[2]; } V2;
typedef struct { u32 cnt : 16; u32 kind : 7; u32 flag : 1; u32 timer : 8; } St28;
typedef struct { u32 lo : 16; u32 mid : 8; u32 hi : 8; } W60;
extern u8 D_080F0A14[];
i32 sub_08020144(void *);
void sub_08020184(void *, i32 *);
void sub_080228C8(void *, i32, i32);
void AdjustStatusValueClamped(void *, i32);
i32 sub_0809B534(void *);
i32 Animal_GetAgeFlag(void *);
u32 sub_0809B54C(void *);
void LivestockAddOutdoorMinutes(void *, i32);
void sub_0809B668(void *);
void sub_0809B674(void *);
i32 GetGrowthStage__C7Chicken(void *);
void SetFed__7Chicken(void *);
void sub_0809BD50(void *, void *);
u32 func_080AB1C0(i32);
i32 func_080AB1DC(i32, i32);
i32 func_080AB264(void *, i32);
void func_080AB294(i32 *);
void func_080AB308(i32 *);
void func_080AB380(i32 *);
void func_080AB3FC(i32 *);
void func_080AB4C8(i32 *, void *, i32);
i32 func_080AB890(i32, i32, i32, i32, i32 *, i32);
i32 *func_080D30C8(void **, i32);
void *func_080D30CC(void *, void *, void *);
void func_080D30D0(void *, void *, i32, void *);

static inline void GetPos(void **vt0, void *out, void *obj) { void **vt=vt0; func_080D30CC(out,obj,vt[3]); }
typedef struct { i32 v[2]; struct{u8 q[3];} e[0]; } V2B;
static inline V2B *const AsV2(void *p){ return (V2B*)p; }
static inline void GetPos2(void **vt, void *out, void *obj) { ((void(*)(void*,void*))vt[3])(out,obj); }
static inline i32 Bound0(i32 *b) { i32 v,r; v=b[0]; if(v > b[10]) { func_080AB294(b); r=b[0]; } else r=v; return r; }
static inline i32 Bound1(i32 *b) { i32 v,r; v=b[1]; if(v < - b[10]) { func_080AB308(b); r=b[1]; } else r=v; return r; }
static inline i32 Bound2(i32 *b) { i32 v,r; v=b[2]; if(v < - b[10]) { func_080AB380(b); r=b[2]; } else r=v; return r; }
static inline i32 Bound3(i32 *b) { i32 v,r; v=b[3]; if(v > b[10]) { func_080AB3FC(b); r=b[3]; } else r=v; return r; }
static inline void InitBox0(i32 *box, V3 *p, V2 *q, i32 limit, i32 zero) { box[0]=17; box[1]=-17; box[2]=-17; box[3]=17; *(V3 *)&box[5]=*p; *(V2 *)&box[8]=*q; box[10]=limit; box[11]=zero; box[12]=zero; }
void ChickenActorUpdate_UpdateBehavior(u8 *a, u8 *b) {
    u8 *st = *(u8 **)(a + 0x34);
    void **ctx = *(void ***)a;
    i32 kind = *(u16 *)(a + 4);
    V3 sp8;
    i32 box[13];
    V2 pos;
    V2 tmp;
    i32 t2[2];
    i32 t3[2];
    W60 w60;
    u32 c0, c1;
    void *o1, *o2;
    if (kind == 2 && b[4] != 0) {
        c0 = sub_0809B54C(st);
        LivestockAddOutdoorMinutes(st, 1);
        c1 = sub_0809B54C(st);
        if (c0 <= 0xB3 && c1 > 0xB3 && *func_080D30C8(ctx, *(i32 *)((u8 *)*ctx + 0x144)) != 0 && (u8)sub_0809B534(st) == 0)
            sub_0809B668(st);
        if (c0 <= 0xEF && c1 > 0xEF) SetFed__7Chicken(st);
        if (c0 <= 0x12B && c1 > 0x12B && *func_080D30C8(ctx, *(i32 *)((u8 *)*ctx + 0x144)) == 0) {
            if ((u8)sub_0809B534(st) != 0 && func_080AB1C0(100) <= 0x1D) sub_0809B674(st);
            AdjustStatusValueClamped(st, 1);
        }
    }
    sp8=((V3(*)(void*,i32))(*(void**)((u8*)*ctx+0x34)))(ctx,kind);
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
    switch (*(i32 *)(st + 0x24)) {
    case 0: {
        u8 *p28 = st + 0x28;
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
        } else if ((u8)sub_08020144(a) != 0) {
            u32 bb;
            i32 f;
            i32 e, g;
            u8 *tb;
            i32 idx;
            i32 t;
            u32 roll;
            i32 scale;
            u8 *q;
            bb = ((u8 *)func_080D30C8(ctx, *(i32 *)((u8 *)*ctx + 0x144)))[0x0A];
            bb=(bb<<27)>>27;
            f = ((u32)(bb - 6) > 0xE);
            e = GetGrowthStage__C7Chicken(st);
            t = Animal_GetAgeFlag(st);
            q = D_080F0A14 + f * 0x50 + e * 0x28 + (u8)t * 0x14;
            idx = func_080AB264(q, 5);
            q += idx * 4;
            scale=60;
            roll = func_080AB1C0(q[2] * scale);
            cnt = q[1] * scale + roll;
            g = a[0x20];
            {i32 r = func_080AB1C0(4);
            if (r != 0 && r != 3) g = func_080AB1DC(g, r);}
            sub_080228C8(a, idx, g);
            p28[2] = idx;
        }
        *(u16 *)p28 = cnt;
        break;
    }
    case 1: {
        St28 *p = (St28 *)(st + 0x28);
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
                    if (k != 0) m = 4;
                    {i32 dir;u32 facing=a[0x20];dir=func_080AB890(x1,y1,x2,y2,box,facing);sub_080228C8(a,m,dir);}
                    do{do{do{tm = func_080AB1C0(0x1E) + 1;}while(0);}while(0);}while(0);
                }
                p->cnt = c;
                p->kind = k;
                p->timer = tm;
                break;
            }
        }
        w60.lo = 0xB4;
        w60.mid = 0;
        sub_0809BD50(st, &w60);
        sub_080228C8(a, sub_08022964(a), a[0x20]);
        break;
    }
    }
    do{ sub_08020184(a, box);}while(0);
}
