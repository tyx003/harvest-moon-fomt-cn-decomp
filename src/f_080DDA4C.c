/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PaletteHandleSet_Init func_08007714
#define TilePaletteManager_PaletteHandleSet_Destroy func_0800771C
#define TilePaletteManager_TileHandleSet_Init func_08008364
#define TilePaletteManager_TileHandleSet_Destroy func_0800836C
#define SceneContext_GetDisplayRegs func_08008920
#define SoundManager_PlaySongById func_08008B74
#define SoundManager_Unresolved_08008B90 func_08008B90
#define SoundManager_Unresolved_08008BB8 func_08008BB8
#define SoundManager_PlayerStop func_08008BE8
#define SoundManager_Unresolved_08008CD8 func_08008CD8
#define SoundManager_StopAllPlayers func_08008DF0
#define ScreenFade_StartTowardZero func_08009354
#define ScreenFade_StartTowardFull func_08009380
#include "prelude.h"
#undef EC
extern u8 D_080F11FC[];
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern void *func_080005D4(u32);
extern void TilePaletteManager_TileHandleSet_Init(i32 *);
extern void TilePaletteManager_TileHandleSet_Destroy(i32 *, i32);
extern void TilePaletteManager_PaletteHandleSet_Init(i32 *);
extern void TilePaletteManager_PaletteHandleSet_Destroy(i32 *, i32);
extern void *func_08050A4C(void *, i32, i32, i32, i32, i32 *, i32 *);
extern void func_08050A98(void *, i32);
extern i32 func_08050AC0(void *);
extern void func_08050AE8(void *);
extern void func_08050B00(void *);
extern void func_08050B40(void *, u8 *, i32);
extern void func_08050BBC(void *, u8 *, u8 *, u8 *, u8 *, u8 *, u8 *);
extern void func_08050B98(void *, u8 *, u8 *, u8 *, u8 *, u8 *, u8 *, u8 *);

typedef struct { u32 data[100]; u32 n; } Stack;
typedef struct { u8 pad[16]; u32 count; u32 *offs; u8 *base; } StrTab;
#define STACK ((Stack *)(self + 0x30))
#define TBL ((StrTab *)(self + 12))
#define STATE (*(i32 *)(self + 0x364))
#define WIN (*(void **)(self + 0x36C))
#define EMPTY ((u8 *)D_080F11FC)

