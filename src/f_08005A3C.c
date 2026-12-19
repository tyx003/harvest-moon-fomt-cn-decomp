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

EC void func_0800872C(void *);
EC void func_0800787C(void *);
EC void func_08007C30(void *, i32);
EC i32 func_08007B5C(void *, i32);
EC i32 func_08007D54(void *, i32);
EC void func_08005BB0(void *);
EC void func_08006078(void *, i32);
EC void func_08006208(void *);
EC void func_08006250(void *);
extern u16 * func_08008920(void *);
extern void * func_08008948(void *);
EC void func_08009308(void *, u16 *);
EC void func_08009354(void *, i32, i32, i32);
EC void func_08009380(void *, i32, i32, i32);
EC void func_080094C0(void *, i32);
EC void func_080087D0(void *);
EC void func_080088C0(void *);
EC void func_08006CB0(void *);
EC void func_080067A8(void *);
EC void func_080063BC(void *);
EC void func_08006734(void *);
EC void func_08006EE0(void *);
EC void func_080079F0(void *, i32);

typedef struct { i32 pool, slot; } HandlePool07;
typedef struct { i32 busy, b; void *vtable; } SceneTask07;
typedef struct { void *value; void **from; void *z; } Transfer07;

struct SfxHandle { u8 b[4]; };
static inline void RInit(struct SfxHandle *r, u16 *regs) { func_08009308(r, regs); }
static inline void RSet(struct SfxHandle *r) { func_08009354(r, 0x889, 1, 1); }
static inline void RClr(struct SfxHandle *r) { func_08009380(r, 0x889, 1, 1); }
static inline void RClr2(struct SfxHandle *r, i32 id) { func_08009380(r, id, 1, 1); }
static inline u8 Busy2(SceneTask07 *j) { i32 a; do { do { a = j->busy; } while (0); } while (0); { u8 r = a != 0; return r; } }
static inline u8 Busy(SceneTask07 *j) { u8 r = j->busy != 0; return r; }

static inline void Notify(u8 *scene, SceneTask07 *j)
{
    void *obj = func_08008948(scene);
    (*(void (**)(void *, SceneTask07 *))(*(u8 **)((u8 *)obj + 8) + 0x10))(obj, j);
}

EC i32 * func_08005A3C(i32 *out, u8 *scene)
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

    func_0800872C(scene);
    func_0800787C(&st.pool);
    zero = 0;
    st.pool.slot = zero;
    func_08007C30(&st.pool, 0);
    st.pool.slot = func_08007B5C(&st.pool, 3);
    tileSlot = func_08007D54(&st.pool, st.pool.slot);
    func_08005BB0(scene);
    func_08006078(scene, tileSlot);
    func_08006208(scene);
    func_08006250(scene);
    { u16 *q = func_08008920(scene);
      pm = &st.dispCtrl;
      *(volatile u16 *)pm = 0x3F;
      q[0x28] = 0x3F; }
    regs = func_08008920(scene);
    task = &st.task;
    st.task.busy = zero;
    task->b = zero;
    st.task.vtable = (void *)0x080E4FC0;
    RInit(&sfx, regs);
    { i32 id = 0x889; func_08009354(&sfx, id, 1, 1); }
    Notify(scene, task);
    do { isBusy = Busy(&st.task); } while (0);
    task2 = task;
    tv = &transfer.value;
    tf = (void **)&transfer.from;
    if (isBusy)
        do func_080087D0(scene); while (Busy2(&st.task));
    while (scene[0x4576] == 0)
    {
        func_080088C0(scene);
        func_08006CB0(scene);
        func_080067A8(scene);
        func_08006250(scene);
        func_080063BC(scene);
        func_08006734(scene);
        func_08006EE0(scene);
        func_080087D0(scene);
    }
    { i32 id = 0x889; RClr2(&sfx, id); }
    Notify(scene, task2);
    while (Busy(&st.task))
        func_080087D0(scene);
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
    func_080094C0(task2, 2);
    func_08007C30(&st.pool, st.pool.slot);
    func_080079F0(&st.pool, 2);
    return out;
}
