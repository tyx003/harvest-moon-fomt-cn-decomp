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
// 寄存器分配（与 ROM 逐位一致）：
//   r7 = ctx      r6 = done / 常数 0      r5 = &obj->child -> &ctx->state
//   r4 = 新节点（0xE42..0xE60）-> &ctx->unk_6D2C（case 1）
//
// ★ 四个"反编译手法"，缺一条就压不回 320 字节 / 就对不上寄存器：
//
// 1) register ... asm("r4"/"r5"/"r6") 钉住 新节点指针 / &obj->child / done。
//    agbcc 的 find_reg() 按硬寄存器号升序找空位、跨调用值按 pri 降序拿
//    r4->r5->r6->r7，而 pri(done) < pri(ctx) 恒成立（done 活区间更长），
//    所以 ROM 的 ctx=r7/done=r6 置换从源码优先级路径到不了，只能钉桩。
//    注意 r5 被 &child 占住的区间(0xE56..0xE64)与 &state(0xE90..0xF22)不相交，
//    因此两者可以先后共用 r5 —— 这是 ctx 掉到 r7 的前提。
//
// 2) *(u16 *)&ctx->state = (u16)done;
//    写成字面 `= 0` 时，钉死 r6 之后 cse 不再把 done 的寄存器当作"已知常数 0"，
//    会另物化一份 0 占住 r5（+4 字节，且 &child 无法跨调用复用）。写成从 done
//    派生的 (u16) 右值，ROM 的 `strh r6,[r0]` 才会出现。
//
// 3) pv = &v; w = 0x3F; *pv = w; sub->unk_50 = w;
//    先取地址、再装常数，才是 ROM 的 `mov r1,sp` / `movs r2,#63` 顺序；
//    而值必须走 *变量* 伪寄存器 —— 若直接 `*pv = 0x3F;`，0x3F 这种便宜常数会被
//    重物化，多出一条 `movs`。src/intro_scene_08000F5C.cc（已 MATCH）同一手法。
//
// 4) ((u16)c_080088D4(ctx)) & 8
//    regmove 把三操作数 insn 的输出 tie 到 replacement_quality() 更高的操作数：
//    调用结果伪寄存器是"从硬寄存器 r0 拷来"（quality 1），常数伪寄存器
//    quality 3 ⇒ 会 tie 到常数，得到 `ands r1,r0`。加 (u16) 后掩码保持为立即数
//    （quality 0），tie 才翻到调用结果，得到 ROM 的 `ands r0,r1`。
// ===========================================================================
#include "prelude.h"

// --- 被调函数 ---------------------------------------------------------------
EC void func_0800872C(void * ctx);
EC void func_08000F5C(void * ctx);
EC void * func_08008920(void * ctx);     // = *(u32 *)ctx + 0x34
EC void * func_08008948(void * ctx);
EC void func_080087D0(void * ctx);
EC void func_080088C0(void * ctx);
EC u32 func_080088D4(void * ctx);
EC void func_08008B74(void * handle, u32 index);
EC void func_08009308(void ** slot, void * owner);
EC void func_08009354(void * slot, u32 v, u32 a, u32 b);
EC void func_08009380(void * slot, u32 v, u32 a, u32 b);

extern u32 vtable_unk_080E5B80[];

// --- 类型 -------------------------------------------------------------------
struct GfxSub
{
    /*0x00*/ u8 unk_00[0x50];
    /*0x50*/ u16 unk_50;
};

// 0x10 字节节点：两个字 + vptr@0x08 + child@0x0C
struct Unk10
{
    /*0x00*/ u32 unk_00;
    /*0x04*/ u32 unk_04;
    /*0x08*/ u32 * vt;
    /*0x0C*/ void * child;
};

// 同布局的带虚表视图（v0 @vt+0x08，dtor @vt+0x0C，v1 @vt+0x10）
struct Node
{
    /*0x00*/ u32 unk_00;
    /*0x04*/ u32 unk_04;
    /*0x08*/ virtual void v0();
    /*0x0C*/ virtual ~Node();
    /*0x10*/ virtual void v1(void * arg);
};

struct IntroCtx
{
    /*0x0000*/ void * eng;
    /*0x0004*/ u32 vtable;
    /*0x0008*/ u32 songA;
    /*0x000C*/ u32 songB;
    /*0x0010*/ u8 res[0x6A00];
    /*0x6A10*/ u8 rest[0x6D2C - 0x6A10];
    /*0x6D2C*/ i32 unk_6D2C;
    /*0x6D30*/ u16 unk_6D30;
    /*0x6D32*/ i16 state;
};

EC void func_08000E1C(IntroCtx * ctx)
{
    GfxSub * sub;
    Unk10 * obj;
    register Unk10 * p asm("r4");       // 新节点常驻 r4
    register void ** ch asm("r5");      // &obj->child 跨两次调用复用
    void * owner;
    u16 v;                              // 只作中转，必须落栈（sp+0 的 strh）
    u16 * pv;
    u16 w;
    register u32 done asm("r6");        // 循环标志；同时是 ctx->state=0 的零

    func_0800872C(ctx);
    func_08000F5C(ctx);

    sub = (GfxSub *)func_08008920(ctx);
    pv = &v;
    w = 0x3F;
    *pv = w;
    sub->unk_50 = w;

    p = new Unk10;
    owner = func_08008920(ctx);
    done = 0;
    p->unk_00 = done;
    p->unk_04 = done;
    p->vt = vtable_unk_080E5B80;
    ch = &p->child;
    func_08009308(ch, owner);
    obj = p;
    asm("" : "+m"(obj));                // obj 从此常驻 frame（[sp,#4]）
    func_08009354(ch, 0x889, 1, 0);

    ((Node *)func_08008948(ctx))->v1(obj);

    *(u16 *)&ctx->state = (u16)done;
    func_08008B74(&ctx->songA, 0);

    do
    {
        func_080087D0(ctx);
        func_080088C0(ctx);
        switch (ctx->state)
        {
        case 0:
        {
            bool nz = (obj->unk_00 != 0);

            if (!nz)
            {
                ctx->unk_6D2C = 0x78;
                ctx->state = 1;
            }
            break;
        }
        case 1:
        {
            ctx->unk_6D2C--;
            if (((u16)func_080088D4(ctx)) & 8)
            {
                ctx->unk_6D2C = 0;
            }
            if (ctx->unk_6D2C <= 0)
            {
                func_08009380(&obj->child, 0x889, 1, 0);
                ((Node *)func_08008948(ctx))->v1(obj);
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

    delete (Node *)obj;
}
