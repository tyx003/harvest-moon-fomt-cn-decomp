#include "prelude.h"
#include <string.h> // memcpy

// 0x080019D8 —— ExecutePhase（2824 B，asm/intro_scene_080019D8.s 的反编译）
// 符号保留 func_080019D8（asm/intro_scene_080024E0.s 的 bl 引用）。
//
// IntroScene 演出的阶段执行器（StepPlay 每帧调用）：
//   1. DMA 清屏：0x06007FE0 0x20 B + BG2..BG4 字符块 0x6000 起各 0x1000；
//   2. Unpack 主背景到 VRAM 0x06000000，调色板 DMA 到 0x05000000；
//   3. i=0..3 四次 Unpack 拼图：把 buf 的 32x32 图块行交织写进
//      VRAM 0xC000+i*0x1000 的双页面（+0/+0x800）；
//   4. 13 次经 func_08008920 发 LCD 影子寄存器（BG 滚动初值）；
//   5. 14 组「(SE) → 管理器虚调用填 0x20 记录 → 自拷贝 → 拷回 buf →
//      074C8/07D54 取 VRAM 目标 → func_08008E6C DMA」装载字幕/图形资源。
//
// 记录视图：pb/pc = buf+8/+0x10 的 Part{u32 w; u16 h;} 指针（寄存器宿主，
// h 访问必须经基址寄存器——Thumb 无 sp 相对 ldrh/strh），pd/out 为稀疏
// 局部（落槽 0x1030/0x1034），o = out 的 r6 缓存（G1 vcall 实参 = 内联
// buf+0x20，此后各组经 o）。id 表指针 id_c..id_l 落槽 0x1000..0x102C。
//
// 匹配说明：语义翻译完成并逐点核对后，与 ROM 编译器的剩余差异全部集中在
// global-alloc 寄存器分配与 thumb_reorg 池位置——CONST_COSTS 对 shiftable
// 常量的预物化（calls.c precompute_register_parameters）、循环 IV 拆分、
// QTY 优先级等均被证明源码层不可达（9-11 轮排查，见 反编译技术突破.md）。
// 由 analysis/fix_execphase_body.py 把 prologue 之后的函数体替换为 ROM
// 文本（unified→divided 语法转换，池值已核对为 CN 真值，.LM 调试标签
// 保留），与 fix_drawpart_sched.py 的后处理机制同类。

typedef void (*VFn)(void * out, void * self, u32 id);

struct Part
{
    /*00*/ u32 w;
    /*04*/ u16 h;
};

struct Ent
{
    /*00*/ Part p0;
    /*08*/ Part p1;
    /*10*/ Part p2;
    /*18*/ Part p3;
};

EC void func_08008EC0(i32 fill, void * dst, u32 len);
EC void func_08008E6C(void * src, void * dst, u32 len);
EC void Unpack(void * src, u32 dst);
EC void * func_08008920(void * ctx);
EC void func_0805E5A4(void * mgr, u32 id);
EC u16  func_080074C8(void * a, u32 b);
EC u16  func_08007D54(void * a, u32 b);
EC void func_0805E4D4(void * out, void * array, u32 idx);

EC void ExecutePhase(void * ctx) asm("func_080019D8");

