// ===========================================================================
// func_08000914 @ 0x08000914 —— IntroScene ctx 构造函数
// 1104 B = 函数体 924（0x08000914..0x08000CB0）+ 字面池 45 字（0x08000CB0..0x08000D64）
//
// 语义：工厂 func_08003718 调 mem->ctx = func_08000914(__builtin_new(0x6D34))；
// 本函数初始化过场动画上下文（3 个 SprRes + 14 个 Anim + 2 个 gfx 上下文 +
// 22 个精灵槽 + 尾部 4 个清零）并返回 mem 本身。u4 笔记：notes/u4/NOTES.md。
//
// 匹配手法（区别于 u4 §6.4「需改编译器」的结论，全部源码层解决）：
// 1. 长期值钉桩：self=r5、zero=r6、sprC=r8、sprA=r9(sb)、sprB=r10(sl)；
//    res/an/gfx/slot 是先后不重叠的短伪寄存器，编译器自然复用 r4（ROM 同）。
// 2. ★ Anim 的 w/h 参数钉进实参寄存器（register u32 wv asm("r2")/hv asm("r3")）：
//    calls.c 的 precompute_register_parameters() 只预计算「rtx 不是 REG」的实参，
//    钉进 r2/r3 的实参被跳过 —— 0x100(×14)/0x730(×2) 不再被 CSE 合并进
//    callee-saved 寄存器（u4 §6.4 的单一根因），而钉桩赋值本身恰好生成
//    ROM 的 movs+lsls（可移位）/ ldr 池（不可移位）形态。
//    arg0/arg1 同样钉 r0/r1，保证发射顺序：基址 → res → w → h → bl。
// 3. ★ 每个站点算 self+K 的「池临时」用 asm 空屏障钉在交替的 r1/r0 上：
//      oft = K; asm("" : "+r"(oft)); an = (u8*)self + oft;
//    单纯的 register asm 钉桩会被常量传播优化掉（值透明时寄存器位置无意义），
//    空屏障让值不可传播、强制留在钉住的寄存器。ROM 里该临时按站点序严格
//    交替 r1,r0,r1,r0,...（14 anim + 2 gfx + 22 slot + 尾部），可移位偏移
//    （0x6B00/0x6B80/0x6C00/0x6C80/0x6D00）呈 movs+lsls 进 r0。
// 4. sprA/sprC 站点保持值透明（不加屏障）：arg0 从 r0 的现值转发，
//    才没有 ROM 里也没有的 mov r0,r9 / mov r0,r8。
// 5. sprB 站点加屏障：地址算完只留在 r10，随后 oft 复用为源指针，
//    arg0 必须 mov r0,r10（ROM 0x0800095C 的形态）。
// 7. gfx 站点 A 的 0x300 同样钉进实参寄存器 r2（否则预计算会把 arg0/arg1 的
//    发射顺序排到常量物化之后）；gfx B 的 9/7 是便宜常量，无需处理。
// 8. zero 在第 1 个 anim 调用之后、两条 store 之前赋 0（ROM 0x08000982）；
//    尾部 4 个清零写成「偏移游标 oft(r1) + 地址 adr(r0)」，只让 0x6D28 进字面池，
//    其余由 adds #4 / subs #0xBF / adds #1 派生（ROM 形态，u4 §3）。
//
// 构建管线（Makefile 为本目标单列规则）：cpp | agbcp | align_sections.sh 后，
// 由 analysis/fix_end_pool.py 把字面池从 [b.n 跳池][池][epilogue] 重排为
// ROM 的 [epilogue][池] —— agbcc 的 find_barrier 在直线函数尾自建 barrier 刷池，
// 与 ROM 编译器的池位置差异无法用源码表达，也不改编译器，靠 .s 后处理解决
// （同 splice_cn_blobs.py 的既有机制）。
// ===========================================================================
#include "prelude.h"

// --- 被调函数（原型按调用点反推，全仓库此前无声明，见 notes/u4 §4）---------
EC void func_0800844C(void * self);                       // 基类构造：self->[4] = vtable
EC void func_08008B5C(void * self, u32 index);            // self->[0] = func_08008B2C(index)
EC void Unpack(void * src, void * dst);                   // 0x080D07E4 LZ 解压
EC void func_0805E410(void * self, void * src);           // SprRes 构造（0x30 字节）
EC void func_0805E568(void * self, void * res, u32 w, u32 h); // Anim 初始化（0x20 字节）
EC void func_0800787C(void * self);                       // 槽初始化 A（配 func_08007B5C）
EC void func_08007A30(void * self, u32 a, u32 b);
EC u32 func_08007B5C(void * self, u32 n);
EC void func_08007130(void * self);                       // 槽初始化 B（配 func_08007374）
EC void func_080071C4(void * self, u32 a, u32 b);
EC u32 func_08007374(void * self);

