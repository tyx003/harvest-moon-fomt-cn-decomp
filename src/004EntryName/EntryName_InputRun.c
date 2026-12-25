/* HMcn semantic names: generated ABI aliases */
#define EntryName_InputRun func_08005A3C
#define EntryName_InputBuildGraphics func_08005BB0
#define EntryName_SetupNameEntrySprites func_08006078
#define EntryName_InputReset func_08006208
#define EntryName_DrawTextBar func_08006250
#define EntryName_DrawTextQueue func_080063BC
#define EntryName_QueueSprites func_08006734
#define EntryName_LayoutStatusCounter func_080067A8
#define EntryName_UpdateNameEntryScreen func_08006CB0
#define EntryName_UpdateConfirmDialog func_08006EE0
#define TilePaletteManager_TilePool_Construct func_0800787C
#define TilePaletteManager_Unresolved_080079F0 func_080079F0
#define TilePaletteManager_TilePool_AllocHandle func_08007B5C
#define TilePaletteManager_TilePool_ReleaseHandle func_08007C30
#define TilePaletteManager_TilePool_ResolveHandle func_08007D54
#define SceneContext_SetDisplayFlagAndWait func_0800872C
#define SceneContext_UpdateFrame func_080087D0
#define SceneContext_InputUpdateKeys func_080088C0
#define SceneContext_GetDisplayRegs func_08008920
#define SceneContext_GetTaskQueue func_08008948
#define ScreenFade_StateConstruct func_08009308
#define ScreenFade_StartTowardZero func_08009354
#define ScreenFade_StartTowardFull func_08009380
#define ScreenFade_TaskDestroy func_080094C0
// 0x08005A3C —— 名牌登记场景主函数（cn_fill_011 第 33 函数），中文版
// 来源：美版 src/sub_08005B7C.c（美版 0x08005B7C，372B 同长）
// 映射（0x07/08 组 -0xC）：sub_08008738->func_0800872C,
//   sub_08007888->func_0800787C, sub_08007C3C->func_08007C30,
//   sub_08007B68->func_08007B5C, sub_08008B68->func_08008B5C；
//   ResolveTileSlot->func_08007D54, UpdateSceneFrame->func_080087D0,
//   InputUpdateKeys->func_080088C0, GetDisplayRegs->func_08008920,
//   GetSceneTaskQueue->func_08008948, sub_08009314->func_08009308,
//   StartSoundEffect->func_08009354, StopSoundEffect->func_08009380,
//   sub_080094CC->func_080094C0；vtable 0x080E5BCC->0x080E4FC0；
//   scene+0x4636->0x4576；依赖占位 05BB0/06078/06250/063BC/067A8/06CB0
#include "prelude.h"
#undef EC
#define EC

EC void SceneContext_SetDisplayFlagAndWait(void *);
EC void TilePaletteManager_TilePool_Construct(void *);
EC void TilePaletteManager_TilePool_ReleaseHandle(void *, i32);
EC i32 TilePaletteManager_TilePool_AllocHandle(void *, i32);
EC i32 TilePaletteManager_TilePool_ResolveHandle(void *, i32);
EC void EntryName_InputBuildGraphics(void *);
EC void EntryName_SetupNameEntrySprites(void *, i32);
EC void EntryName_InputReset(void *);
EC void EntryName_DrawTextBar(void *);
extern u16 * SceneContext_GetDisplayRegs(void *);
extern void * SceneContext_GetTaskQueue(void *);
EC void ScreenFade_StateConstruct(void *, u16 *);
EC void ScreenFade_StartTowardZero(void *, i32, i32, i32);
EC void ScreenFade_StartTowardFull(void *, i32, i32, i32);
EC void ScreenFade_TaskDestroy(void *, i32);
EC void SceneContext_UpdateFrame(void *);
EC void SceneContext_InputUpdateKeys(void *);
EC void EntryName_UpdateNameEntryScreen(void *);
EC void EntryName_LayoutStatusCounter(void *);
EC void EntryName_DrawTextQueue(void *);
EC void EntryName_QueueSprites(void *);
EC void EntryName_UpdateConfirmDialog(void *);
EC void TilePaletteManager_Unresolved_080079F0(void *, i32);

typedef struct { i32 pool, slot; } HandlePool07;
typedef struct { i32 busy, b; void *vtable; } SceneTask07;
typedef struct { void *value; void **from; void *z; } Transfer07;

