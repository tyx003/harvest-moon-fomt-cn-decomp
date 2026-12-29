/* HMcn semantic names: generated ABI aliases */
#define SceneContext_SetDisplayFlagAndWait func_0800872C
#define SceneContext_UpdateFrame func_080087D0
#define SceneContext_InputUpdateKeys func_080088C0
#define SceneContext_InputGetNewKeys func_080088D4
#define SceneContext_GetDisplayRegs func_08008920
#define SceneContext_GetTaskQueue func_08008948
#define ScreenFade_StateConstruct func_08009308
#define ScreenFade_StartTowardZero func_08009354
#define ScreenFade_StartTowardFull func_08009380
#include "prelude.h"
#undef EC
i32 func_0800F170();
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct { i32 id, value; } PairX;
typedef struct { u32 n; i32 e[40]; } VecX;
typedef struct { u8 day : 3; u8 week : 5; } __attribute__((packed)) DateX;
typedef struct { u8 kind : 2; u8 rest : 6; } __attribute__((packed)) KindX;
typedef struct { u32 lo : 13; u32 f : 4; u32 hi : 15; } BitsX;
typedef struct { i32 a, b; void **vt; u8 sub[4]; } OwnX;
extern PairX D_080FDBF0[];
extern u8 D_080E4FC0[];
extern char D_080FDC40[], D_080FDC84[], D_080FDCC8[], D_080FDCD0[], D_080FDD4C[], D_080FDEA4[], D_080FDF18[];
extern char D_080FDDCC[], D_080FDDEC[], D_080FDE28[], D_080FDE5C[], D_080FDE84[];
extern char *D_081189FC, *D_08118A10;
void SceneContext_SetDisplayFlagAndWait(void *);
void func_080C7FC4(void *);
u8 func_0800E920(void *);
i32 func_0800DC14(void *);
i32 func_0800F1E4(void *);
u8 func_0800F238(void *);
i32 func_0800DF34(u8 *);
i32 func_0800F6F4(void *, i32);
void *func_0800C040(void *);
i32 func_0800BA24(void *, i32);
i32 func_0807F250(u8 *);
void func_080758E4(void *, i16);
void func_08075A80(void *, i16);
void func_0807F1EC(void *, i32);
u8 *SceneContext_GetDisplayRegs(void *);
void *func_080005D4(u32);
void ScreenFade_StateConstruct(void *, void *);
void ScreenFade_StartTowardZero(void *, i32, i32, i32);
void ScreenFade_StartTowardFull(void *, i32, i32, i32);
u8 *SceneContext_GetTaskQueue(void *);
void SceneContext_UpdateFrame(void *);
void SceneContext_InputUpdateKeys(void *);
u32 SceneContext_InputGetNewKeys(void *);
void func_080C90D0(void *);
void func_080C8A2C(void *, u32);
i32 func_0800F970(void *, i32);
i32 func_0800B3F0(void *, i32);
u8 func_0800DBF0(void *);
i32 func_0800DB10(u8 *);
i32 func_0800DC28(void *);
void func_080CA3B0(void *, char *);
void func_08050BDC(void *, i32);
void func_08050BE8(void *);
i32 func_0800F9DC(void *, i32);
i32 func_0800B454(void *, i32);
void func_0804E98C(i32, char *, i32);
i32 func_0800F75C(void *);
i32 func_0800B8F0(void *, i32);
void func_080CA0A4(void *, i32, i32, i32);
void func_0800DB0C(u8 *, i32);
char *func_0800DB14(u8 *);
u32 func_080D3330(char *);
void func_080D314C(void *, void *, i32);
void func_080CA3FC(void *, void *);
void func_0809A6F8(void *, i32);
void func_080C7F74(void *);
void func_0800ED00(void *);
void func_0800DF30(u8 *, i32);
void func_0800F3C8(void *, u8);
u32 func_0800FDA4(void *, i32, u32);
u32 func_0800FEA8(void *, i32, u32);
void func_0800BA88(void *, i32, u32);
void func_0800B588(void *, i32, u32);
void func_080D31B0(void *, void *, i32);
void func_08075824(void *, i32, i32);
void func_080CA304(void *);
void func_080CA19C(void *);
void func_0800DBC0(void *, u8, u32);
void func_0800DC3C(void *, u32);

