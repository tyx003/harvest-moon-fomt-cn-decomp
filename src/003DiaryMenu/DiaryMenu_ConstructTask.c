/* HMcn semantic names: generated ABI aliases */
#define DiaryMenu_FormatSaveSummary func_080037A8
#define DiaryMenu_CursorSetStable func_08003E08
#define DiaryMenu_ConstructTask func_080041F4
#define TilePaletteManager_PalettePool_Construct func_08007130
#define TilePaletteManager_PalettePool_AllocHandle func_08007374
#define TilePaletteManager_PalettePool_HandleToIndex func_080074C8
#define TilePaletteManager_PaletteHandleSet_Init func_08007714
#define TilePaletteManager_PaletteHandleSet_Destroy func_0800771C
#define TilePaletteManager_TilePool_Construct func_0800787C
#define TilePaletteManager_TilePool_AllocHandle func_08007B5C
#define TilePaletteManager_TilePool_ResolveHandle func_08007D54
#define TilePaletteManager_TileHandleSet_Init func_08008364
#define TilePaletteManager_TileHandleSet_Destroy func_0800836C
#define SceneContext_ConstructWithResourceConfig func_0800857C
#define SoundManager_Unresolved_08008B5C func_08008B5C
#define GameOptions_InitDefaults func_080114D8
#define SaveData_InitAndLoadRecord func_08011630
// 0x080041F4 —— 名牌场景任务构造（对象 0x1A0，916B），中文版
// 来源：美版 src/sub_080041F0.c（美版 0x080041F0，916B 同长）
// 形状：CN 全 916B 为单个函数（0x08004464 非函数边界，v67_dis 实证：+0x270
//   处为普通 fall-through，两处内联字面池 +0x1D4/+0x2DC 均在函数内）。
// 映射：sub_08008588->func_0800857C, D_080E5AA8->gUnk_080E4E9C(-0xC0C),
//   D_08728264->gUnk_084AE370, sub_08008370->func_08008364,
//   sub_08007720->func_08007714, sub_08050CD4->func_08050A4C,
//   sub_08007728->func_0800771C, sub_08008378->func_0800836C,
//   sub_08008B68->func_08008B5C, InitArchiveIndex->func_0805E410,
//   sub_08007888->func_0800787C, ResolveTileSlot->func_08007D54,
//   EnsureHandlePoolAllocated->func_08007130, AllocHandle->func_08007374,
//   HandleToIndex->func_080074C8, sub_0805E838->func_0805E568,
//   sub_08000654->func_08000640, sub_0801150C->func_080114D8,
//   sub_0805E7A4->func_0805E4D4, sub_080003B4->func_080003A0,
//   sub_080003F0->func_080003DC, sub_080005E8->__builtin_new,
//   sub_0800061C->func_08000608, sub_08011664->func_08011630,
//   sub_080D44CC->func_080D3C38, sub_0800379C->func_080037A8,
//   sub_0800049C->func_08000488, sub_08003E04->func_08003E08
// CN 差异：尾部 *owner 调用是虚调用（ldr r2,[r0,#8]; bl _call_via_r2），
//   与美版直调 sub_080D3960 的形状不同，这里按 CN ROM 形状写。
#include "prelude.h"
#undef EC
#define EC

extern u8 gUnk_080E4E9C[];
extern u8 gUnk_084AE370[];
EC void SceneContext_ConstructWithResourceConfig(void *, const void *);
EC void TilePaletteManager_TileHandleSet_Init(void *);
EC void TilePaletteManager_PaletteHandleSet_Init(void *);
EC void TilePaletteManager_PaletteHandleSet_Destroy(void *, i32);
EC void TilePaletteManager_TileHandleSet_Destroy(void *, i32);
EC void func_08050A4C(void *, i32, i32, i32, i32, void *, void *);
EC void SoundManager_Unresolved_08008B5C(void *, i32);
EC void func_0805E410(void *, void *);
EC void TilePaletteManager_TilePool_Construct(void *);
EC i32 TilePaletteManager_TilePool_ResolveHandle(void *, i32);
EC void TilePaletteManager_PalettePool_Construct(void *);
EC i32 TilePaletteManager_PalettePool_AllocHandle(void *);
EC i32 TilePaletteManager_TilePool_AllocHandle(void *, i32);
EC void func_0805E568(void *, void *, i32, i32);
EC void func_08000640(void *);
EC void GameOptions_InitDefaults(void *);
EC void func_0805E4D4(void *, void *, i32);
EC i32 func_080003A0(void *);
EC i32 func_080003DC(void *, i32);
EC void * __builtin_new(u32);
EC void func_08000608(void *);
EC void * SaveData_InitAndLoadRecord(void *, void *, i32, i32 *);
EC void func_080D3C38(void *, i32);
EC void DiaryMenu_FormatSaveSummary(void *, void *, void *);
EC i32 func_08000488(void *);
EC void DiaryMenu_CursorSetStable(void *, i32, i32, i32);
EC i32 TilePaletteManager_PalettePool_HandleToIndex(void *, i32);