struct SfxHandle { u8 b[4]; };
static inline void RInit(struct SfxHandle *r, u16 *regs) { ScreenFade_StateConstruct(r, regs); }
static inline void RSet(struct SfxHandle *r) { ScreenFade_StartTowardZero(r, 0x889, 1, 1); }
static inline void RClr(struct SfxHandle *r) { ScreenFade_StartTowardFull(r, 0x889, 1, 1); }
static inline void RClr2(struct SfxHandle *r, i32 id) { ScreenFade_StartTowardFull(r, id, 1, 1); }
static inline u8 Busy2(SceneTask07 *j) { i32 a; do { do { a = j->busy; } while (0); } while (0); { u8 r = a != 0; return r; } }
static inline u8 Busy(SceneTask07 *j) { u8 r = j->busy != 0; return r; }

static inline void Notify(u8 *scene, SceneTask07 *j)
{
    void *obj = SceneContext_GetTaskQueue(scene);
    (*(void (**)(void *, SceneTask07 *))(*(u8 **)((u8 *)obj + 8) + 0x10))(obj, j);
}

EC i32 * EntryName_InputRun(i32 *out, u8 *scene)
{
    struct { HandlePool07 pool; u16 dispCtrl; SceneTask07 task; } st;
    struct SfxHandle sfx;
    Transfer07 transfer;
    u16 *pm;
    i32 tileSlot;
    i32 zero;
    i32 isBusy;
    u16 *regs;
    SceneTask07 *task;
    SceneTask07 *task2;
    void **tf;
    void **tv;

    SceneContext_SetDisplayFlagAndWait(scene);
    TilePaletteManager_TilePool_Construct(&st.pool);
    zero = 0;
    st.pool.slot = zero;
    TilePaletteManager_TilePool_ReleaseHandle(&st.pool, 0);
    st.pool.slot = TilePaletteManager_TilePool_AllocHandle(&st.pool, 3);
    tileSlot = TilePaletteManager_TilePool_ResolveHandle(&st.pool, st.pool.slot);
    EntryName_InputBuildGraphics(scene);
    EntryName_SetupNameEntrySprites(scene, tileSlot);
    EntryName_InputReset(scene);
    EntryName_DrawTextBar(scene);
    { u16 *q = SceneContext_GetDisplayRegs(scene);
      pm = &st.dispCtrl;
      *(volatile u16 *)pm = 0x3F;
      q[0x28] = 0x3F; }
    regs = SceneContext_GetDisplayRegs(scene);
    task = &st.task;
    st.task.busy = zero;
    task->b = zero;
    st.task.vtable = (void *)0x080E4FC0;
    RInit(&sfx, regs);
    { i32 id = 0x889; ScreenFade_StartTowardZero(&sfx, id, 1, 1); }
    Notify(scene, task);
    do { isBusy = Busy(&st.task); } while (0);
    task2 = task;
    tv = &transfer.value;
    tf = (void **)&transfer.from;
    if (isBusy)
        do SceneContext_UpdateFrame(scene); while (Busy2(&st.task));
    while (scene[0x4576] == 0)
    {
        SceneContext_InputUpdateKeys(scene);
        EntryName_UpdateNameEntryScreen(scene);
        EntryName_LayoutStatusCounter(scene);
        EntryName_DrawTextBar(scene);
        EntryName_DrawTextQueue(scene);
        EntryName_QueueSprites(scene);
        EntryName_UpdateConfirmDialog(scene);
        SceneContext_UpdateFrame(scene);
    }
    { i32 id = 0x889; RClr2(&sfx, id); }
    Notify(scene, task2);
    while (Busy(&st.task))
        SceneContext_UpdateFrame(scene);
    transfer.value = 0;
    *(void ***)((u8 *)&transfer + 4) = tv;
    tf[1] = 0;
    *tv = 0;
    *out = 0;
    {
        void *q = transfer.value;
        if (q != 0)
            (*(void (**)(void *, i32))(*(u8 **)q + 8))(q, 3);
    }
    ScreenFade_TaskDestroy(task2, 2);
    TilePaletteManager_TilePool_ReleaseHandle(&st.pool, st.pool.slot);
    TilePaletteManager_Unresolved_080079F0(&st.pool, 2);
    return out;
}
