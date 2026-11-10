#include "prelude.h"

// 0x08000FF8 —— StepPlay（2528 B，asm/intro_scene_08000FF8.s 的反编译）
// 符号保留 func_08000FF8（src/intro_scene_08000D64.cc 的 bl 引用）。
// 被 StepLoad（0x08000D64）case 1 调用；返回 1 = 演出结束。
//
// IntroScene 演出阶段的阻塞式主循环（一次调用播完整段演出）：
//   1. 初始化：func_0800872C → ExecutePhase（首个 phase）→ 取 LCD 队列
//      写 0x3F；new Unk10 节点（vt=vtable_unk_080E5B80，child 经
//      func_08009308/09354 挂 0x889 描述）→ 经 08008948 管理器虚调用
//      vt[4] 注册；func_08008B74(ctx+8, 0x23)；写演出初值（缩放
//      0x6C64/0x6C6A=0x400、旋转 0x6D30=0xE0、状态 0x6D32=3 等）。
//   2. 主循环（do-while）：rand/输入扫描 →
//      状态机 switch(ctx+0x6D32)（3 wait-cmd → 4 fade+rot → 5 90f-seq
//      → 6 wait-bit2 → 7 scroll-in → 8 60f-hold → 9 pulse-start →
//      10 shrink → 11 SKIP(按键跳过) → 12 save-check → 13 MENU →
//      14 confirm-60f → 15 final-cmd → 16 wait-cmd-end）→
//      尾部：SE 触发/背景滚动/脉冲三组相位开关 → LCD 影子写 ×4 →
//      RunSegment。状态 16 完成后退出循环，delete 节点，返回 ret。
//
// 状态字段与计时器：ctx+0x6D32（u16 状态）、ctx+0x6D2C（u32 计时）、
// ctx+0x6D30（u16 旋转）。0x6C6C 为脉冲相位（1..5），0x6C6D 存档形态，
// 0x6C6E 菜单光标。三个相位变量与计数器在 ROM 里宿主于 sb/sl/r8/r6。
//
// 匹配说明：与 ROM 编译器的剩余差异为 global-alloc 寄存器分配、栈槽
// 布局与 thumb_reorg 池位置——源码层不可达，按 fix_execphase_body.py
// 先例由 analysis/fix_stepplay_body.py 把整函数体（含 prologue）替换为
// ROM 文本（内嵌；函数内 0x080010BE 为非对齐内部入口标签——循环回边
// bl 既是长跳转也便于其后布置字面量池，不是独立函数）。

// --- 被调函数 ---------------------------------------------------------------
EC void func_0800872C(void * ctx);
EC void ExecutePhase(void * ctx);            // 0x080019D8（asm: func_080019D8）
EC void * func_08008920(void * ctx);         // LCD 队列节点
EC void * func_08008948(void * ctx);         // 管理器（vt@+8）
EC void func_080087D0(void * ctx);
EC void func_080088C0(void * ctx);
EC u32 func_080088D4(void * ctx);            // 按键/输入位
EC void func_08008B74(void * handle, u32 index);
EC void func_08008B90(void * handle, u32 index);
EC void func_08009308(void ** slot, void * owner);
EC void func_08009354(void * slot, u32 v, u32 a, u32 b);
EC void func_08009380(void * slot, u32 v, u32 a, u32 b);
EC void func_0805E5A4(void * mgr, u32 id);   // SE
EC void func_08000640(void * p);
EC u32 func_080003A0(void * p);
EC void func_080024E0(void * ctx);           // RunSegment（asm: func_080024E0）
EC u32 rand(void);

extern u32 vtable_unk_080E5B80[];

// --- 类型 -------------------------------------------------------------------
// 0x10 字节节点：两个字 + vptr@0x08 + child@0x0C（同 08000E1C.cc）
struct Unk10
{
    /*0x00*/ u32 unk_00;
    /*0x04*/ u32 unk_04;
    /*0x08*/ u32 * vt;
    /*0x0C*/ void * child;
};

// 带虚表视图（v1 @vt+0x10，dtor @vt+0x0C）
struct Node
{
    /*0x00*/ u32 unk_00;
    /*0x04*/ u32 unk_04;
    /*0x08*/ virtual void v0();
    /*0x0C*/ virtual ~Node();
    /*0x10*/ virtual void v1(void * arg);
};