typedef struct { u8 pad[96]; unsigned int tile:10; unsigned int other:2; unsigned int palette:4; } ObjBits;
#define W(p, n) (*(i32 *)((u8 *)(p) + (n)))
#define APPLY(o, flag0) do{ u8 *flag=(flag0); \
    { u8 b; b=0; if((*(i32 *)flag << 31) != 0){ b=1; i=7; } o[134]=b; } \
    DiaryMenu_CursorSetStable(o, 2, W(o,92), W(o,96)); \
    o[135]=((*flag >> 1) ^ 1) & 1; \
    DiaryMenu_CursorSetStable(o, 3, W(o,92), W(o,96)); \
    o[136]=((*flag >> 2) ^ 1) & 1; \
    DiaryMenu_CursorSetStable(o, 4, W(o,92), W(o,96)); \
    o[137]=((*flag >> 3) ^ 1) & 1; \
    DiaryMenu_CursorSetStable(o, 5, W(o,92), W(o,96)); \
}while(0)

EC void * DiaryMenu_ConstructTask(u8 *o, void *a, void **owner)
{
    struct { i32 t0, t1; i32 *pair; u8 rest[28]; void *owned; struct { u8 a, b; u16 pad; } desc; i32 status; } local;
    i32 zero;
    u8 *p;
    i32 n;
    u32 i;
    i32 id;
    i32 retry;
    i32 bits;
    u8 *flag;
    u8 *fl;

    { u8 *d = (u8 *)&local.desc; u8 k = 7; zero = 0; d[0] = k; d[1] = zero; }
    SceneContext_ConstructWithResourceConfig(o, &local.desc);
    W(o, 4) = (i32)gUnk_080E4E9C;
    W(o, 8) = (i32)a;
    { void *q; q = *owner; *owner = (void *)zero; W(o, 12) = (i32)q; }
    TilePaletteManager_TileHandleSet_Init(&local.t0);
    TilePaletteManager_PaletteHandleSet_Init(&local.t1);
    func_08050A4C(o + 16, 0, 31, 15, zero, &local.t0, &local.t1);
    TilePaletteManager_PaletteHandleSet_Destroy(&local.t1, 2);
    TilePaletteManager_TileHandleSet_Destroy(&local.t0, 2);
    SoundManager_Unresolved_08008B5C(o + 20, 1);
    SoundManager_Unresolved_08008B5C(o + 24, 2);
    func_0805E410(o + 28, gUnk_084AE370);
    { u8 *q = o + 76; TilePaletteManager_TilePool_Construct(q); W(q, 4) = TilePaletteManager_TilePool_AllocHandle(q, 2); p = q + 8; }
    TilePaletteManager_PalettePool_Construct(p);
    W(p, 4) = TilePaletteManager_PalettePool_AllocHandle(p);
    { u64 *pos; pos = (u64 *)(o + 92); *pos = 0; }
    func_0805E568(o + 100, o + 28, 0, 256);
    W(o, 128) = zero;
    W(o, 140) = zero;
    func_08000640(o + 144);
    { u8 *slot; i32 count; slot = o + 152; count = 1; do { *slot = 0; slot += 128; --count; } while(count != -1); }
    { u8 *entry = o + 408; n = 1; do { GameOptions_InitDefaults(entry); entry += 4; --n; } while(n != -1); }
    func_0805E4D4(&local.pair, o + 28, 0);
    *(u64 *)(o + 92) = *(u64 *)local.pair;
    { u8 *at = o + 76; ((ObjBits *)o)->tile = TilePaletteManager_TilePool_ResolveHandle(at, W(at, 4)); }
    { u8 *at = o + 84; ((ObjBits *)o)->palette = TilePaletteManager_PalettePool_HandleToIndex(at, W(at, 4)); }
    o[93] |= 16;
    *(u64 *)(o + 120) = *(u64 *)(o + 92);
    for(i = 0; i <= 1; i++){
        { i32 mask; mask = (1 << i) & func_080003A0(o + 144); if((i32)(-mask | mask) < 0){
            id = func_080003DC(o + 144, i);
            local.status = 0;
            retry = 3;
            do {
                local.owned = SaveData_InitAndLoadRecord(__builtin_new(0x34f4), o + 144, id, &local.status);
                if(local.status == 0){
                    { void *ow; DiaryMenu_FormatSaveSummary(o, o + (i * 128 + 152), local.owned); ow = local.owned; W(o, i * 4 + 408) = W(ow, 0x2210); if(ow) func_080D3C38(ow, 3); }
                    break;
                } else {
                    void *q;
                    q = local.owned; local.owned = (void *)0; func_08000608(q);
                    if(local.owned) func_080D3C38(local.owned, 3);
                }
                --retry;
            } while(retry != -1);
        } }
    }
    bits = func_08000488(o + 144);
    if(W(o, 8)){
        o[132] = 0;
        o[133] = bits != 0;
        APPLY(o, (u8 *)W(o, 8) + 0x2210);
    } else {
        W(o, 128) = 1;
        o[132] = 1;
        o[133] = bits != 0;
        fl = (u8 *)(o[133] * 4 + (u32)o);
        fl = fl + 408;
        APPLY(o, fl);
        fl = 0;
    }
    if(*owner){
        void (**vt)(void *, i32);
        vt = (void (**)(void *, i32))(*(void ***)*owner);
        vt[2](*owner, 3);
    }
    i = 1; i = 2; i = 3; i = 4; i = 5; i = 6;
    return o;
}