#define BASE (*(u8 **)(p + 8))
#define CUR (*(i32 *)(p + 0x10))
#define WIN (*(u8 **)(p + 0x1C))
#define STATE (*(u32 *)(p + 0x708))
#define SLOTS ((i32 *)(p + 0x2A8))

/* std::min(200u, days) by reference; the compare must keep 200 in a register. */
static inline u32 *umin(u32 *a, u32 *b) { return *a > *b ? b : a; }
static inline i32 small(i32 k) { return k <= 2; }
/* returning i32 keeps the signed compare (bgt) of the 2-bit field */
static inline i32 season(u8 *q) { return ((KindX *)(q + 0x11))->kind; }
static inline i32 ge(u32 a, u32 *b) { return a >= *b; }
/* (x != 0) as the ROM's rsbs/orrs/lsrs store-flag */
static inline i32 busy(OwnX **o) { i32 x = (*o)->a; return ((0u - (u32)x) | (u32)x) >> 31; }
static inline void push(i32 k, VecX *v)
{
    if (v->n <= 39) {
        i32 *d = (i32 *)((u8 *)v + (v->n * 4 + 4));
        if (d)
            *d = k;
        v->n++;
    }
}
static inline i32 *at(VecX *v, i32 i) { return (i32 *)((u8 *)v + (i * 4 + 4)); }
static inline void erase(VecX *v, i32 *pos)
{
    if (v->n) {
        i32 *end = (i32 *)((u8 *)v + (v->n * 4 + 4));
        i32 *nx = pos + 1;
        if (nx != end) {
            if (end != nx)
                func_080D31B0(pos, nx, (u8 *)end - (u8 *)nx);
        }
        v->n--;
    }
}
static inline void append(char *dst, char *src)
{
    u32 len = func_080D3330(dst);
    char *end = dst + len;
    u32 room = 99 - len;
    if (room) {
        u32 n = func_080D3330(src);
        if (n > room)
            n = room;
        func_080D314C(end, src, n);
        end[n] = 0;
    }
}
#define HCOPY(p) ((char*)((u32)(p)+((u32)(u16)(u32)(p)>>16)))
static inline void append2(char *dst, char *s1, char *s2)
{
    u32 len = func_080D3330(dst);
    char *end = dst + len;
    u32 room = 99 - len;
    if (room) {
        u32 n = func_080D3330(s1);
        if (n > room)
            n = room;
        func_080D314C(end, s2, n);
        end[n] = 0;
    }
}
static inline OwnX *ctor(OwnX *o, u8 *arg)
{
    o->a = 0;
    o->b = 0;
    o->vt = (void **)D_080E4FC0;
    ScreenFade_StateConstruct(o->sub, arg);
    return o;
}
static inline i32 same2(u8 *t, PairX *pr) { return func_0800DB10(t) == pr->id; }

