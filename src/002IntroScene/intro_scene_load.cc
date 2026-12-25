/* HMcn semantic names: generated ABI aliases */
#define SceneContext_SetDisplayFlagAndWait func_0800872C
#define SceneContext_UpdateFrame func_080087D0
#define SceneContext_InputUpdateKeys func_080088C0
#define SceneContext_InputGetNewKeys func_080088D4
#define SceneContext_GetDisplayRegs func_08008920
#define SceneContext_GetTaskQueue func_08008948
#define SoundManager_PlaySongById func_08008B74
#define ScreenFade_StateConstruct func_08009308
#define ScreenFade_StartTowardZero func_08009354
#define ScreenFade_StartTowardFull func_08009380
// ===========================================================================
// func_08000E1C @ 0x08000E1C —— IntroScene 装载阶段（Step case 0）
// 320 字节 / 143 条指令  [MATCH 逐字节，seqdiff 0 / shape 0]
//
// 语义（ROM 顺序）：
//   复位引擎 -> LoadGraphics -> eng+0x84 = 0x3F
//   -> new 0x10 子节点挂到 eng+0x34、发 0x889 命令、注册进 eng+0x494 链表
//   -> 启动 BGM 轨 0
//   -> do { 引擎 tick ×2 ; state 0/1/2 } while (!done)
//   -> 析构子节点
//
#include "prelude.h"

// --- 被调函数 ---------------------------------------------------------------
EC void SceneContext_SetDisplayFlagAndWait(void * ctx);
EC void IntroScene_InitGraphics(void * ctx) asm("func_08000F5C");
EC void * SceneContext_GetDisplayRegs(void * ctx);     // = *(u32 *)ctx + 0x34
EC void * SceneContext_GetTaskQueue(void * ctx);
EC void SceneContext_UpdateFrame(void * ctx);
EC void SceneContext_InputUpdateKeys(void * ctx);
EC u32 SceneContext_InputGetNewKeys(void * ctx);
EC void SoundManager_PlaySongById(void * handle, u32 index);
EC void ScreenFade_StateConstruct(void ** slot, void * owner);
EC void ScreenFade_StartTowardZero(void * slot, u32 v, u32 a, u32 b);
EC void ScreenFade_StartTowardFull(void * slot, u32 v, u32 a, u32 b);

extern u32 vtable_unk_080E5B80[];

// --- 类型 -------------------------------------------------------------------
struct DisplayRegisters
{
    /*0x00*/ u8 unk_00[0x50];
    /*0x50*/ u16 unk_50;
};

// 0x10 字节节点：两个字 + vptr@0x08 + child@0x0C
struct IntroResourceNode
{
    /*0x00*/ u32 unk_00;
    /*0x04*/ u32 unk_04;
    /*0x08*/ u32 * vt;
    /*0x0C*/ void * child;
};

// 同布局的带虚表视图（v0 @vt+0x08，dtor @vt+0x0C，v1 @vt+0x10）
struct IntroResourceOwner
{
    /*0x00*/ u32 unk_00;
    /*0x04*/ u32 unk_04;
    /*0x08*/ virtual void v0();
    /*0x0C*/ virtual ~IntroResourceOwner();
    /*0x10*/ virtual void v1(void * arg);
};

struct IntroSceneContext
{
    /*0x0000*/ void * engine;
    /*0x0004*/ u32 vtable;
    /*0x0008*/ u32 songA;
    /*0x000C*/ u32 songB;
    /*0x0010*/ u8 resource_scratch[0x6A00];
    /*0x6A10*/ u8 rest[0x6D2C - 0x6A10];
    /*0x6D2C*/ i32 frame_timer;
    /*0x6D30*/ u16 camera_offset;
    /*0x6D32*/ i16 state;
};

EC void IntroScene_LoadFrame(IntroSceneContext * ctx) asm("func_08000E1C");
EC void IntroScene_LoadFrame(IntroSceneContext * ctx)
{
    DisplayRegisters * sub;
    IntroResourceNode * p;                           // agbcp 自然分配到 r4
    void ** ch;                          // agbcp 自然分配到 r5
    void * owner;
    volatile u16 v;                     // 只作中转，必须落栈（sp+0 的 strh）
    IntroResourceNode * volatile obj;
    volatile u16 * pv;
    u16 w;
    u32 done;

    SceneContext_SetDisplayFlagAndWait(ctx);
    IntroScene_InitGraphics(ctx);

    sub = (DisplayRegisters *)SceneContext_GetDisplayRegs(ctx);
    pv = &v;
    w = 0x3F;
    *pv = w;
    // Keep the display write ordered before node initialization.
    *(volatile u16 *)&sub->unk_50 = w;

    p = new IntroResourceNode;
    owner = SceneContext_GetDisplayRegs(ctx);

    p->unk_00 = 0;
    p->unk_04 = 0;
    p->vt = vtable_unk_080E5B80;
    ch = &p->child;
    ScreenFade_StateConstruct(ch, owner);
    obj = p;
    ScreenFade_StartTowardZero(ch, 0x889, 1, 0);

    ((IntroResourceOwner *)SceneContext_GetTaskQueue(ctx))->v1(obj);

    ctx->state = 0;
    SoundManager_PlaySongById(&ctx->songA, 0);

    done = 0;
    do
    {
        SceneContext_UpdateFrame(ctx);
        SceneContext_InputUpdateKeys(ctx);
        switch (ctx->state)
        {
        case 0:
        {
            bool nz = (obj->unk_00 != 0);

            if (!nz)
            {
                ctx->frame_timer = 0x78;
                ctx->state = 1;
            }
            break;
        }
        case 1:
        {
            ctx->frame_timer--;
            if (((u16)SceneContext_InputGetNewKeys(ctx)) & 8)
            {
                ctx->frame_timer = 0;
            }
            if (ctx->frame_timer <= 0)
            {
                ScreenFade_StartTowardFull(&obj->child, 0x889, 1, 0);
                ((IntroResourceOwner *)SceneContext_GetTaskQueue(ctx))->v1(obj);
                ctx->state = 2;
            }
            break;
        }
        case 2:
        {
            bool nz = (obj->unk_00 != 0);

            if (!nz)
            {
                done = 1;
            }
            break;
        }
        }
    } while (!done);

    delete (IntroResourceOwner *)obj;
}
