// ===========================================================================
// func_08000D64 @ 0x08000D64 -- 184 bytes / 86 instructions
//
// IntroScene（过场动画场景）的每帧步进函数。结构 = 「switch 状态机」+「返回一条命令对象」。
//
//   状态字：ctx->unk_6D28（u32，构造函数 func_08000914 里清 0）
//     case 0 -> IntroScene_StepLoad(ctx)  装载一帧，然后状态置 1
//     case 1 -> IntroScene_StepPlay(ctx)  演出一帧；
//               返回 1 = 本场景演出结束 -> 跳出循环
//               否则状态回到 0（下一帧重新装载）
//   循环结束后按 ctx->unk_6C6E（s8：0 = 正常结束，非 0 = 被打断）造一个
//   4 字节命令对象（只有虚表指针），用 SmartPtr<AUnk_0800080C> 返回。
//
// 返回值是 SmartPtr（非平凡析构）=> BLKmode 隐式返回槽：r0 = 返回槽，r1 = ctx。
// 两个 `return SmartPtr<...>(cmd);` 走的是 smart_ptr.hh 的 auto_ptr_ref 转换
// （与 src/scene_main.cc 同一机制），ROM 里那两块 {&tmp, tmp} 8 字节快照就是它。
// ===========================================================================
#define SMART_PTR_AUTO_PTR_REF

#include "prelude.h"
#include "scene.hh"

// --- 被调函数 -------------------------------------------------------------
EC void * __builtin_new(u32 size);   // 0x080005D4  operator new
EC void IntroScene_LoadFrame(void * ctx) asm("func_08000E1C");
EC u32 IntroScene_PlayFrame(void * ctx) asm("func_08000FF8");

// --- 命令对象的两个虚表（ROM 里的数据，编译器生成不出来）-------------------
//   A: 0x080E4E3C（ELF 绝对符号 vtable_unk_080E59FC，值是 0x080E4E9C，差 0x60）
//   B: 0x080E4E2C（ELF 绝对符号 vtable_unk_080E59EC，值是 0x080E4E8C，差 0x60）
//   ⇒ 与 src/intro_scene_iface.cc 里 `self->vtable = 0x080E4E58;` 同样处理：写 ROM 真值。
#define VTABLE_CMD_NORMAL 0x080E4E3C
#define VTABLE_CMD_ABORT 0x080E4E2C

// --- ctx 里本函数用到的两个字段 -------------------------------------------
struct IntroSceneContext
{
    /*0x0000*/ u8 pad_0000[0x6C6E];
    /*0x6C6E*/ i8 transition_mode;    // 0 = normal ending, nonzero = abort
    /*0x6C6F*/ u8 pad_6C6F[0x6D28 - 0x6C6F];
    /*0x6D28*/ u32 frame_phase;   // 0 = load, 1 = play
};

EC SmartPtr<AUnk_0800080C> IntroScene_Update(void * ctx_) asm("func_08000D64");
EC SmartPtr<AUnk_0800080C> IntroScene_Update(void * ctx_)
{
    IntroSceneContext * ctx = (IntroSceneContext *)ctx_;
    i32 loop = 0;

    while (loop == 0)
    {
        switch (ctx->frame_phase)
        {
        case 0:
            IntroScene_LoadFrame(ctx);
            ctx->frame_phase = 1;
            break;

        case 1:
            if (IntroScene_PlayFrame(ctx) == 1)
                goto done;
            ctx->frame_phase = 0;
            break;
        }
    }

done:
    if (ctx->transition_mode == 0)
    {
        AUnk_0800080C * cmd = (AUnk_0800080C *)__builtin_new(4);
        *(u32 *)cmd = VTABLE_CMD_NORMAL;
        return SmartPtr<AUnk_0800080C>(cmd);
    }

    AUnk_0800080C * cmd = (AUnk_0800080C *)__builtin_new(4);
    *(u32 *)cmd = VTABLE_CMD_ABORT;
    return SmartPtr<AUnk_0800080C>(cmd);
}