// ROM 字面值。ELF 的 .set 符号（vtable_unk_080E5A0C=0x080E4EAC、
// gUnk_08747A74=0x08746F14 等）与 CN ROM 真值不一致，会写错池字，
// 与 src/intro_scene_08000F5C.cc 同款处理：直接写字面值。
#define INTRO_VTABLE ((void *)0x080E4E4C)
#define INTRO_UNPACK ((void *)0x084CDBDC)
#define SPRB_SRC 0x084D4CC4
#define SPRC_SRC 0x08311B84

// --- 类型 -------------------------------------------------------------------
// Anim：0x20 字节。本函数只写 [0x18]/[0x1C]（func_0805E568 写其余字段）。
struct Anim
{
    /*0x00*/ u8 unk_00[0x18];
    /*0x18*/ u32 unk_18;
    /*0x1C*/ u32 unk_1C;
};

// 0x6C78 起 22 个 8 字节槽：func_0800787C/func_08007130 初始化 [0]，
// 再把 func_08007B5C/func_08007374 的返回值存进 [4]。
struct SpriteSlot
{
    /*0x00*/ u32 unk_0;
    /*0x04*/ u32 unk_4;
};

// ctx = malloc(0x6D34)；本函数不碰 0x6D30。
struct IntroCtx
{
    /*0x0000*/ u8 unk_0000[4];
    /*0x0004*/ void * vtable;
    /*0x0008*/ u32 songA;
    /*0x000C*/ u32 songB;
    /*0x0010*/ u8 res[0x6A00];
    /*0x6A10*/ u8 sprA[0x30];
    /*0x6A40*/ u8 sprB[0x30];
    /*0x6A70*/ u8 sprC[0x30];
    /*0x6AA0*/ Anim anims[14];
    /*0x6C60*/ u8 unk_6C60[0x0D];
    /*0x6C6D*/ u8 unk_6C6D;
    /*0x6C6E*/ u8 unk_6C6E;
    /*0x6C6F*/ u8 unk_6C6F;
    /*0x6C70*/ u32 gfxCtxA;
    /*0x6C74*/ u32 gfxCtxB;
    /*0x6C78*/ SpriteSlot slots[22];
    /*0x6D28*/ u32 unk_6D28;
    /*0x6D2C*/ u32 unk_6D2C;
};

// 空屏障：让钉桩变量在消费点之前不可被常量传播/重物化，强制留在钉住的寄存器。
#define PIN(x) asm("" : "+r"(x))

// --- Anim 站点：池临时 TREG → 基址 r4 → a0(r0) → a1(r1) → w(r2) → h(r3) → bl ---
#define ANIM_SITE(i, TREG, RES, W)                                                 \
    {                                                                              \
        {                                                                          \
            register u32 oft asm(TREG);                                            \
                                                                                   \
            oft = 0x6AA0 + (i) * 0x20;                                             \
            PIN(oft);                                                              \
            an = (Anim *)((u8 *)self + oft);                                       \
        }                                                                          \
        {                                                                          \
            register void * a0 asm("r0");                                          \
            register void * a1 asm("r1");                                          \
            register u32 wv asm("r2");                                             \
            register u32 hv asm("r3");                                             \
                                                                                   \
            a0 = an;                                                               \
            a1 = (RES);                                                            \
            wv = (W);                                                              \
            hv = 0x100;                                                            \
            func_0805E568(a0, a1, wv, hv);                                         \
            an->unk_18 = zero;                                                     \
            an->unk_1C = zero;                                                     \
        }                                                                          \
    }

// --- 精灵槽两种站点（TREG = 池临时）-------------------------------------------
#define SLOT_A(i, TREG, N)                                                         \
    {                                                                              \
        {                                                                          \
            register u32 oft asm(TREG);                                            \
                                                                                   \
            oft = 0x6C78 + (i) * 8;                                                \
            PIN(oft);                                                              \
            slot = (SpriteSlot *)((u8 *)self + oft);                               \
        }                                                                          \
        func_0800787C(slot);                                                       \
        slot->unk_4 = func_08007B5C(slot, (N));                                    \
    }
#define SLOT_B(i, TREG)                                                            \
    {                                                                              \
        {                                                                          \
            register u32 oft asm(TREG);                                            \
                                                                                   \
            oft = 0x6C78 + (i) * 8;                                                \
            PIN(oft);                                                              \
            slot = (SpriteSlot *)((u8 *)self + oft);                               \
        }                                                                          \
        func_08007130(slot);                                                       \
        slot->unk_4 = func_08007374(slot);                                         \
    }