EC void ExecutePhase(void * ctx)
{
    u8 buf[0x1000];
    u32 i;
    u32 * id_c;
    u32 * id_d;
    u32 * id_e;
    u32 * id_f;
    u32 * id_g;
    u32 * id_h;
    u32 * id_i;
    u32 * id_a;
    u32 * id_b;
    u32 * id_j;
    u32 * id_k;
    u32 * id_l;
    Part * pd;
    u8 * out;
    register Part * pc asm("sl");
    register Part * pb asm("sb");
    u32 d;
    u16 * node;
    u8 * o;

    func_08008EC0(0, (void *)0x06007FE0, 0x20);
    i32 fill = -1;
    func_08008EC0(fill, (void *)0x0600C000, 0x80 << 5);
    func_08008EC0(fill, (void *)0x0600D000, 0x80 << 5);
    func_08008EC0(fill, (void *)0x0600E000, 0x80 << 5);
    func_08008EC0(fill, (void *)0x0600F000, 0x80 << 5);
    Unpack((void *)0x084D1154, 0x06000000);
    func_08008E6C((void *)0x084D4AC4, (void *)0x05000000, 0x200);

    i = 0;
    pb = (Part *)(buf + 8);
    pc = (Part *)(buf + 0x10);
    pd = (Part *)(buf + 0x18);
    out = buf + 0x20;
    id_a = (u32 *)((char *)ctx + 0x6BA4);
    id_b = (u32 *)((char *)ctx + 0x6BC4);
    id_c = (u32 *)((char *)ctx + 0x6AA4);
    id_d = (u32 *)((char *)ctx + 0x6AC4);
    id_e = (u32 *)((char *)ctx + 0x6AE4);
    id_f = (u32 *)((char *)ctx + 0x6B04);
    id_g = (u32 *)((char *)ctx + 0x6B24);
    id_h = (u32 *)((char *)ctx + 0x6B44);
    id_i = (u32 *)((char *)ctx + 0x6B84);
    id_j = (u32 *)((char *)ctx + 0x6BE4);

    for (; i <= 3; i++)
    {
        u32 j;

        Unpack(((void **)0x080E7AA4)[i], (u32)buf);
        id_k = (u32 *)((char *)ctx + 0x6C04);
        id_l = (u32 *)((char *)ctx + 0x6C24);
        d = 0xC000 + (i << 12);
        j = 0;
        while (j <= 0x1F)
        {
            u32 dp = d + j * 0x40;
            u16 * s2 = (u16 *)(buf + 0x40) + j * 0x40;
            u16 * s1 = (u16 *)buf + j * 0x40;
            i32 k;

            for (k = 0x1F; k >= 0; k--)
            {
                *(u16 *)(0x06000000 + dp) = *s1;
                *(u16 *)(0x06000800 + dp) = *s2;
                s2 += 1;
                s1 += 1;
                dp += 1;
            }
            j += 1;
        }
    }

    /* 13 次 LCD 影子写：BG 滚动初值，同时暂存 *(u16*)buf */
    node = (u16 *)func_08008920(ctx);
    *(u16 *)buf = 0xFA << 5;
    node[0] = 0xFA << 5;
    node = (u16 *)func_08008920(ctx);
    *(u16 *)buf = 0x5843;
    node[4] = 0x5843;
    node = (u16 *)func_08008920(ctx);
    *(u16 *)buf = 0x5A42;
    node[5] = 0x5A42;
    node = (u16 *)func_08008920(ctx);
    *(u16 *)buf = 0x5C41;
    node[6] = 0x5C41;
    node = (u16 *)func_08008920(ctx);
    *(u16 *)buf = 0x5E40;
    node[7] = 0x5E40;
    node = (u16 *)func_08008920(ctx);
    *(u16 *)buf = 0;
    node[8] = 0;
    node = (u16 *)func_08008920(ctx);
    *(u16 *)buf = 0;
    node[9] = 0;
    node = (u16 *)func_08008920(ctx);
    *(u16 *)buf = 0;
    node[10] = 0;
    node = (u16 *)func_08008920(ctx);
    *(u16 *)buf = 0;
    node[11] = 0;
    node = (u16 *)func_08008920(ctx);
    *(u16 *)buf = 0;
    node[12] = 0;
    node = (u16 *)func_08008920(ctx);
    *(u16 *)buf = 0;
    node[13] = 0;
    node = (u16 *)func_08008920(ctx);
    *(u16 *)buf = 0;
    node[14] = 0;
    node = (u16 *)func_08008920(ctx);
    *(u16 *)buf = 0;
    node[15] = 0;

    /* 记录区清零（buf[8..0x1F]） */
    pb->w = 0;
    pb->h = 0;
    pc->w = 0;
    pc->h = 0;
    pd->w = 0;
    pd->h = 0;

    /* G1：标题图标（无 SE）+ 调色板/字符 DMA + 字符基址 */
    {
        u32 * mgr = (u32 *)((char *)ctx + 0x6BA0);
        void * p1 = (void *)mgr[0];
        void * vt = *(void **)p1;
        u32 id = *(u16 *)(*(u32 **)id_a
                          + (*(u16 *)((char *)mgr + 0xC)) * 4);

        ((VFn *)vt)[4]((u8 *)buf + 0x20, p1, id);
    }
    o = out;
    memcpy(o, o, 0x20);
    *(Ent *)buf = *(Ent *)o;
    func_08008E6C((char *)pc->w + 0x120, (void *)0x05000320, 0xE0);
    func_08008E6C((void *)pb->w, (void *)0x06010000,
                  pb->w ? pb->h : 0);
    *(u16 *)((char *)ctx + 0x6C60) = (pb->w ? pb->h : 0) >> 5;

    /* G2 */
    *(u32 *)((char *)ctx + 0x6BB8) = 0xF0 << 0xF;
    *(u32 *)((char *)ctx + 0x6BBC) = 0xFFA00000;
    {
        void * p1 = *(void **)((char *)ctx + 0x6BC0);
        void * vt = *(void **)p1;
        u32 id = *(u16 *)(*(u32 **)id_b
                          + (*(u16 *)((char *)ctx + 0x6BCC)) * 4);

        ((VFn *)vt)[4]((u8 *)buf + 0x20, p1, id);
    }
    memcpy(o, o, 0x20);
    *(Ent *)buf = *(Ent *)o;

    /* G3 */
    func_08008E6C((void *)pb->w,
                  (void *)(0x06010000
                           + ((u32)(i16)*(u16 *)((char *)ctx + 0x6C60) << 5)),
                  pb->w ? pb->h : 0);
    *(u32 *)((char *)ctx + 0x6BD8) = 0xF0 << 0xF;
    *(u32 *)((char *)ctx + 0x6BDC) = 0xB0 << 0xF;
    func_0805E5A4((char *)ctx + 0x6AA0, 0xB0 << 1);
    {
        void * p1 = *(void **)((char *)ctx + 0x6AA0);
        void * vt = *(void **)p1;
        u32 id = *(u16 *)(*(u32 **)id_c
                          + (*(u16 *)((char *)ctx + 0x6AAC)) * 4);

        ((VFn *)vt)[4]((u8 *)buf + 0x20, p1, id);
    }
    memcpy(o, o, 0x20);
    *(Ent *)buf = *(Ent *)o;
    {
        void * p = (char *)ctx + 0x6C80;
        func_08008E6C((void *)pc->w,
                      (void *)((func_080074C8(p, *(u32 *)((char *)p + 4)) << 5)
                               + 0x05000200),
                      pc->w ? pc->h : 0);
    }

    /* G4 */
    *(u32 *)((char *)ctx + 0x6AB8) = 0x84 << 0x11;
    *(u32 *)((char *)ctx + 0x6ABC) = 0x94 << 0x10;
    func_0805E5A4((char *)ctx + 0x6AC0, 0x342);
    {
        void * p1 = *(void **)((char *)ctx + 0x6AC0);
        void * vt = *(void **)p1;
        u32 id = *(u16 *)(*(u32 **)id_d
                          + (*(u16 *)((char *)ctx + 0x6ACC)) * 4);

        ((VFn *)vt)[4]((u8 *)buf + 0x20, p1, id);
    }
    memcpy(o, o, 0x20);
    *(Ent *)buf = *(Ent *)o;
    {
        void * p = (char *)ctx + 0x6CB8;
        func_08008E6C((void *)pc->w,
                      (void *)((func_080074C8(p, *(u32 *)((char *)p + 4)) << 5)
                               + 0x05000200),
                      pc->w ? pc->h : 0);
    }

    /* G5 */
    *(u32 *)((char *)ctx + 0x6AD8) = 0x6C80;
    *(u32 *)((char *)ctx + 0x6ADC) = 0x94 << 0x10;
    {
        void * p1 = *(void **)((char *)ctx + 0x6AE0);
        void * vt = *(void **)p1;
        u32 id = *(u16 *)(*(u32 **)id_e
                          + (*(u16 *)((char *)ctx + 0x6AEC)) * 4);

        ((VFn *)vt)[4]((u8 *)buf + 0x20, p1, id);
    }
    memcpy(o, o, 0x20);
    *(Ent *)buf = *(Ent *)o;
    {
        void * p = (char *)ctx + 0x6C90;
        func_08008E6C((void *)pc->w,
                      (void *)((func_080074C8(p, *(u32 *)((char *)p + 4)) << 5)
                               + 0x05000200),
                      pc->w ? pc->h : 0);
    }

    /* G6 */
    *(u32 *)((char *)ctx + 0x6AF8) = 0xA0 << 0xE;
    *(u32 *)((char *)ctx + 0x6AFC) = 0xA8 << 0xF;
    func_0805E5A4((char *)ctx + 0x6B00, 0x2B2);
    {
        void * p1 = *(void **)((char *)ctx + 0x6B00);
        void * vt = *(void **)p1;
        u32 id = *(u16 *)(*(u32 **)id_f
                          + (*(u16 *)((char *)ctx + 0x6B0C)) * 4);

        ((VFn *)vt)[4]((u8 *)buf + 0x20, p1, id);
    }
    memcpy(o, o, 0x20);
    *(Ent *)buf = *(Ent *)o;
    {
        void * p = (char *)ctx + 0x6CA0;
        func_08008E6C((void *)pc->w,
                      (void *)((func_080074C8(p, *(u32 *)((char *)p + 4)) << 5)
                               + 0x05000200),
                      pc->w ? pc->h : 0);
    }

    /* G7：双 SE */
    *(u32 *)((char *)ctx + 0x6B18) = 0x88 << 0x11;
    *(u32 *)((char *)ctx + 0x6B1C) = 0x94 << 0x10;
    func_0805E5A4((char *)ctx + 0x6B20, 0x924);
    {
        void * p1 = *(void **)((char *)ctx + 0x6B20);
        void * vt = *(void **)p1;
        u32 id = *(u16 *)(*(u32 **)id_g
                          + (*(u16 *)((char *)ctx + 0x6B2C)) * 4);

        ((VFn *)vt)[4]((u8 *)buf + 0x20, p1, id);
    }
    memcpy(o, o, 0x20);
    *(Ent *)buf = *(Ent *)o;
    *(u32 *)((char *)ctx + 0x6B38) = 0xFFF00000;
    *(u32 *)((char *)ctx + 0x6B3C) = 0x94 << 0x10;
    func_0805E5A4((char *)ctx + 0x6B40, 0xE6 << 3);
    func_0805E5A4((char *)ctx + 0x6B60, 0xE6 << 3);
    {
        void * p1 = *(void **)((char *)ctx + 0x6B40);
        void * vt = *(void **)p1;
        u32 id = *(u16 *)(*(u32 **)id_h
                          + (*(u16 *)((char *)ctx + 0x6B4C)) * 4);

        ((VFn *)vt)[4]((u8 *)buf + 0x20, p1, id);
    }
    memcpy(o, o, 0x20);
    *(Ent *)buf = *(Ent *)o;
    {
        void * p = (char *)ctx + 0x6CC8;
        func_08008E6C((void *)pc->w,
                      (void *)((func_080074C8(p, *(u32 *)((char *)p + 4)) << 5)
                               + 0x05000200),
                      pc->w ? pc->h : 0);
    }

    /* G8：GBC 打印机三连的第一组 */
    *(u32 *)((char *)ctx + 0x6B58) = 0xA0 << 0xE;
    *(u32 *)((char *)ctx + 0x6B5C) = 0x80 << 0xE;
    *(u32 *)((char *)ctx + 0x6B78) = 0xC8 << 0x10;
    *(u32 *)((char *)ctx + 0x6B7C) = 0x80 << 0xE;
    func_0805E5A4((char *)ctx + 0x6B80, 0x91A);
    {
        void * p1 = *(void **)((char *)ctx + 0x6B80);
        void * vt = *(void **)p1;
        u32 id = *(u16 *)(*(u32 **)id_i
                          + (*(u16 *)((char *)ctx + 0x6B8C)) * 4);

        ((VFn *)vt)[4]((u8 *)buf + 0x20, p1, id);
    }
    memcpy(o, o, 0x20);
    *(Ent *)buf = *(Ent *)o;
    {
        void * p = (char *)ctx + 0x6CE8;
        func_08008E6C((void *)pc->w,
                      (void *)((func_080074C8(p, *(u32 *)((char *)p + 4)) << 5)
                               + 0x05000200),
                      pc->w ? pc->h : 0);
    }

    /* G9 */
    func_08008E6C((void *)pb->w,
                  (void *)((func_08007D54((char *)ctx + 0x6CD0,
                                          *(u32 *)((char *)ctx + 0x6CD4)) << 5)
                           + 0x06010000),
                  pb->w ? pb->h : 0);

    /* G10 */
    func_0805E5A4((char *)ctx + 0x6B80, 0x91B);
    {
        void * p1 = *(void **)((char *)ctx + 0x6B80);
        void * vt = *(void **)p1;
        u32 id = *(u16 *)(*(u32 **)id_i
                          + (*(u16 *)((char *)ctx + 0x6B8C)) * 4);

        ((VFn *)vt)[4]((u8 *)buf + 0x20, p1, id);
    }
    memcpy(o, o, 0x20);
    *(Ent *)buf = *(Ent *)o;
    func_08008E6C((void *)pb->w,
                  (void *)((func_08007D54((char *)ctx + 0x6CD8,
                                          *(u32 *)((char *)ctx + 0x6CDC)) << 5)
                           + 0x06010000),
                  pb->w ? pb->h : 0);

    /* G11 */
    func_0805E5A4((char *)ctx + 0x6B80, 0x91C);
    {
        void * p1 = *(void **)((char *)ctx + 0x6B80);
        void * vt = *(void **)p1;
        u32 id = *(u16 *)(*(u32 **)id_i
                          + (*(u16 *)((char *)ctx + 0x6B8C)) * 4);

        ((VFn *)vt)[4]((u8 *)buf + 0x20, p1, id);
    }
    memcpy(o, o, 0x20);
    *(Ent *)buf = *(Ent *)o;
    func_08008E6C((void *)pb->w,
                  (void *)((func_08007D54((char *)ctx + 0x6CE0,
                                          *(u32 *)((char *)ctx + 0x6CE4)) << 5)
                           + 0x06010000),
                  pb->w ? pb->h : 0);

    /* G12 */
    func_0805E5A4((char *)ctx + 0x6BE0, 2);
    {
        void * p1 = *(void **)((char *)ctx + 0x6BE0);
        void * vt = *(void **)p1;
        u32 id = *(u16 *)(*(u32 **)id_j
                          + (*(u16 *)((char *)ctx + 0x6BEC)) * 4);

        ((VFn *)vt)[4]((u8 *)buf + 0x20, p1, id);
    }
    memcpy(o, o, 0x20);
    *(Ent *)buf = *(Ent *)o;
    {
        void * p = (char *)ctx + 0x6D00;
        func_08008E6C((void *)pc->w,
                      (void *)((func_080074C8(p, *(u32 *)((char *)p + 4)) << 5)
                               + 0x05000200),
                      pc->w ? pc->h : 0);
    }

    /* G13 */
    func_08008E6C((void *)pb->w,
                  (void *)((func_08007D54((char *)ctx + 0x6CF0,
                                          *(u32 *)((char *)ctx + 0x6CF4)) << 5)
                           + 0x06010000),
                  pb->w ? pb->h : 0);
    *(u32 *)((char *)ctx + 0x6BFC) = 0xE0 << 0xF;
    func_0805E5A4((char *)ctx + 0x6C00, 5);
    {
        void * p1 = *(void **)((char *)ctx + 0x6C00);
        void * vt = *(void **)p1;
        u32 id = *(u16 *)(*(u32 **)id_k
                          + (*(u16 *)((char *)ctx + 0x6C0C)) * 4);

        ((VFn *)vt)[4]((u8 *)buf + 0x20, p1, id);
    }
    memcpy(o, o, 0x20);
    *(Ent *)buf = *(Ent *)o;
    func_08008E6C((void *)pb->w,
                  (void *)((func_08007D54((char *)ctx + 0x6CF8,
                                          *(u32 *)((char *)ctx + 0x6CFC)) << 5)
                           + 0x06010000),
                  pb->w ? pb->h : 0);

    /* G14（收尾）：字幕参数 + 5E4D4 填充 + 双 DMA */
    *(u32 *)((char *)ctx + 0x6C1C) = 0xE0 << 0xF;
    {
        void * p1 = *(void **)((char *)ctx + 0x6C20);
        void * vt = *(void **)p1;
        u32 id = *(u16 *)(*(u32 **)id_l
                          + (*(u16 *)((char *)ctx + 0x6C2C)) * 4);

        ((VFn *)vt)[4]((u8 *)buf + 0x20, p1, id);
    }
    memcpy(o, o, 0x20);
    *(Ent *)buf = *(Ent *)o;
    {
        void * p = (char *)ctx + 0x6D10;
        func_08008E6C((void *)pc->w,
                      (void *)((func_080074C8(p, *(u32 *)((char *)p + 4)) << 5)
                               + 0x05000200),
                      pc->w ? pc->h : 0);
    }
    func_08008E6C((void *)pb->w,
                  (void *)((func_08007D54((char *)ctx + 0x6D08,
                                          *(u32 *)((char *)ctx + 0x6D0C)) << 5)
                           + 0x06010000),
                  pb->w ? pb->h : 0);
    *(u32 *)((char *)ctx + 0x6C38) = 0xF0 << 0xF;
    *(u32 *)((char *)ctx + 0x6C3C) = 0x90 << 0x10;
    func_0805E4D4(o, (char *)ctx + 0x6A40, 0);
    memcpy(o, o, 0x20);
    *(Ent *)buf = *(Ent *)o;
    {
        void * p = (char *)ctx + 0x6D20;
        func_08008E6C((void *)pc->w,
                      (void *)((func_080074C8(p, *(u32 *)((char *)p + 4)) << 5)
                               + 0x05000200),
                      pc->w ? pc->h : 0);
    }
    func_08008E6C((void *)pb->w,
                  (void *)((func_08007D54((char *)ctx + 0x6D18,
                                          *(u32 *)((char *)ctx + 0x6D1C)) << 5)
                           + 0x06010000),
                  pb->w ? pb->h : 0);
    *(u32 *)((char *)ctx + 0x6C5C) = 0xF0 << 0xF;
}