static inline u32 Pop(Stack *s)
{
    u32 i = s->n * 4 - 4;
    u32 v = *(u32 *)((u8 *)s->data + i);
    if (s->n != 0)
        s->n--;
    return v;
}
static inline u8 *Str(StrTab *t, u32 i)
{
    if (i <= t->count)
        return t->base + t->offs[i];
    return EMPTY;
}
static inline i32 *inline_fn(i32 *arg0) { return (i32 *)((u8 *)arg0 + 4); }
static inline void ctorB(i32 *p) { TilePaletteManager_PaletteHandleSet_Init(p); }
static inline void dtorB(i32 *p, i32 k) { TilePaletteManager_PaletteHandleSet_Destroy(p, k); }
static inline void resetWin(void **h, void *created)
{
    void **slot = h;
    void *obj = created;
    if (obj != *slot && *slot != NULL)
        func_08050A98(*slot, 3);
    *slot = obj;
}
static inline void NewWin1(void **h)
{
    struct{i32 v; struct{u8 q[3];} e[0];} a_,b_;
    u8 pad[8]; void *padp = pad;
    void *m = func_080005D4(4);
    TilePaletteManager_TileHandleSet_Init(&a_.v);
    ctorB(&b_.v);
    resetWin(h, func_08050A4C(m, 0, 0x1F, 0, 1, &a_.v, inline_fn(&a_.v)));
    dtorB(&b_.v, 2);
    TilePaletteManager_TileHandleSet_Destroy(&a_.v, 2);
}
static inline void NewWin(void **h, i32 x)
{
    struct{i32 v; struct{u8 q[3];} e[0];} a_,b_;
    u8 pad[8]; void *padp = pad;
    void *m = func_080005D4(4);
    TilePaletteManager_TileHandleSet_Init(&a_.v);
    ctorB(&b_.v);
    resetWin(h, func_08050A4C(m, 0, 0x1F, 0, x, &a_.v, inline_fn(&a_.v)));
    dtorB(&b_.v, 2);
    TilePaletteManager_TileHandleSet_Destroy(&a_.v, 2);
}
static inline i32 Say(u8 *self, u8 *a, u8 *b, u8 *c, u8 *d, u8 *e)
{
    void *w = WIN;
    if (w == NULL) return 0;
    if (b == NULL) return 0;
    if (c == NULL) return 0;
    if (d == NULL)
        func_08050BBC(w, a, b, c, 0, 0, 0);
    else if (e == NULL)
        func_08050BBC(w, a, b, c, d, 0, 0);
    else
        func_08050BBC(w, a, b, c, d, e, 0);
    return 1;
}
static inline i32 Ask(u8 *self, u8 *a, u8 *b, u8 *c, u8 *d, u8 *e, u8 *f)
{
    void *w = WIN;
    if (w == NULL) return 0;
    if (a == NULL) return 0;
    if (b == NULL) return 0;
    if (c == NULL)
        func_08050B98(w, a, b, 0, 0, 0, 0, 0);
    else if (d == NULL)
        func_08050B98(w, a, b, c, 0, 0, 0, 0);
    else if (e == NULL)
        func_08050B98(w, a, b, c, d, 0, 0, 0);
    else if (f == NULL)
        func_08050B98(w, a, b, c, d, e, 0, 0);
    else
        func_08050B98(w, a, b, c, d, e, f, 0);
    return 1;
}
#define POP(v) { Stack *s_ = STACK; u32 i_ = s_->n * 4 - 4; v = *(u32 *)((u8 *)s_->data + i_); if (s_->n != 0) s_->n--; }
extern void ScreenFade_StartTowardFull(void *, i32, i32, i32);
extern void ScreenFade_StartTowardZero(void *, i32, i32, i32);
extern u16 *SceneContext_GetDisplayRegs(void *);
extern void SoundManager_PlaySongById(void *, u16);
extern void SoundManager_Unresolved_08008B90(void *, u16);
extern void SoundManager_Unresolved_08008BB8(void *, u16);
extern void SoundManager_PlayerStop(void *);
extern i32 SoundManager_Unresolved_08008CD8(void *);
extern void SoundManager_StopAllPlayers(void);
typedef struct { u32 map:10; u16 x:16; u16 y:16; } __attribute__((packed, aligned(2))) Pos;
#define OBJ (*(u8 **)(self + 0x368))
#define VT(o) (*(u8 **)(o))
static inline void *FindFree(void ***v)
{
    void **it = v[0];
    void **end = v[1];
    for (; it != end; ++it)
        if (!(u8)SoundManager_Unresolved_08008CD8(*it))
            return *it;
    return *(end - 1);
}
#define FADE_SEL(a, mode, flag, R) \
        switch (a) { \
        case 0: mode = 2; flag = 0; break; \
        case 1: mode = 1; flag = 0; break; \
        case 2: mode = 2; flag = 1; break; \
        case 3: mode = 1; flag = 1; break; \
        case 4: mode = 0; flag = 1; break; \
        default: goto R; \
        }
#define SPEED_SEL(b, k, R) \
        switch (b) { \
        case 0: k = 0x1112; break; \
        case 1: k = 0x889; break; \
        case 2: k = 0x444; break; \
        default: goto R; \
        }