EC void * func_08000914(void * mem)
{
    register IntroCtx * self asm("r5");
    register u8 * sprC asm("r8");       // ctx+0x6A70，anims[0..7] 的资源
    register u8 * sprA asm("r9");       // ctx+0x6A10，anims[8..12] 的资源
    register u8 * sprB asm("r10");      // ctx+0x6A40，anims[13] 的资源
    register u32 zero asm("r6");        // 30 处 store 复用的 0
    u8 * res;
    Anim * an;
    SpriteSlot * slot;
    u32 * gfx;

    self = (IntroCtx *)mem;
    func_0800844C(mem);
    self->vtable = INTRO_VTABLE;

    func_08008B5C(&self->songA, 0);
    func_08008B5C(&self->songB, 1);

    res = self->res;
    Unpack(INTRO_UNPACK, res);

    {   // sprA（ROM 0x948：池临时 r0，值透明 → arg0 从 r0 转发，无 mov r0,r9）
        register u32 oft asm("r0");

        oft = 0x6A10;
        oft += (u32)self;
        sprA = (u8 *)oft;
    }
    func_0805E410(sprA, res);

    {   // sprB（ROM 0x954：池临时 r1；屏障后地址只留在 r10 —— arg0 必须 mov r0,r10）
        register u32 oft asm("r1");

        oft = 0x6A40;
        PIN(oft);
        oft += (u32)self;
        sprB = (u8 *)oft;
        oft = SPRB_SRC;
        func_0805E410(sprB, (void *)oft);
    }

    {   // sprC（ROM 0x962：池临时 r0，值透明 → arg0 从 r0 转发，无 mov r0,r8）
        register u32 oft asm("r0");

        oft = 0x6A70;
        oft += (u32)self;
        sprC = (u8 *)oft;
    }
    func_0805E410(sprC, (void *)SPRC_SRC);

    {   // anims[0] 展开写：zero = 0 落在 bl 之后、两条 store 之前（ROM 0x982）
        {
            register u32 oft asm("r1");

            oft = 0x6AA0;
            PIN(oft);
            an = (Anim *)((u8 *)self + oft);
        }
        {
            register void * a0 asm("r0");
            register void * a1 asm("r1");
            register u32 wv asm("r2");
            register u32 hv asm("r3");

            a0 = an;
            a1 = sprC;
            wv = 0x160;
            hv = 0x100;
            func_0805E568(a0, a1, wv, hv);
            zero = 0;
            an->unk_18 = zero;
            an->unk_1C = zero;
        }
    }
    ANIM_SITE(1, "r0", sprC, 0x342)
    ANIM_SITE(2, "r1", sprC, 0x788)
    ANIM_SITE(3, "r0", sprC, 0x2B2)
    ANIM_SITE(4, "r1", sprC, 0x924)
    ANIM_SITE(5, "r0", sprC, 0x730)
    ANIM_SITE(6, "r1", sprC, 0x730)
    ANIM_SITE(7, "r0", sprC, 0x91A)
    ANIM_SITE(8, "r1", sprA, 0)
    ANIM_SITE(9, "r0", sprA, 1)
    ANIM_SITE(10, "r1", sprA, 2)
    ANIM_SITE(11, "r0", sprA, 5)
    ANIM_SITE(12, "r1", sprA, 8)
    ANIM_SITE(13, "r0", sprB, 0)

    {   // gfx 上下文 A（池临时 r1；0x300 钉 r2，保证参数顺序发射）
        {
            register u32 oft asm("r1");

            oft = 0x6C70;
            PIN(oft);
            gfx = (u32 *)((u8 *)self + oft);
        }
        func_0800787C(gfx);
        {
            register void * a0 asm("r0");
            register u32 a1 asm("r1");
            register u32 a2 asm("r2");

            a0 = gfx;
            a1 = 0;
            a2 = 0x300;
            func_08007A30(a0, a1, a2);
        }
    }

    {   // gfx 上下文 B（池临时 r0）
        {
            register u32 oft asm("r0");

            oft = 0x6C74;
            PIN(oft);
            gfx = (u32 *)((u8 *)self + oft);
        }
        func_08007130(gfx);
        func_080071C4(gfx, 9, 7);
    }

    SLOT_A(0, "r1", 4)
    SLOT_B(1, "r0")
    SLOT_A(2, "r1", 4)
    SLOT_B(3, "r0")
    SLOT_A(4, "r1", 4)
    SLOT_B(5, "r0")
    SLOT_A(6, "r1", 4)
    SLOT_A(7, "r0", 2)
    SLOT_B(8, "r1")
    SLOT_A(9, "r0", 2)
    SLOT_B(10, "r1")
    SLOT_A(11, "r0", 1)
    SLOT_A(12, "r1", 1)
    SLOT_A(13, "r0", 3)
    SLOT_B(14, "r1")
    SLOT_A(15, "r0", 5)
    SLOT_A(16, "r1", 5)
    SLOT_B(17, "r0")
    SLOT_A(18, "r1", 6)
    SLOT_B(19, "r0")
    SLOT_A(20, "r1", 2)
    SLOT_B(21, "r0")

    {   // 尾部 4 个清零：偏移游标 oft(r1)，地址固定进 r0（ROM：adds #4 / subs #0xBF / adds #1）
        register u32 oft asm("r1");
        register u8 * adr asm("r0");

        oft = 0x6D28;
        PIN(oft);
        adr = (u8 *)self + oft;
        *(u32 *)adr = zero;
        oft += 4;
        adr = (u8 *)self + oft;
        *(u32 *)adr = zero;
        oft -= 0xBF;
        adr = (u8 *)self + oft;
        *(u8 *)adr = zero;
        oft += 1;
        adr = (u8 *)self + oft;
        *(u8 *)adr = zero;
    }

    return self;
}