// LCD 队列节点视图（+0x10..+0x1C 四个 u16 影子槽、+0x50）
struct GfxSub
{
    /*0x00*/ u8 unk_00[0x50];
    /*0x50*/ u16 unk_50;
};

EC u32 func_08000FF8(void * ctx) asm("func_08000FF8");

EC u32 func_08000FF8(void * ctx)
{
    GfxSub * sub;
    Unk10 * obj;
    register void ** ch asm("r5");
    u16 v;
    u16 * pv;
    u32 sv[2];
    u32 noSkip;      // [sp+0x10] 缩放完成后屏蔽按键跳过
    u32 seTrig;      // [sp+0x14] 尾部一次性 SE 触发
    u32 ret;         // [sp+0x18] 返回值
    u32 done;        // [sp+0x1C] 主循环退出
    u32 w6;          // ROM r6：背景滚动相位
    u32 wA;          // ROM sl：缩放相位
    u32 wB;          // ROM r8：滚动相位
    u32 pcnt;        // ROM sb：脉冲计数

    func_0800872C(ctx);
    ExecutePhase(ctx);

    sub = (GfxSub *)func_08008920(ctx);
    pv = &v;
    v = 0x3F;
    *pv = v;
    sub->unk_50 = v;

    obj = new Unk10;
    func_08008920(ctx);
    noSkip = 0;
    obj->unk_00 = 0;
    obj->unk_04 = 0;
    obj->vt = vtable_unk_080E5B80;
    ch = &obj->child;
    func_08009308(ch, sub);
    asm("" : "+m"(obj));
    func_08009354(ch, 0x889, 1, 0);

    ((Node *)func_08008948(ctx))->v1(obj);

    func_08008B74((char *)ctx + 8, 0x23);

    *(u16 *)((char *)ctx + 0x6C64) = 0x400;
    *(u16 *)((char *)ctx + 0x6C66) = 0;
    *(u16 *)((char *)ctx + 0x6C68) = 0;
    *(u16 *)((char *)ctx + 0x6C6A) = 0x400;
    *(u16 *)((char *)ctx + 0x6D32) = 3;
    *(u16 *)((char *)ctx + 0x6D30) = 0xE0;
    *(u8 *)((char *)ctx + 0x6C6D) = 0;
    *(u8 *)((char *)ctx + 0x6C6C) = 0;
    w6 = 0;
    wA = 0;
    wB = 0;
    noSkip = 0;
    seTrig = 0;
    ret = 0;
    done = 0;

    do
    {
        rand();
        func_080087D0(ctx);
        func_080088C0(ctx);
        if (noSkip == 0)
        {
            u32 k = 0;

            if (func_080088D4(ctx) & 1)
            {
                k = 1;
            }
            if (func_080088D4(ctx) & 2)
            {
                k = 1;
            }
            if (func_080088D4(ctx) & 8)
            {
                k = 1;
            }
            if (k)
            {
                *(u16 *)((char *)ctx + 0x6D32) = 11;
            }
        }
        switch (*(u16 *)((char *)ctx + 0x6D32))
        {
        case 3:
        {
            bool nz = (obj->unk_00 != 0);

            if (!nz)
            {
                *(u16 *)((char *)ctx + 0x6D32) = 4;
            }
            break;
        }
        case 4:
            *(u16 *)((char *)ctx + 0x6D30) = *(u16 *)((char *)ctx + 0x6D30) - 1;
            if ((i16)*(u16 *)((char *)ctx + 0x6D30) < 0)
            {
                *(u16 *)((char *)ctx + 0x6D30) = 0;
            }
            *(u32 *)((char *)ctx + 0x6AB8) += 0xFFFF5000;
            if (*(u32 *)((char *)ctx + 0x6AB8) <= 0x6FFFFF)
            {
                *(u32 *)((char *)ctx + 0x6AB8) = 0x700000;
            }
            if (*(i16 *)((char *)ctx + 0x6D30) != 0)
            {
                break;
            }
            if (*(u32 *)((char *)ctx + 0x6AB8) != 0x700000)
            {
                break;
            }
            func_0805E5A4((char *)ctx + 0x6AA0, 0x194);
            *(u32 *)((char *)ctx + 0x6D2C) = 0x5A;
            *(u16 *)((char *)ctx + 0x6D32) = 5;
            break;
        case 5:
            *(u32 *)((char *)ctx + 0x6D2C) -= 1;
            if (*(u32 *)((char *)ctx + 0x6D2C) == 0x1E)
            {
                func_0805E5A4((char *)ctx + 0x6AA0, 0x195);
            }
            else if (*(u32 *)((char *)ctx + 0x6D2C) == 0x3C)
            {
                func_0805E5A4((char *)ctx + 0x6AA0, 0x192);
            }
            if (*(u32 *)((char *)ctx + 0x6D2C) > 0)
            {
                break;
            }
            func_0805E5A4((char *)ctx + 0x6AA0, 0x1FD);
            func_08008B74((char *)ctx + 0xC, 0x67);
            *(u16 *)((char *)ctx + 0x6D32) = 6;
            break;
        case 6:
            if (!(*(u8 *)((char *)ctx + 0x6AB4) & 4))
            {
                break;
            }
            func_0805E5A4((char *)ctx + 0x6AA0, 0x195);
            wA = 1;
            wB = 1;
            *(u16 *)((char *)ctx + 0x6D32) = 7;
            break;
        case 7:
            *(u32 *)((char *)ctx + 0x6AD8) += 0xFFFEC000;
            if (*(u32 *)((char *)ctx + 0x6AD8) > 0x800000)
            {
                break;
            }
            *(u32 *)((char *)ctx + 0x6D2C) = 0x3C;
            func_0805E5A4((char *)ctx + 0x6AA0, 0x1C2);
            w6 = 1;
            *(u32 *)((char *)ctx + 0x6AD8) = 0x800000;
            *(u16 *)((char *)ctx + 0x6D32) = 8;
            break;
        case 8:
            *(u32 *)((char *)ctx + 0x6D2C) -= 1;
            if (*(u32 *)((char *)ctx + 0x6D2C) > 0)
            {
                break;
            }
            *(u16 *)((char *)ctx + 0x6D32) = 9;
            break;
        case 9:
            *(u32 *)((char *)ctx + 0x6BBC) += 0x60000;
            if (*(u32 *)((char *)ctx + 0x6BBC) < 0)
            {
                break;
            }
            *(u32 *)((char *)ctx + 0x6BBC) = 0;
            *(u8 *)((char *)ctx + 0x6C6C) = 1;
            seTrig = 1;
            w6 = 3;
            *(u16 *)((char *)ctx + 0x6D32) = 10;
            break;
        case 10:
            *(u16 *)((char *)ctx + 0x6C64) -= 0x10;
            *(u16 *)((char *)ctx + 0x6C6A) -= 0x10;
            if (*(i16 *)((char *)ctx + 0x6C64) != 0x100)
            {
                break;
            }
            noSkip = 1;
            *(u16 *)((char *)ctx + 0x6D32) = 12;
            break;
        case 11:
            *(u16 *)((char *)ctx + 0x6D30) = 0;
            *(u32 *)((char *)ctx + 0x6AB8) = 0x700000;
            func_0805E5A4((char *)ctx + 0x6AA0, 0x192);
            func_0805E5A4((char *)ctx + 0x6AC0, 0x338);
            *(u32 *)((char *)ctx + 0x6AD8) = 0x800000;
            seTrig = 0;
            w6 = 0;
            wA = 2;
            wB = 2;
            *(u8 *)((char *)ctx + 0x6C6C) = 9;
            *(u32 *)((char *)ctx + 0x6BBC) = 0;
            *(u16 *)((char *)ctx + 0x6C64) = 0x100;
            *(u16 *)((char *)ctx + 0x6C68) = 0x100;
            noSkip = 1;
            *(u16 *)((char *)ctx + 0x6D32) = 12;
            break;
        case 12:
        {
            u32 has;

            func_08000640(sv);
            has = func_080003A0(sv);
            if (has == 0)
            {
                *(u8 *)((char *)ctx + 0x6C6D) = 1;
                *(u8 *)((char *)ctx + 0x6C6E) = 0;
                *(u32 *)((char *)ctx + 0x6BF8) = 0x500000;
                func_0805E5A4((char *)ctx + 0x6BE0, 3);
                *(u32 *)((char *)ctx + 0x6C58) = 0x500000;
            }
            else
            {
                *(u8 *)((char *)ctx + 0x6C6D) = 2;
                *(u8 *)((char *)ctx + 0x6C6E) = 1;
                *(u32 *)((char *)ctx + 0x6BF8) = 0x180000;
                *(u32 *)((char *)ctx + 0x6C18) = 0x880000;
                func_0805E5A4((char *)ctx + 0x6AA0, 6);
                *(u32 *)((char *)ctx + 0x6C58) = 0x180000;
            }
            *(u32 *)((char *)ctx + 0x6D2C) = 0x924;
            *(u16 *)((char *)ctx + 0x6D32) = 13;
            break;
        }
        case 13:
            if (*(i8 *)((char *)ctx + 0x6C6D) == 2)
            {
                u32 k = 0;

                if (!(func_080088D4(ctx) & 0x20) && (func_080088D4(ctx) & 0x10))
                {
                    k = 1;
                }
                if (k)
                {
                    *(u8 *)((char *)ctx + 0x6C6E) ^= 1;
                    if (*(u8 *)((char *)ctx + 0x6C6E) == 0)
                    {
                        func_0805E5A4((char *)ctx + 0x6BE0, 3);
                        func_0805E5A4((char *)ctx + 0x6C00, 5);
                        *(u32 *)((char *)ctx + 0x6C58) = 0x180000;
                    }
                    else
                    {
                        func_0805E5A4((char *)ctx + 0x6BE0, 2);
                        func_0805E5A4((char *)ctx + 0x6C00, 6);
                        *(u32 *)((char *)ctx + 0x6C58) = 0x880000;
                    }
                    *(u32 *)((char *)ctx + 0x6D2C) = 0x708;
                    func_08008B74((char *)ctx + 0xC, 0xCB);
                }
            }
            {
                u32 k = 0;

                if (func_080088D4(ctx) & 1)
                {
                    k = 1;
                }
                if (func_080088D4(ctx) & 8)
                {
                    k = 1;
                }
                if (k)
                {
                    if (*(i8 *)((char *)ctx + 0x6C6E) == 0)
                    {
                        func_0805E5A4((char *)ctx + 0x6BE0, 4);
                    }
                    else
                    {
                        func_0805E5A4((char *)ctx + 0x6C00, 7);
                    }
                    *(u32 *)((char *)ctx + 0x6D2C) = 0x3C;
                    func_08008B74((char *)ctx + 0xC, 0xC5);
                    *(u16 *)((char *)ctx + 0x6D32) = 14;
                }
                else
                {
                    *(u32 *)((char *)ctx + 0x6D2C) -= 1;
                    if (*(u32 *)((char *)ctx + 0x6D2C) > 0)
                    {
                        break;
                    }
                    *(u16 *)((char *)ctx + 0x6D32) = 15;
                }
            }
            break;
        case 14:
            *(u32 *)((char *)ctx + 0x6D2C) -= 1;
            if (*(u32 *)((char *)ctx + 0x6D2C) > 0)
            {
                break;
            }
            ret = 1;
            *(u16 *)((char *)ctx + 0x6D32) = 15;
            break;
        case 15:
            func_08009380(ch, 0x889, 1, 0);
            ((Node *)func_08008948(ctx))->v1(obj);
            *(u16 *)((char *)ctx + 0x6D32) = 16;
            break;
        case 16:
        {
            bool nz = (obj->unk_00 != 0);

            if (!nz)
            {
                done = 1;
            }
            break;
        }
        }
        if (seTrig && (*(u8 *)((char *)ctx + 0x6AB4) & 0x10))
        {
            func_0805E5A4((char *)ctx + 0x6AA0, 0x192);
            seTrig = 0;
        }
        switch (w6)
        {
        case 1:
            func_0805E5A4((char *)ctx + 0x6AC0, 0x370);
            func_08008B74((char *)ctx + 0xC, 0xA9);
            w6 = 2;
            break;
        case 2:
            if ((*(u8 *)((char *)ctx + 0x6AD4) & 4))
            {
                func_08008B90((char *)ctx + 0xC, 0xA9);
            }
            break;
        case 3:
            if ((*(u8 *)((char *)ctx + 0x6AD4) & 4))
            {
                func_0805E5A4((char *)ctx + 0x6AC0, 0x338);
                w6 = 0;
            }
            break;
        }
        switch (wA)
        {
        case 1:
            if (*(u32 *)((char *)ctx + 0x6B18) > 0xBC0000)
            {
                *(u32 *)((char *)ctx + 0x6B18) += 0xFFFFA000;
            }
            break;
        case 2:
            func_0805E5A4((char *)ctx + 0x6B00, 0x2B6);
            *(u32 *)((char *)ctx + 0x6B18) = 0xBC0000;
            wA = 0;
            break;
        }
        switch (wB)
        {
        case 1:
            if (*(u32 *)((char *)ctx + 0x6B38) > 0x3FFFFF)
            {
                /* fall through */
            }
            else
            {
                *(u32 *)((char *)ctx + 0x6B38) += 0x8000;
                break;
            }
        case 2:
            func_0805E5A4((char *)ctx + 0x6B20, 0x928);
            *(u32 *)((char *)ctx + 0x6B38) = 0x400000;
            wB = 0;
            break;
        }
        switch (*(u8 *)((char *)ctx + 0x6C6C) - 1)
        {
        case 0:
            *(u32 *)((char *)ctx + 0x6B5C) += 0x40000;
            *(u32 *)((char *)ctx + 0x6B7C) = *(u32 *)((char *)ctx + 0x6B5C);
            *(u32 *)((char *)ctx + 0x6B58) += 0xFFFF0000;
            *(u32 *)((char *)ctx + 0x6B78) += 0x40000;
            if (*(u32 *)((char *)ctx + 0x6B5C) > 0x5FFFFF)
            {
                *(u8 *)((char *)ctx + 0x6C6C) = 2;
            }
            break;
        case 1:
            *(u32 *)((char *)ctx + 0x6B5C) += 0x40000;
            *(u32 *)((char *)ctx + 0x6B7C) = *(u32 *)((char *)ctx + 0x6B5C);
            *(u32 *)((char *)ctx + 0x6B58) += 0x40000;
            *(u32 *)((char *)ctx + 0x6B78) += 0xFFFF0000;
            if (*(u32 *)((char *)ctx + 0x6B5C) <= 0x93FFFF)
            {
                break;
            }
            *(u8 *)((char *)ctx + 0x6C6C) = 3;
            /* fall through */
        case 2:
        case 8:
            *(u32 *)((char *)ctx + 0x6B58) = 0x1C0000;
            *(u32 *)((char *)ctx + 0x6B78) = 0xD40000;
            *(u32 *)((char *)ctx + 0x6B5C) = 0x940000;
            *(u32 *)((char *)ctx + 0x6B7C) = 0x940000;
            if (*(i8 *)((char *)ctx + 0x6C6C) == 3)
            {
                pcnt = 0x1E;
            }
            else
            {
                func_0805E5A4((char *)ctx + 0x6B40, 0x71C);
                func_0805E5A4((char *)ctx + 0x6B60, 0x71C);
                pcnt = 0;
            }
            *(u8 *)((char *)ctx + 0x6C6C) = 4;
            /* fall through */
        case 3:
            pcnt = (u8)(pcnt - 1);
            if ((i8)pcnt >= 0)
            {
                break;
            }
            func_0805E5A4((char *)ctx + 0x6B40, 0x71C);
            func_0805E5A4((char *)ctx + 0x6B60, 0x71C);
            *(u8 *)((char *)ctx + 0x6C6C) = 5;
            break;
        }
        *(u16 *)((char *)func_08008920(ctx) + 0x10) =
            *(u16 *)((char *)ctx + 0x6D30);
        *(u16 *)((char *)func_08008920(ctx) + 0x14) =
            *(u16 *)((char *)ctx + 0x6D30);
        *(u16 *)((char *)func_08008920(ctx) + 0x18) =
            *(u16 *)((char *)ctx + 0x6D30);
        *(u16 *)((char *)func_08008920(ctx) + 0x1C) =
            *(u16 *)((char *)ctx + 0x6D30);
        func_080024E0(ctx);
    } while (!done);

    delete (Node *)obj;
    return ret;
}
