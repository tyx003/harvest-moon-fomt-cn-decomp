#define SceneAudio_RefreshWorldBackgroundMusic func_0801D8EC
#define SceneAudio_IsBackgroundMusicActive func_08016560
/* HMcn semantic names: generated ABI aliases */
#define FieldMapTransition_ChangeMap func_08019980
#define DmaTransfer_CopyMemoryDma3 func_08008E6C
#define FieldObjectAndCollision_RepositionBlockedFarmhouseEntities func_0801E410
// WCFLAGS: -fno-exceptions -fno-rtti -fvtable-thunks
#include "prelude.h"
#include "gbaio.h"

extern "C" {
void FieldObjectAndCollision_RepositionBlockedFarmhouseEntities(void *);
void func_0801EEE0(void *);
void *__builtin_new(i32);
void DmaTransfer_CopyMemoryDma3(void *, void *, i32);
i32 SceneAudio_IsBackgroundMusicActive(void *);
void sub_0801A150(void *, u32, u32, i32);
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
u8 *GetMapHeader(void *);
void sub_080A4770(void *, void *, i32, i32);
void func_080A5114(void *, u16 *, void *, u8, i32);
void *func_080AAA00(void *, void *, void *);
void D_080AAD1C(void *, i32);
}
typedef void (*Fn)(void *);
typedef i32 (*FnR)(void *);
typedef void *(*FnP)(void *);
typedef void (*FnI)(void *, i32);
enum K19C { K19N = -1, K19Z };
struct Ent19C { u8 type:2; u8 pad0:6; u8 pad1; u16 id:10; u16 pad2:6; u32 pad3; u16 key; u16 pad4; };
struct Key19C { u16 v:10; };
struct Res19C { u16 *p; u32 aux; struct { u8 q[3]; } e[0]; };
typedef Res19C (*FnRes)(void *, u32);
struct Out19C { u32 w[8]; struct { u8 q[3]; } e[0]; };
typedef Out19C (*FnOut)(void *, u32);
static inline Res19C *const AsRes(Res19C *p) { return p; }
static inline Out19C *const AsOut(u8 *p) { return (Out19C *)p; }
#define VT(p, off) (*(void **)(*(u8 **)(p) + (off)))
#define VT20(p, off) (*(void **)(*(u8 **)((u8 *)(p) + 20) + (off)))
#define VT36(p, off) (*(void **)(*(u8 **)((u8 *)(p) + 36) + (off)))
struct Base19C { u8 raw[36]; Base19C(void *o) { sub_080A4770(this, o, 2, 27); } };
static inline Out19C Get4(void *src, u16 key) { void **vt = *(void ***)src; Res19C r = ((FnRes)vt[3])(src, key); return ((FnOut)vt[4])(src, *r.p); }
struct Obj19C : Base19C { u32 vt; Out19C f40; u8 type;
  static void *operator new(unsigned long n) { return __builtin_new(n); }
  Obj19C(void *o, void *src, u16 key, u8 t) : Base19C(o), vt(0x080E546C), f40(Get4(src, key)) { type = t; } };
static inline void ResetObj(void **slot, void *v) {
    void *old = *slot;
    if (v != old && old) ((FnI)VT36(old, 8))(old, 3);
    *slot = v;
}
static inline void ResetObj2(void **s0, void *v) { void **slot = s0; void *old = *slot; if (v != old && old) ((FnI)VT36(old, 8))(old, 3); *slot = v; s0 = 0; }
static inline void Reset1024(void **slot, void *v) { void *old = *slot; if (v != old && old) func_0803AA0C(old, 3); *slot = v; }
static inline void Reset107C(void **slot, void *v) { void *old = *slot; if (v != old && old) D_0803AE3C(old, 3); *slot = v; }
static inline void Reset1028(void **slot, void *v) { void *old = *slot; if (v != old && old) D_080AAD1C(old, 3); *slot = v; }
extern "C" void FieldMapTransition_ChangeMap(u8 *o, u16 *arg1, u8 flag) {
    void **it, **end;
    Ent19C *e0;
    u32 i, n6, type; void **s107, **b8, **e198;
    {
        it = (void **)(o + 8); end = (void **)(o + 0x198);
        if (it != end) do { void *p = *it; if (p) ((Fn)VT20(p, 20))(p); it++; } while (it != end);
    }
    e0 = (Ent19C *)(*(u8 **)(MEM_IWRAM + 0x40C) + 0x4DC);

    {
        u32 k = 0;
        b8 = (void **)(o + 8); e198 = (void **)(o + 0x198); s107 = (void **)(o + 0x107C);
        u32 n; do { ResetObj((void **)(o + 0x10B0) + k, 0); k++; n = 6; } while (k < n);
    }
    if ((u32)(*arg1 << 22) >> 22 != 2) {
        u8 *m = *(u8 **)(o + 4);
        if (*(i32 *)m == 2) {
            void *dst = *(void **)(o + 0x1050);
            if (dst) DmaTransfer_CopyMemoryDma3(*(void **)(m + 44), dst, 0xB000);
        }
    }
    {

        func_080A5114(*(void **)(o + 4), arg1, *(void **)(o + 0x1048), *(u8 *)(o + 0x104C), 30 - *(u8 *)(o + 0x104C));
    }
    Reset1024((void **)(o + 0x1024), 0);
    { void **sl = s107; Reset107C(sl, 0); }
    Reset1028((void **)(o + 0x1028), 0);
    i = 0;
    do {
        Ent19C *entry = &e0[i]; type = entry->type;
        if (type == 1) {
            u32 id = entry->id;
            if (id == (u32)((FnR)VT(o, 20))(o)) {
                void **slot; slot = (void **)(o + 0x10B0); slot += i;
do{do{ ResetObj2(slot, new Obj19C(o, ((FnP)VT(o, 100))(o), entry->key, type)); }while(0);}while(0);
            }
        }

        i++;
        n6 = 6;
    } while (i < n6);
    Reset1024((void **)(o + 0x1024), D_0803A8C4(__builtin_new(160), o));
    if (GetMapHeader(*(void **)(*(u8 **)(o + 4) + 4))[36] == 0) {
        i32 k = **(i32 **)(o + 4);
        i32 *def = (i32 *)(*(u8 **)(o + 0x1038) + 8);
        i32 v;
        switch ((K19C)k) {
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
    Reset1028((void **)(o + 0x1028), func_080AAA00(__builtin_new(4), o, *(void **)(*(u8 **)(o + 4) + 4)));
    func_0801EEE0(o);
    func_0801F178(o);
    FieldObjectPresentation_RefreshBeachHouseSprite(o);
    func_0801F3A8(o);
    FieldObjectPresentation_RefreshWinterAndFireplaceSprites(o);
    FieldObjectAndCollision_RepositionBlockedFarmhouseEntities(o);
    {
        void **it2 = b8, **end2 = e198;
        if (it2 != end2) do { void *p = *it2; if (p) ((Fn)VT20(p, 16))(p); it2++; } while (it2 != end2);
    }
    if (flag && (!(u8)func_0809C02C(*(u8 **)(o + 0x1038) + 0x214C) || !(u8)SceneAudio_IsBackgroundMusicActive(*(void **)(o + 0x1054))))
        SceneAudio_RefreshWorldBackgroundMusic(o);
    if (GetMapHeader(*(void **)(*(u8 **)(o + 4) + 4))[36] == 0) {
        u32 w = **(u32 **)(o + 0x1040);
        sub_0801A150(o, (w << 11) >> 27, (w << 5) >> 26, 1);
    }
}
