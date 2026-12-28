#define SceneAudio_RefreshWorldBackgroundMusic func_0801D8EC
#define SceneAudio_IsBackgroundMusicActive func_08016560
/* HMcn semantic names: generated ABI aliases */
#define FieldObjectRuntime_Construct func_08017348
#include "prelude.h"
#include "gbaio.h"

void func_0801A674(void *, u32);
void func_0801EEE0(void *);
void *__builtin_new(i32);
void *func_080005E4(i32);
i32 GetSeason(void *);
void func_0800E904(void *, void *);
i32 SceneAudio_IsBackgroundMusicActive(void *);
void func_08016F8C(void *, void *, i32);
void *D_0801A654(void *, u32);
void func_0801D660(void *);
void func_0801D6DC(void *);
void SceneAudio_RefreshWorldBackgroundMusic(void *);
#define FieldObjectPresentation_RefreshBeachHouseSprite func_0801F070
void FieldObjectPresentation_RefreshBeachHouseSprite(void *);
void func_0801F178(void *);
void func_0801F3A8(void *);
#define FieldObjectPresentation_RefreshWinterAndFireplaceSprites func_0801F510
void FieldObjectPresentation_RefreshWinterAndFireplaceSprites(void *);
#define FieldObjectPresentation_SetWeatherEffect func_0801F85C
void FieldObjectPresentation_SetWeatherEffect(void *, i32);
void *D_0803A8C4(void *, void *);
void func_0803AA0C(void *, i32);
void D_0803AE3C(void *, i32);
i32 func_0809C02C(void *);
u8 D_080A4088(u32, u32, i32, void *);
u8 *GetMapHeader(void *);
void sub_080A4770(void *, void *, i32, i32);
void func_080A5114(void *, void *, void *, u8, i32);
void *func_080AAA00(void *, void *, void *);
void D_080AAD1C(void *, i32);
void func_080AC0AC(void *, void **);

typedef void (*FnI)(void *, i32);
typedef struct { u8 type:2; u8 pad0:6; u8 pad1; u16 id:10; u16 pad2:6; u32 pad3; u16 key; u16 pad4; } Ent175;
typedef struct { u16 *p; u32 aux; } Res175;
typedef struct { u32 w[8]; } Out175;
typedef Res175 (*FnRes175)(void *, u32);
typedef Out175 (*FnOut175)(void *, u32);
typedef struct { u32 *ptr; u8 flag; } Ref175;
typedef struct { u8 a:2; u8 b:6; } Bf175;
typedef struct { u8 b0; u8 a:2; u8 b:6; u8 pad[6]; u32 w; } Arr175;
enum K175 { K175N = -1, K175Z };
#define VT(p, off) (*(void **)(*(u8 **)(p) + (off)))
#define VT36(p, off) (*(void **)(*(u8 **)((u8 *)(p) + 36) + (off)))
#define F(o, t, off) (*(t *)((u8 *)(o) + (off)))
#define HZ(x) (((u32)(u16)(u32)(x))>>16)

static inline Ref175 *init175(Ref175 *p, u32 *v) { p->ptr = v; p->flag = 0; return p; }
static inline void Reset1024(void **slot, void *v) { void *old = *slot; if (v != old && old) func_0803AA0C(old, 3); *slot = v; }
static inline void Reset107C(void **slot, void *v) { void *old = *slot; if (v != old && old) D_0803AE3C(old, 3); *slot = v; }
static inline void Reset107Cc(void **s0, void *v0) { void **slot = s0; void *v = v0; void *old; s0 = 0; old = *slot; if (v != old && old) D_0803AE3C(old, 3); *slot = v; }
static inline void Reset1028(void **slot, void *v) { void *old = *slot; if (v != old && old) D_080AAD1C(old, 3); *slot = v; }
static inline void ResetObj1(void **s0, void *v0) { void **slot = s0; void *v = v0; void *old = *slot; if (v != old && old) ((FnI)VT36(old, 8))(old, 3); *slot = (void *)((u8 *)v + HZ(s0)); v0 = 0; }