/* The ROM's stack layout (C++ block-scoped locals): pinned with one frame struct. */
typedef struct { u16 h; struct { u8 q[3]; } e[0]; OwnX *obj; } FrameA;
typedef struct { u8 v; } __attribute__((packed)) B1;
void func_0807F430(u8 *p)
{
    FrameA FA;
    char Fbuf[16];
    u32 lim, days, lim2, days2;
    B1 rec;
    PairX pair;
    B1 t1, t2, it, t3, it2, t4;
    i32 ok;
    i32 row;
    u8 *q;
    OwnX *tmp;
    i32 done;

    SceneContext_SetDisplayFlagAndWait(p);
    func_080C7FC4(p);

    ok = 1;
    {
        u8 *date = BASE;
        lim = 200;
        days = ((DateX *)(date + 0x10))->week * 7 + ((DateX *)(date + 0x10))->day;
        if (*umin(&lim, &days) == 1 && season(date) <= 1)
            ok = 0;
    }
    if (func_0800E920(BASE + 0x1BD8))
        ok = 0;
    if (ok)
        push(0,(VecX *)(p + 0x2A4));

    ok = 1;
    {
        u8 *date = BASE;
        lim2 = 200;
        days2 = ((DateX *)(date + 0x10))->week * 7 + ((DateX *)(date + 0x10))->day;
        if (*umin(&lim2, &days2) == 1 && season(date) <= 1)
            ok = 0;
        if (!(u8)func_0800F170(BASE + 0x1C2C)) {
            if (func_0800F1E4(BASE + 0x1C2C) == 1) {
                rec.v = func_0800F238(BASE + 0x1C2C);
                if (func_0800DF34(&rec.v) == 0x5E)
                    ok = 0;
            }
        }
    }
    if (func_0800F6F4(BASE + 0x1C38, 0x5E) != -1)
        ok = 0;
    if (func_0800C040(BASE + 0x1F4)) {
        if (func_0800BA24(func_0800C040(BASE + 0x1F4), 0x5E) != -1)
            ok = 0;
    }
    if (ok)
        push(1,(VecX *)(p + 0x2A4));

    {
        i32 ok3;
        {
            i32 x = (i32)func_0800C040(BASE + 0x1F4);
            ok3 = (u32)(-x | x) >> 31;
        }
        if (BASE[0x21C7] & 8)
            ok3 = 0;
        if (ok3)
            push(2,(VecX *)(p + 0x2A4));
    }
    push(3,(VecX *)(p + 0x2A4));
    push(4,(VecX *)(p + 0x2A4));
    push(5,(VecX *)(p + 0x2A4));
    push(6,(VecX *)(p + 0x2A4));
    push(7,(VecX *)(p + 0x2A4));
    push(8,(VecX *)(p + 0x2A4));
    push(9,(VecX *)(p + 0x2A4));

    row = func_0807F250(p);
    func_080758E4(WIN, *(i16 *)(p + 0xC));
    func_08075A80(WIN, (row + 8) << 3);
    func_0807F1EC(p, CUR);
    {
        u8 *t = SceneContext_GetDisplayRegs(p);
        *(u16 *)&FA.h = 63;
        *(u16 *)(t + 0x50) = FA.h;
    }

    tmp = func_080005D4(16);
    FA.obj = ctor(tmp, SceneContext_GetDisplayRegs(p));
    ScreenFade_StartTowardZero(FA.obj->sub, 0x889, 1, 1);
    {u8 *dispatch = SceneContext_GetTaskQueue(p);
    ((void (*)(void *, void *))(*(void ***)(dispatch + 8))[4])(dispatch, FA.obj);}

    done = 0;
top:
    {
        SceneContext_UpdateFrame(p);
        SceneContext_InputUpdateKeys(p);
        if (!busy(&FA.obj)) {
            if (done)
                goto out;
            switch (STATE) {
            case 0:
                if (*(i32 *)(p + 0x14) != CUR)
                    func_0807F1EC(p, CUR);
                if (p[0x6A1]) {
                    i32 kind;
                    PairX *pp;
                    i32 val;
                    i32 a, b, c, d, total;
                    u32 *money;
                    u8 *q;
                    kind = SLOTS[CUR];
                    *(volatile PairX *)&pair = *(PairX *)((u8 *)D_080FDBF0 + kind * 8);
                    { PairX *t = &pair; val = t->value; }
                    a = 0;
                    b = 0;
                    d = 0;
                    c = 0;
                    q = BASE + 0x1C38;
                    {
                    i32 sm = 0;
                    pp = &pair;
                    if (kind <= 2)
                        sm = 1;
                    if (!sm) {
                        b = func_0800F970(q, pair.id);
                        total = func_0800B3F0(BASE + 0x380, pair.id);
                        if ((u8)func_0800DC14(BASE + 0x1C34))
                            a = 99;
                        else {
                            t1.v = func_0800DBF0(BASE + 0x1C34);
                            if (same2(&t1.v, &pair))
                                a = 99 - func_0800DC28(BASE + 0x1C34);
                        }
                        total = b + total + a;
                        if (total == 0) {
                            func_080CA3B0(p, D_080FDC40);
                            func_08050BDC(p + 0x348, 0x74);
                            STATE = 2;
                        }
                        b = func_0800F9DC(BASE + 0x1C38, pair.id);
                        d = func_0800B454(BASE + 0x380, pair.id);
                        if (!(u8)func_0800DC14(BASE + 0x1C34)) {
                            t2.v = func_0800DBF0(BASE + 0x1C34);
                            if (same2(&t2.v, &pair))
                                c = func_0800DC28(BASE + 0x1C34);
                        }
                        func_0804E98C(b + c + d, Fbuf, 7);
                    } else {
                        total = func_0800F75C(q);
                        if (func_0800C040(BASE + 0x1F4))
                            d = func_0800B8F0(func_0800C040(BASE + 0x1F4), pair.id);
                        if ((u8)func_0800F170(BASE + 0x1C2C))
                            b = 1;
                        total = total + d + b;
                        if (total == 0) {
                            func_080CA3B0(p, D_080FDC84);
                            func_08050BDC(p + 0x348, 0x74);
                            STATE = 2;
                        }
                    }
                    }
                    money = (u32 *)(BASE + 0x1AA8);
                    if (ge(*money, (u32 *)&pp->value)) {
                        if (total) {
                            if (!small(SLOTS[CUR])) {
                                char *s, *t;
                                func_080CA0A4(p + 0x684, val, total, 5);
                                STATE = 3;
                                func_0800DB0C(&it.v, pair.id);
                                s = (char *)(p + 0x6A4);
                                *s = 0;
                                {char *nm = func_0800DB14(&it.v); t = HCOPY(s); append2(t, HCOPY(nm), nm);}
                                append(t, D_080FDCC8);
                                append(t, D_08118A10);
                                append(t, Fbuf);
                                append(t, D_081189FC);
                                func_080CA3FC(p, p + 0x6A4);
                            } else {
                                u32 count, n;
                                i32 flag;
                                VecX *v;
                                i32 *e;
                                count = 1;
                                flag = 1;
                                func_0809A6F8(money, pp->value);
                                func_080C7F74(p);
                                if (pair.id == 0x35)
                                    func_0800ED00(BASE + 0x1BD8);
                                if ((u8)func_0800F170(BASE + 0x1C2C)) {
                                    u8 *article;
                                    count = 0;
                                    article = BASE + 0x1C2C;
                                    func_0800DF30(&t3.v, pair.id);
                                    func_0800F3C8(article, t3.v);
                                    flag = 0;
                                }
                                if (count) {
                                    n = func_0800FDA4(BASE + 0x1C38, pair.id, count);
                                    if (count > n)
                                        flag = 0;
                                    if (n) {
                                        func_0800BA88(func_0800C040(BASE + 0x1F4), pair.id, n);
                                        if (flag)
                                            func_080CA3B0(p, D_080FDCD0);
                                        else
                                            func_080CA3B0(p, D_080FDD4C);
                                        goto shown0;
                                    }
                                }
                                func_080CA3B0(p, D_080FDDCC);
                            shown0:
                                func_08050BDC(p + 0x348, 0x73);
                                STATE = 1;
                                v = (VecX *)(p + 0x2A4);
                                if (*at(v, CUR) == 2) {
                                    ((BitsX *)(BASE + 0x218C))->f++;
                                    do { BASE[0x21C7] |= 8; } while (0);
                                }
                                e = at(v, CUR);
                                if ((u32)*e <= 2) {
                                    i32 y;
                                    erase(v, e);
                                    row = func_0807F250(p);
                                    func_08075A80(WIN, (row + 8) << 3);
                                    q = WIN;
                                    y = *(i16 *)(q + 0xC);
                                    func_08075824(q, y / 8, (y + 256) / 8);
                                }
                                p[0x70C] = 1;
                            }
                        }
                    } else {
                        func_080CA3B0(p, D_080FDDEC);
                        func_08050BDC(p + 0x348, 0x74);
                        STATE = 2;
                    }
                } else if ((u16)SceneContext_InputGetNewKeys(p) & 2) {
                    if (p[0x70C]) {
                        func_080CA3B0(p, D_080FDE28);
                        func_08050BDC(p + 0x348, 0x73);
                    } else {
                        func_080CA3B0(p, D_080FDE5C);
                        func_08050BDC(p + 0x348, 0x74);
                    }
                    STATE = 4;
                }
                *(i32 *)(p + 0x14) = CUR;
                func_080C8A2C(p, *(u32 *)(p + 0x2A4));
                break;
            case 1:
                if (*(i32 *)(p + 0x350) == 3) {
                    func_080CA3B0(p, D_080FDE84);
                    func_08050BDC(p + 0x348, 0x72);
                    STATE = 2;
                }
                break;
            case 2:
                if (*(i32 *)(p + 0x350) == 3) {
                    func_08050BE8(p + 0x348);
                    STATE = 0;
                    *(i32 *)(p + 0x14) = -1;
                }
                break;
            case 3:
                if (SceneContext_InputGetNewKeys(p) & 1) {
                    u32 count, n;
                    i32 flag;
                    u8 *q = p + 0x684;
                    count = *(u32 *)(q + 0x14);
                    flag = 1;
                    func_080CA304(q);
                    func_0807F1EC(p, CUR);
                    *(volatile PairX *)&pair = *(PairX *)((u8 *)D_080FDBF0 + SLOTS[CUR] * 8);
                    func_0809A6F8(BASE + 0x1AA8, pair.value * count);
                    func_080C7F74(p);
                    if ((u8)func_0800DC14(BASE + 0x1C34)) {
                        do {
                        u8 *st = BASE + 0x1C34;
                        func_0800DB0C(&it2.v, pair.id);
                        func_0800DBC0(&FA.h, it2.v, count);
                        func_080D314C(st, &FA.h, 2);
                        } while (0);
                        count = 0;
                    } else {
                        t4.v = func_0800DBF0(BASE + 0x1C34);
                        if (same2(&t4.v, &pair)) {
                            n = 99 - func_0800DC28(BASE + 0x1C34);
                            if (count > n) {
                                func_0800DC3C(BASE + 0x1C34, n);
                                count -= n;
                                if (n)
                                    flag = 0;
                            } else {
                                func_0800DC3C(BASE + 0x1C34, count);
                                count = 0;
                            }
                        }
                    }
                    if (count) {
                        u32 m = func_0800FEA8(BASE + 0x1C38, pair.id, count);
                        if (count > m)
                            flag = 0;
                        if (m) {
                            func_0800B588(BASE + 0x380, pair.id, m);
                            if (flag)
                                func_080CA3B0(p, D_080FDEA4);
                            else
                                func_080CA3B0(p, D_080FDF18);
                            goto shown3;
                        }
                    }
                    func_080CA3B0(p, D_080FDDCC);
                shown3:
                    func_08050BDC(p + 0x348, 0x73);
                    STATE = 1;
                    p[0x70C] = 1;
                } else if ((u16)SceneContext_InputGetNewKeys(p) & 2) {
                    func_080CA304(p + 0x684);
                    STATE = 0;
                    func_0807F1EC(p, CUR);
                } else {
                    u8 *w = p + 0x684;
                    if (w[8])
                        func_080CA19C(w);
                }
                break;
            case 4:
                if (*(i32 *)(p + 0x350) == 3) {
                    if (!busy(&FA.obj)) {
                        STATE = 0;
                        done = 1;
                        { i32 id = 0x889; ScreenFade_StartTowardFull(FA.obj->sub, id, 1, 1); }
                        {u8 *d = SceneContext_GetTaskQueue(p);
                        ((void (*)(void *, void *))(*(void ***)(d + 8))[4])(d, FA.obj);}
                    }
                }
                break;
            }
        }
        func_080C90D0(p);
        goto top;
    }
out:
    ((void (*)(void *, i32))FA.obj->vt[3])(FA.obj, 3);
}