static inline void Snd(void *p, i32 a, u16 id)
{
    switch (a) {
    case 0: SoundManager_PlaySongById(p, id); break;
    case 1: SoundManager_Unresolved_08008B90(p, id); break;
    case 2: SoundManager_Unresolved_08008BB8(p, id); break;
    }
}
extern void *func_080D314C(void *, const void *, u32);
extern void func_08031EB0(void *, void *);
extern void func_08032174(void *, i32);
extern void func_08032184(void *, u32);
extern void func_08031F2C(void *, u32);
extern void func_08031F44(void *, u32);
extern void func_0803209C(void *, i32, i32);
extern void func_080320D0(void *, i32, i32);
extern void func_0801FCCC(void *, i32);
extern void func_08032118(void *, i32, u8);
extern void func_0803215C(void *);
extern i32 func_0803EB60(void *, i32);
extern u32 D_080F8230[];
extern void func_08009FD0(void *, u32, u32, u32);
extern void func_0801FC0C(void *, i32, i32, i32);
extern void func_0800DC88(void *, u32);
extern i32 func_0800DCC0(void *);
extern void func_0800DF30(void *, u32);
extern i32 func_0800DF64(void *);
typedef struct { Pos pos; u8 dir; } Loc;
#define GETACTOR(obj, id) ((*(u8 *(**)(void *, u32))(VT(obj) + 64))(obj, id))
#define VT20(p) (*(u8 **)((u8 *)(p) + 20))
static inline void Push(Stack *s, u32 v)
{
    u32 n = s->n;
    if (n <= 99) {
        s->data[n] = v;
        s->n = n + 1;
    }
}
static inline void Warp(u8 *actor, Pos *pos, u8 dir)
{
    Loc loc;
    func_080D314C(&loc.pos, pos, 6);
    loc.dir = dir;
    func_08031EB0(actor, &loc);
    (*(void (**)(void *))(VT20(actor) + 32))(actor);
}
static inline void PosSet(Pos *p, u32 map, u32 x, u32 y)
{
    p->map = map;
    p->x = x;
    p->y = y;
}
static inline void Warp2(u8 *actor, u32 map, u32 x, u32 y, u32 dir)
{
    Loc loc;
    Pos pos;
    PosSet(&pos, map, x, y);
    { Loc *lp = &loc; func_080D314C(&lp->pos, &pos, 6); lp->dir = dir; }
    func_08031EB0(actor, &loc);
    (*(void (**)(void *))(VT20(actor) + 32))(actor);
}
static inline void VPos(u8 *obj, u32 a, u32 b, u32 c)
{
    Pos pos;
    u8 *slot = VT(obj) + 0xB0;
    PosSet(&pos, a, b, c);
    (*(void (**)(void *, Pos *))slot)(obj, &pos);
}
static inline i32 FoodId(u32 a)
{
    struct { u8 b[3]; } f;
    func_0800DC88(&f, a);
    return func_0800DCC0(&f);
}
#define MOVE3(FN, CX) { u32 c, b, a; u8 *actor; POP(c); POP(b); POP(a); actor = GETACTOR(OBJ, a); if (actor != NULL) FN(actor, b, CX); break; }
#define VCALL1(OFF) { u32 a; u8 *obj; a = Pop(STACK); obj = OBJ; (*(void (**)(void *, u32))(VT(obj) + OFF))(obj, a); break; }
i32 func_080DDA4C(u8 *arg0, i32 arg1)
{
    u8 *self = arg0 - 12;
    i32 xs;
    switch (arg1) {
    case 31: {
        void *cur = WIN;
        void **h = &WIN;
        if (cur == NULL) {
            if (!self[0x3A0])
                NewWin1(h);
            else
                NewWin(h, (i32)cur);
        }
        if (func_08050AC0(*h) != 3) {
            func_08050AE8(*h);
            STATE = 2;
        }
        return 1;
    }
    case 32:
        if (WIN != NULL) {
            func_08050B00(WIN);
            STATE = 3;
        }
        return 1;
#define SPEAK(K) { u32 v; u8 *s; v = Pop(STACK); s = Str(TBL, v); if (WIN != NULL) { func_08050B40(WIN, s, K); STATE = 4; } }
    case 34: SPEAK(0x40) return 1;
    case 35: SPEAK(0) return 1;
    case 33: SPEAK(0x100) return 1;
    case 36: {
        u32 c, b, a; POP(c); POP(b); POP(a);
        if (Say(self, Str(TBL, a), Str(TBL, b), Str(TBL, c), 0, 0)) STATE = 7;
        return 1;
    }
    case 37: {
        u32 d, c, b, a; POP(d); POP(c); POP(b); POP(a);
        if (Say(self, Str(TBL, a), Str(TBL, b), Str(TBL, c), Str(TBL, d), 0)) STATE = 7;
        return 1;
    }
    case 38: {
        u32 e, d, c, b, a; POP(e); POP(d); POP(c); POP(b); POP(a);
        if (Say(self, Str(TBL, a), Str(TBL, b), Str(TBL, c), Str(TBL, d), Str(TBL, e))) STATE = 7;
        return 1;
    }
    case 39: {
        u32 b, a; POP(b); POP(a);
        if (Ask(self, Str(TBL, a), Str(TBL, b), 0, 0, 0, 0)) STATE = 7;
        return 1;
    }
    case 40: {
        u32 c, b, a; POP(c); POP(b); POP(a);
        if (Ask(self, Str(TBL, a), Str(TBL, b), Str(TBL, c), 0, 0, 0)) STATE = 7;
        return 1;
    }
    case 41: {
        u32 d, c, b, a; POP(d); POP(c); POP(b); POP(a);
        if (Ask(self, Str(TBL, a), Str(TBL, b), Str(TBL, c), Str(TBL, d), 0, 0)) STATE = 7;
        return 1;
    }
    case 42: {
        u32 e, d, c, b, a; POP(e); POP(d); POP(c); POP(b); POP(a);
        if (Ask(self, Str(TBL, a), Str(TBL, b), Str(TBL, c), Str(TBL, d), Str(TBL, e), 0)) STATE = 7;
        return 1;
    }
    case 43: {
        u32 f, e, d, c, b, a; POP(f); POP(e); POP(d); POP(c); POP(b); POP(a);
        if (Ask(self, Str(TBL, a), Str(TBL, b), Str(TBL, c), Str(TBL, d), Str(TBL, e), Str(TBL, f))) STATE = 7;
        return 1;
    }
    case 54:
        {
            Stack *s = STACK;
            u32 v = *(u32 *)((u8 *)s->data + (s->n * 4 - 4)); *(u16 *)(self + 0x398) = v;
            if (s->n != 0) s->n--;
        }
        STATE = 8;
        return 1;
    case 51: {
        i32 b; u32 a; i32 mode, flag, k;
        POP(b); POP(a);
        FADE_SEL(a, mode, flag, ret51)
        SPEED_SEL(b, k, ret51)
        ScreenFade_StartTowardFull(*(void **)(self + 0x370), k, mode, flag);
        STATE = 5;
        self[0x3A0] = 0;
        { u32 v = mode == 2; self[0x3A1] = v; }
        ret51: return 1;
    }
    case 52: {
        i32 b; u32 a; i32 mode, flag, k; u8 *d;
        POP(b); POP(a);
        FADE_SEL(a, mode, flag, ret52)
        SPEED_SEL(b, k, ret52)
        ScreenFade_StartTowardZero(*(void **)(self + 0x370), k, mode, flag);
        STATE = 6;
        self[0x3A0] = 0;
        { u32 v = mode == 2; self[0x3A1] = v; }
        d = self + 4;
        *SceneContext_GetDisplayRegs(d) = *SceneContext_GetDisplayRegs(d) | 0xE00;
        if (mode == 1)
            { u16 *q = SceneContext_GetDisplayRegs(d) + 40; *q = SceneContext_GetDisplayRegs(d)[40] | 0x80; }
        else
            { u16 *q = SceneContext_GetDisplayRegs(d) + 40; *q = SceneContext_GetDisplayRegs(d)[40] | 0xC0; }
        ret52: return 1;
    }
    case 22: {
        u32 c, b, a;
        POP(c); POP(b); POP(a);
        VPos(OBJ, a, b, c);
        break;
    }
    case 23: {
        u32 c, b, a; u8 *obj;
        POP(c); POP(b); POP(a);
        obj = OBJ;
        (*(void (**)(void *, u32, u32, u32))(VT(obj) + 36))(obj, a, b, c);
        break;
    }
    case 24: {
        u8 *obj = OBJ;
        if (!(*(u8 (**)(void *))(VT(obj) + 40))(obj))
            STATE = 10;
        return 1;
    }
    case 25: {
        u32 b, a;
        POP(b); POP(a);
        Snd(self + 0x374, a, b);
        break;
    }
    case 26:
        SoundManager_PlayerStop(self + 0x374);
        break;
    case 27: {
        u32 b, a; void *p;
        POP(b); POP(a);
        p = FindFree((void ***)(self + 0x388));
        Snd(p, a, b);
        break;
    }
    case 28:
        SoundManager_StopAllPlayers();
        break;
    case 2: {
        u32 d, c, b, a; u8 *actor;
        POP(d); POP(c); POP(b); POP(a);
        actor = GETACTOR(OBJ, a);
        if (actor == NULL) break;
        Warp2(actor, (*(i32 (**)(void *))(VT(OBJ) + 20))(OBJ), b, c, d);
        break;
    }
    case 323: {
        u32 c, b, a; u8 *actor;
        POP(c); POP(b); POP(a);
        actor = GETACTOR(OBJ, a);
        if (actor == NULL) break;
        func_08032174(actor, b);
        func_08032184(actor, c);
        break;
    }
    case 3: {
        u32 a; u8 *actor;
        a = Pop(STACK);
        actor = GETACTOR(OBJ, a);
        xs = 0;
        if (actor != NULL) xs = *(i32 *)(actor + 8);
    shr16:
        do { Push(STACK, xs >> 16); } while (0);
        break;
    }
    case 4: {
        u32 a; u8 *actor;
        a = Pop(STACK);
        actor = GETACTOR(OBJ, a);
        xs = 0;
        if (actor != NULL) xs = *(i32 *)(actor + 12);
        goto shr16;
    }
    case 5: {
        u32 b, a; u8 *actor;
        POP(b); POP(a);
        actor = GETACTOR(OBJ, a);
        if (actor == NULL) break;
        if (actor[32] == b) break;
        func_08031F2C(actor, b);
        break;
    }
    case 6: {
        u32 a; u8 *actor; u32 v;
        a = Pop(STACK);
        actor = GETACTOR(OBJ, a);
        if (actor != NULL) v = actor[32]; else v = 0;
        Push(STACK, v);
        break;
    }
    case 8: MOVE3(func_0803209C, c << 16)
    case 10: MOVE3(func_080320D0, c << 16)
    case 9: MOVE3(func_0803209C, c)
    case 11: MOVE3(func_080320D0, c)
    case 12: {
        u32 a; u8 *actor;
        a = Pop(STACK);
        actor = GETACTOR(OBJ, a);
        *(u8 **)(self + 0x39C) = actor;
        if (actor != NULL) STATE = 9;
        return 1;
    }
    case 13: {
        u32 b, a; u8 *actor;
        POP(b); POP(a);
        actor = GETACTOR(OBJ, a);
        if (actor == NULL) break;
        if (*(u16 *)(actor + 34) == b) break;
        func_08031F44(actor, b);
        break;
    }
    case 14:
        if (STACK->n != 0) STACK->n--;
        break;
    case 15: {
        u32 a; u8 *actor;
        a = Pop(STACK);
        actor = GETACTOR(OBJ, a);
        if (actor != NULL) func_0801FCCC(actor, 0x234);
        break;
    }
    case 17: {
        u32 c, b, a; u8 *actor;
        POP(c); POP(b); POP(a);
        actor = GETACTOR(OBJ, a);
        if (actor != NULL) func_08032118(actor, b, c != 0);
        break;
    }
    case 18: {
        u32 a; u8 *actor;
        a = Pop(STACK);
        actor = GETACTOR(OBJ, a);
        if (actor != NULL) func_0803215C(actor);
        break;
    }
    case 55: {
        u32 a;
        a = Pop(STACK);
        func_0803EB60(self + 12, D_080F8230[a]);
        break;
    }
    case 192: {
        u8 *obj = OBJ;
        (*(void (**)(void *))(VT(obj) + 128))(obj);
        break;
    }
    case 191: VCALL1(156)
    case 184: VCALL1(160)
    case 185: VCALL1(172)
    case 318: {
        u32 e, d, c, b, a; u8 *obj; u8 *slot; struct { u32 w; } t;
        POP(e); POP(d); POP(c); POP(b); POP(a);
        obj = OBJ;
        slot = VT(obj) + 180;
        func_08009FD0(&t, c, d, e);
        (*(void (**)(void *, u32, u32, void *))slot)(obj, a, b, &t);
        break;
    }
    case 319: {
        u32 c, b, a; u8 *obj;
        POP(c); POP(b); POP(a);
        obj = OBJ;
        (*(void (**)(void *, u32, u32, u32))(VT(obj) + 184))(obj, a, b, c);
        break;
    }
    case 320: {
        u32 c, b, a; u8 *actor;
        POP(c); POP(b); POP(a);
        actor = GETACTOR(OBJ, c + 98);
        if (actor == NULL) break;
        func_0801FC0C(actor, (*(i32 (**)(void *))(VT(OBJ) + 20))(OBJ), a, b);
        break;
    }
    case 321: {
        u32 a; u8 *actor;
        a = Pop(STACK);
        actor = GETACTOR(OBJ, a + 98);
        if (actor != NULL) func_0801FC0C(actor, 0x234, 0, 0);
        break;
    }
    case 90: {
        u32 a; u8 *p;
        a = Pop(STACK);
        p = GETACTOR(OBJ, 94);
        (*(void (**)(void *, u32))(VT20(p) + 64))(p, a);
        STATE = 11;
        return 1;
    }
    case 71: {
        u32 a; u8 *p; u8 *vt;
        a = Pop(STACK);
        p = GETACTOR(OBJ, 94);
        vt = VT20(p);
        (*(void (**)(void *, u16, i32))(vt + 68))(p, FoodId(a), 0);
        STATE = 11;
        return 1;
    }
    case 322: {
        u32 a; u8 *p;
        a = Pop(STACK);
        p = GETACTOR(OBJ, 94);
        (*(void (**)(void *, u16, i32))(VT20(p) + 68))(p, a, 1);
        STATE = 11;
        return 1;
    }
    case 72: {
        u32 a; u8 *p; u8 *vt; struct { u32 w; } art;
        a = Pop(STACK);
        p = GETACTOR(OBJ, 94);
        vt = VT20(p);
        func_0800DF30(&art, a);
        (*(void (**)(void *, u16, i32))(vt + 68))(p, func_0800DF64(&art), 0);
        STATE = 11;
        return 1;
    }
    case 69: {
        u8 *p = GETACTOR(OBJ, 94);
        (*(void (**)(void *))(VT20(p) + 76))(p);
        STATE = 11;
        return 1;
    }
    case 77: {
        u8 *p = GETACTOR(OBJ, 94);
        (*(void (**)(void *))(VT20(p) + 72))(p);
        STATE = 11;
        return 1;
    }
    }
    return 0;
}