void *FieldObjectRuntime_Construct(u8 *o, u8 *arg1, void *arg2, void **arg3, i32 arg4) {
    void *bank;
    i32 fl;
    void **s107;
    u32 sp8[2];
    fl = *(u8 *)&arg4;
    {
        void *t;
        *(u32 *)o = 0x080E5478;
        *(u32 *)o = 0x080E5304;
        t = *arg3; *arg3 = 0; bank = t;
        func_080AC0AC(o + 4, &bank);
    }
    F(o, u8 *, 0x1038) = arg1;
    F(o, u8, 0x103C) = 0;
    {
        Ref175 *ref = (Ref175 *)(o + 0x1040);
        u8 *a = F(o, u8 *, 0x1038);
        void **s48;
        ref = init175(ref, (u32 *)(a + 16));
        s48 = (void **)(o + 0x1048);
        *s48 = D_0801A654(o, (*(u32 *)(a + 16) << 11) >> 27);
        {
            u32 w = *ref->ptr;
            F(o, u8, 0x104C) = D_080A4088((w << 11) >> 27, (w << 5) >> 26, GetSeason(F(o, u8 *, 0x1038) + 16), *s48);
        }
    }
    { void **s50 = (void **)(o + 0x1050); *s50 = func_080005E4(0xB000); }
    F(o, void *, 0x1054) = arg2;
    F(o, u32, 0x1058) = 0;
    F(o, u32, 0x105C) = 0;
    F(o, u32, 0x1064) = 0;
    F(o, u32, 0x1068) = 0;
    { u32 *p = &F(o, u32, 0x106C); i32 n = 1; do { *p++ = 0; } while (--n != -1); }
    { u32 *p = &F(o, u32, 0x1074); i32 n = 1; s107 = (void **)(o + 0x107C); do { *p++ = 0; } while (--n != -1); }
    F(o, u32, 0x107C) = 0;
    { Arr175 *p = &F(o, Arr175, 0x1080); i32 n = 3; do { p->a = 0; p->w = 0; p++; } while (--n != -1); }
    { u32 *p = &F(o, u32, 0x10B0); i32 n = 5; do { *p++ = 0; } while (--n != -1); }
    F(o, u8, 0x10C8) = 0;
    {
        void *m = F(o, void *, 4);
        func_0800E904(sp8, F(o, u8 *, 0x1038) + 0x1BD8);
        func_080A5114(m, sp8, F(o, void *, 0x1048), F(o, u8, 0x104C), 30 - F(o, u8, 0x104C));
    }
    if (*F(o, i32 *, 4) != 2) {
        void *buf = F(o, void *, 0x1050);
        u8 *a = F(o, u8 *, 0x1038);
        u8 *a1 = a + 20;
        i32 se = GetSeason(a + 16);
        i32 f = 0;
        if (se == 3) f = 1;
        func_08016F8C(buf, a1, f);
    }
    if (fl && (!(u8)func_0809C02C(F(o, u8 *, 0x1038) + 0x214C) || !(u8)SceneAudio_IsBackgroundMusicActive(F(o, void *, 0x1054))))
        SceneAudio_RefreshWorldBackgroundMusic(o);
    Reset1024((void **)(o + 0x1024), D_0803A8C4(__builtin_new(160), o));
    Reset1028((void **)(o + 0x1028), 0);
    Reset1028((void **)(o + 0x1028), func_080AAA00(__builtin_new(4), o, F(F(o, u8 *, 4), void *, 4)));
    { u32 k = 0; do { func_0801A674(o, k); k++; } while (k <= 99); }
    Reset107Cc(s107, 0);
    if (GetMapHeader(F(F(o, u8 *, 4), void *, 4))[36] == 0) {
        i32 k = *F(o, i32 *, 4);
        i32 *def = (i32 *)(F(o, u8 *, 0x1038) + 8);
        i32 v;
        switch ((enum K175)k) {
        case 0x2C ... 0x2D: v = 0; break;
        case 0x2E: v = 1; break;
        case 0x2F: v = 2; break;
        default: v = *def; break;
        }
        switch (v) {
        case 1: FieldObjectPresentation_SetWeatherEffect(o, 1); break;
        case 2: FieldObjectPresentation_SetWeatherEffect(o, 0); break;
        }
    }
    do { do { do { func_0801EEE0(o); } while (0); } while (0); } while (0);
    do { do { do { func_0801F178(o); } while (0); } while (0); } while (0);
    do { do { do { FieldObjectPresentation_RefreshBeachHouseSprite(o); } while (0); } while (0); } while (0);
    do { do { do { func_0801F3A8(o); } while (0); } while (0); } while (0);
    do { do { do { FieldObjectPresentation_RefreshWinterAndFireplaceSprites(o); } while (0); } while (0); } while (0);
    {
        u8 *e0b = *(u8 **)(MEM_IWRAM + 0x40C);
        u32 i, n6, type;
        void *src;
        Ent175 *entry; Out175 *out;
        i = 0;
        src = o + 0xDE4;
        entry = (Ent175 *)(e0b + 0x4DC);
        do {
            do { do { type = entry->type; } while (0); } while (0);
            if (type == 1 + HZ(out)) {
                if (entry->id == *F(o, u32 *, 4)) {
                    void **slot = (void **)(o + 0x10B0); slot += i;
                    {
                        u8 *obj = __builtin_new(0x4C);
                        { u16 key = entry->key; void **vt; sub_080A4770(obj, o, 2, 27); *(u32 *)(obj + 0x24) = 0x080E546C; out = (Out175 *)(obj + 0x28); vt = *(void ***)src; { Res175 r = ((FnRes175)vt[3])(src, key); { u32 x = *r.p; ((void (*)(Out175 *, void *, u32))vt[4])((Out175 *)((u8 *)out + HZ(x)), src, x); } } obj[0x48] = type; }
                        ResetObj1(slot, obj);
                    }
                }
            }
            do { do { entry++; } while (0); } while (0);
            i++;
            n6 = 6;
        } while (i < n6);
    }
    if (arg1[0x34C4] != 0) {
        func_0801D660(o);
        func_0801D6DC(o);
    }
    {
        u8 *p = *arg3;
        if (p) ((FnI)VT(p + 0x90, 8))(p, 3);
    }
    return o;
}
