#include "prelude.h"

// 0x080035E0 —— DrawPart（312 B，asm/intro_scene_080035E0.s 的反编译）
// 符号保留 func_080035E0（asm/intro_scene_080024E0.s 多处 bl 引用），
// C 名用 DrawPart（与上游 fomt 命名风格一致，同 StateFn_* 先例）。
//
// IntroScene 演出片段（RunSegment 每 segment 调一次）的绘制入口：
//   (ctx, a, b, kind)
//   kind 0/1/2：先发 SE 0x91A/0x91B/0x91C（实参 = ctx+0x6B80 管理器），
//   再从 ctx+0x6CD0/0x6CD8/0x6CE0 的 {ptr, [ptr+4]} 对取当前值写入 hd.d。
// 流程：
//   1. 构造置零 Head hd（0x1C：a..e 五个 u16、f、g/h 字节、i、j 字节）
//      与 4 项 Part{u32 w; u16 h;} 表 ents（各元素独立重算基址，见 ROM）；
//   2. switch(kind) 发音效并取值；
//   3. 经 ctx+0x6B80 管理器做虚调用（vt[4]，id 取自 ctx+0x6B84 数组的
//      ctx+0x6B8C 半字索引项），填 0x20 字节记录 out；
//   4. out 自拷贝（memcpy(dst,dst,0x20)，ROM 原样、无害）后整体赋给 ents；
//   5. 填 hd.a/b/e/c/j（c = func_080074C8(ctx+0x6CE8, [ctx+0x6CEC])）；
//   6. func_08008928(ctx) 取引擎队列，把
//      (ents.p0.w, ents.p0.w ? ents.p0.h : 0, &hd) 提交 func_0805E6E0。
//
// 匹配说明：序言只 spill r8（&ents）、kind 直接在 r3 上分发、out 不清零、
// 自拷贝保持真实 bl memcpy。与 ROM 编译器尚有三处顺序/寄存器选择差异
// （id 调度、虚调用实参物化点、尾段嵌套调用实参保持），由
// analysis/fix_drawpart_sched.py 做机械等价变换解决（见该文件头注）。
// po 局部指针用于让 agbcc 保留真实 bl memcpy（直接用数组名会被内联成
// ldm/stm，与 ROM 不符）。
//
//
// 演出片段的绘制入口：RunSegment 每段调用一次。
//   (ctx, a, b, kind)
//   kind: 0/1/2 = 播放 SE 0x91A/0x91B/0x91C 并从 ctx+0x6CD0/0x6CD8/0x6CE0
//         的 {ptr,[ptr+4]} 对取当前值写入 hd.d
// 流程：置零 Head hd 与 4 项 Part 表 → 按 kind 发音效/取值 →
//   经 ctx+0x6B80 管理器虚调用填 0x20 字节记录 → 自拷贝后整体赋给 ents →
//   hd.a/b/e/c/j 填头 → func_08008928(ctx) 取引擎队列，把
//   (ents.p0.w, ents.p0.w ? ents.p0.h : 0, hd) 提交 func_0805E6E0。
//
// 注：中间的 0x20 字节自拷贝（memcpy(dst,dst,0x20)）为 ROM 原样行为，
// 推测原源码即如此（无害）；为让 agbcc 保留真实 bl memcpy 调用而采用的
// 写法见函数体。

EC void func_0805E5A4(void * mgr, u32 id);
EC u16  func_08007D54(void * a, u32 b);
EC u16  func_080074C8(void * a, u32 b);
EC void * func_08008928(void * ctx);
EC void func_0805E6E0(void * q, u32 a, u16 b, void * entry);
#include <string.h> // memcpy

typedef void (*VFn)(void * out, void * self, u32 id);

struct Head
{
    /*00*/ u16 a;
    /*02*/ u16 b;
    /*04*/ u16 c;
    /*06*/ u16 d;
    /*08*/ u16 e;
    /*0C*/ u32 f;
    /*10*/ u8 g;
    /*11*/ u8 h;
    /*14*/ u32 i;
    /*18*/ u8 j;

    Head()
    {
        a = 0; b = 0; c = 0; d = 0; e = 0;
        f = 0; g = 0; h = 0; i = 0; j = 0;
    }
};

struct Part
{
    /*00*/ u32 w;
    /*04*/ u16 h;

    Part() { w = 0; h = 0; }
};

struct Ent
{
    /*00*/ Part p0;
    /*08*/ Part p1;
    /*10*/ Part p2;
    /*18*/ Part p3;
};

EC void DrawPart(void * ctx, u32 a, u32 b, int kind) asm("func_080035E0");

EC void DrawPart(void * ctx, u32 a, u32 b, int kind)
{
    Head hd;
    Ent ents;
    u8 out[0x20];

    switch (kind)
    {
    case 0:
        func_0805E5A4((char *)ctx + 0x6B80, 0x91A);
        {
            void * p = (char *)ctx + 0x6CD0;
            hd.d = func_08007D54(p, *(u32 *)((char *)p + 4));
        }
        break;

    case 1:
        func_0805E5A4((char *)ctx + 0x6B80, 0x91B);
        {
            void * p = (char *)ctx + 0x6CD8;
            hd.d = func_08007D54(p, *(u32 *)((char *)p + 4));
        }
        break;

    case 2:
        func_0805E5A4((char *)ctx + 0x6B80, 0x91C);
        {
            void * p = (char *)ctx + 0x6CE0;
            hd.d = func_08007D54(p, *(u32 *)((char *)p + 4));
        }
        break;
    }

    {
        u32 * mgr = (u32 *)((char *)ctx + 0x6B80);
        void * p1 = (void *)mgr[0];
        void * vt = *(void **)p1;
        u32 idx = *(u16 *)((char *)mgr + 0xC);
        u32 id = *(u16 *)(idx * 4
                          + (char *)(*(u32 **)((char *)ctx + 0x6B84)));

        ((VFn *)vt)[4](out, p1, id);
    }

    {
        u8 * po = out;
        memcpy(po, po, 0x20);
        ents = *(Ent *)po;
    }

    hd.a = a;
    hd.b = b;
    hd.e = 0;
    {
        void * p = (char *)ctx + 0x6CE8;
        hd.c = func_080074C8(p, *(u32 *)((char *)p + 4));
    }
    hd.j = 1;

    func_0805E6E0(func_08008928(ctx), ents.p0.w,
                  ents.p0.w != 0 ? ents.p0.h : 0, &hd);
}
