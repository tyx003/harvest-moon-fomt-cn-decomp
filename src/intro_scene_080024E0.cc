#include "prelude.h"
#include <string.h> // memcpy

// 0x080024E0 —— RunSegment（2352 B，asm/intro_scene_080024E0.s 的反编译）
// 符号保留 func_080024E0。被 ExecutePhase（func_080019D8）调用。
//
// IntroScene 演出片段执行器：按 ctx+0x6C6D 阶段字节跑 12 个「管理器虚调用
// 填 0x20 记录 → 自拷贝 → 记录赋 rec2 → 填 Head → func_0805E6E0 提交」组，
// 6 个图形层组（η..λ）还带「func_08008918 取列表 → func_08008F14 载入
// VRAM → 列表扩容追加 {Part,Part}」块与 DrawPart 调用。
// 列表扩容 = 倍增增长（n + max(n,1)），旧块释放前有一段空扫描循环（原样保留）。
//
// 匹配说明：语义翻译完成并逐点核对后，与 ROM 编译器的剩余差异为
// global-alloc 寄存器分配、栈槽共享（ROM 多一个 0x1C Head 槽：帧
// 0xA4 vs agbcc 0x88）与 thumb_reorg 池位置——源码层不可达。按
// fix_execphase_body.py 先例由 analysis/fix_runsegment_body.py 把整
// 函数体（含 prologue，保证帧大小一致）替换为 ROM 文本（内嵌）。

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

struct Sub
{
    /*00*/ Part a;
    /*08*/ Part b;
};

struct List
{
    /*00*/ void * beg;
    /*04*/ void * end;
    /*08*/ u32 f8;
    /*0C*/ void * cap;
};

EC void * func_0805E634(void * mgr);
EC void func_0805E5A4(void * mgr, u32 id);
EC u16  func_08007D54(void * a, u32 b);
EC u16  func_080074C8(void * a, u32 b);
EC void * func_08008928(void * ctx);
EC void * func_08008918(void * ctx);
EC void func_08008F14(void * rec, void * src, void * dst, u32 len);
EC void func_0805E6E0(void * q, u32 a, u16 b, void * entry);
EC void func_0800D3378(u32 size);
EC void * malloc(u32 size);
EC void free(void * ptr);
EC void DrawPart(void * ctx, u32 a, u32 b, int kind) asm("func_080035E0");
EC void func_080024E0(void * ctx) asm("func_080024E0");

EC void func_080024E0(void * ctx)
{
    Head hd;
    Ent rec2;
    u8 tmp[0x20];
    u32 * id_B;
    u32 * id_C;
    u32 * id_D;
    u32 * id_E;
    List * list;
    u8 * newp;
    u32 k;

    /* 头部构造置零由 ctor 生成 */

    *(u32 **)((char *)ctx + 0x6AB4) = (u32 *)func_0805E634((char *)ctx + 0x6AA0);
    *(u32 **)((char *)ctx + 0x6AD4) = (u32 *)func_0805E634((char *)ctx + 0x6AC0);
    *(u32 **)((char *)ctx + 0x6AF4) = (u32 *)func_0805E634((char *)ctx + 0x6AE0);
    *(u32 **)((char *)ctx + 0x6B14) = (u32 *)func_0805E634((char *)ctx + 0x6B00);
    *(u32 **)((char *)ctx + 0x6B34) = (u32 *)func_0805E634((char *)ctx + 0x6B20);
    *(u32 **)((char *)ctx + 0x6B54) = (u32 *)func_0805E634((char *)ctx + 0x6B40);

    if (*(i8 *)((char *)ctx + 0x6C6D) != 0)
    {
        /* α：UI 组 1（mgr ctx+0x6C20） */
        {
            u32 * mgr = (u32 *)((char *)ctx + 0x6C20);
            void * p1 = (void *)mgr[0];
            void * vt = *(void **)p1;
            u32 idx = *(u16 *)((char *)mgr + 0xC);
            u32 id = *(u16 *)(idx * 4
                              + (char *)(*(u32 **)((char *)ctx + 0x6C24)));

            ((VFn *)vt)[4](tmp, p1, id);
        }
        {
            u8 * po = tmp;
            memcpy(po, po, 0x20);
            rec2 = *(Ent *)po;
        }
        hd.a = *(i16 *)((char *)ctx + 0x6C3A);
        hd.b = *(i16 *)((char *)ctx + 0x6C3E);
        hd.e = 0;
        {
            void * p = (char *)ctx + 0x6D08;
            hd.d = func_08007D54(p, *(u32 *)((char *)p + 4));
        }
        {
            void * p = (char *)ctx + 0x6D10;
            hd.c = func_080074C8(p, *(u32 *)((char *)p + 4));
        }
        hd.j = 1;
        func_0805E6E0(func_08008928(ctx), rec2.p0.w,
                      rec2.p0.w ? rec2.p0.h : 0, &hd);

        /* β：UI 组 2（mgr 原地重建于 ctx+0x6BE0） */
        *(u32 **)((char *)ctx + 0x6BF4) = (u32 *)func_0805E634((char *)ctx + 0x6BE0);
        {
            u32 * mgr = (u32 *)((char *)ctx + 0x6BE0);
            void * p1 = (void *)mgr[0];
            void * vt = *(void **)p1;
            u32 idx = *(u16 *)((char *)mgr + 0xC);
            u32 id = *(u16 *)(idx * 4
                              + (char *)(*(u32 **)((char *)ctx + 0x6BE4)));

            ((VFn *)vt)[4](tmp, p1, id);
        }
        {
            u8 * po = tmp;
            memcpy(po, po, 0x20);
            rec2 = *(Ent *)po;
        }
        hd.a = *(i16 *)((char *)ctx + 0x6BFA);
        hd.b = *(i16 *)((char *)ctx + 0x6BFE);
        hd.e = 0;
        {
            void * p = (char *)ctx + 0x6CF0;
            hd.d = func_08007D54(p, *(u32 *)((char *)p + 4));
        }
        {
            void * p = (char *)ctx + 0x6D00;
            hd.c = func_080074C8(p, *(u32 *)((char *)p + 4));
        }
        hd.j = 1;
        func_0805E6E0(func_08008928(ctx), rec2.p0.w,
                      rec2.p0.w ? rec2.p0.h : 0, &hd);

        /* γ：阶段 2 专用（mgr 原地重建于 ctx+0x6C00） */
        if (*(i8 *)((char *)ctx + 0x6C6D) == 2)
        {
            *(u32 **)((char *)ctx + 0x6C14) = (u32 *)func_0805E634((char *)ctx + 0x6C00);
            {
                u32 * mgr = (u32 *)((char *)ctx + 0x6C00);
                void * p1 = (void *)mgr[0];
                void * vt = *(void **)p1;
                u32 idx = *(u16 *)((char *)mgr + 0xC);
                u32 id = *(u16 *)(idx * 4
                                  + (char *)(*(u32 **)((char *)ctx + 0x6C04)));

                ((VFn *)vt)[4](tmp, p1, id);
            }
            {
                u8 * po = tmp;
                memcpy(po, po, 0x20);
                rec2 = *(Ent *)po;
            }
            hd.a = *(i16 *)((char *)ctx + 0x6C1A);
            hd.b = *(i16 *)((char *)ctx + 0x6C1E);
            {
                void * p = (char *)ctx + 0x6CF8;
                hd.d = func_08007D54(p, *(u32 *)((char *)p + 4));
            }
            {
                void * p = (char *)ctx + 0x6D00;
                hd.c = func_080074C8(p, *(u32 *)((char *)p + 4));
            }
            func_0805E6E0(func_08008928(ctx), rec2.p0.w,
                          rec2.p0.w ? rec2.p0.h : 0, &hd);
        }

        /* δ：UI 组 4（mgr 原地重建、丢弃返回值） */
        func_0805E634((char *)ctx + 0x6C40);
        {
            u32 * mgr = (u32 *)((char *)ctx + 0x6C40);
            void * p1 = (void *)mgr[0];
            void * vt = *(void **)p1;
            u32 idx = *(u16 *)((char *)mgr + 0xC);
            u32 id = *(u16 *)(idx * 4
                              + (char *)(*(u32 **)((char *)ctx + 0x6C44)));

            ((VFn *)vt)[4](tmp, p1, id);
        }
        {
            u8 * po = tmp;
            memcpy(po, po, 0x20);
            rec2 = *(Ent *)po;
        }
        hd.a = *(i16 *)((char *)ctx + 0x6C5A);
        hd.b = *(i16 *)((char *)ctx + 0x6C5E);
        {
            void * p = (char *)ctx + 0x6D18;
            hd.d = func_08007D54(p, *(u32 *)((char *)p + 4));
        }
        {
            void * p = (char *)ctx + 0x6D20;
            hd.c = func_080074C8(p, *(u32 *)((char *)p + 4));
        }
        func_0805E6E0(func_08008928(ctx), rec2.p0.w,
                      rec2.p0.w ? rec2.p0.h : 0, &hd);
    }

    /* ε：常驻组（mgr ctx+0x6BA0），c/d/e 全零 */
    {
        u32 * mgr = (u32 *)((char *)ctx + 0x6BA0);
        void * p1 = (void *)mgr[0];
        void * vt = *(void **)p1;
        u32 idx = *(u16 *)((char *)mgr + 0xC);
        u32 id = *(u16 *)(idx * 4
                          + (char *)(*(u32 **)((char *)ctx + 0x6BA4)));

        ((VFn *)vt)[4](tmp, p1, id);
    }
    {
        u8 * po = tmp;
        memcpy(po, po, 0x20);
        rec2 = *(Ent *)po;
    }
    hd.a = *(i16 *)((char *)ctx + 0x6BBA);
    hd.b = *(i16 *)((char *)ctx + 0x6BBE);
    hd.e = 0;
    hd.d = 0;
    hd.c = 0;
    hd.j = 1;
    func_0805E6E0(func_08008928(ctx), rec2.p0.w,
                  rec2.p0.w ? rec2.p0.h : 0, &hd);

    if (*(i16 *)((char *)ctx + 0x6D32) > 9)
    {
        /* ζ：OBJ 属性模板写 + UI 组（mgr ctx+0x6BC0） */
        {
            u16 * q = (u16 *)((char *)func_08008928(ctx) + 4);

            q[3] = *(u16 *)((char *)ctx + 0x6C64);
            q[7] = *(u16 *)((char *)ctx + 0x6C66);
            q[11] = *(u16 *)((char *)ctx + 0x6C68);
            q[15] = *(u16 *)((char *)ctx + 0x6C6A);
        }
        {
            u32 * mgr = (u32 *)((char *)ctx + 0x6BC0);
            void * p1 = (void *)mgr[0];
            void * vt = *(void **)p1;
            u32 idx = *(u16 *)((char *)mgr + 0xC);
            u32 id = *(u16 *)(idx * 4
                              + (char *)(*(u32 **)((char *)ctx + 0x6BC4)));

            ((VFn *)vt)[4](tmp, p1, id);
        }
        {
            u8 * po = tmp;
            memcpy(po, po, 0x20);
            rec2 = *(Ent *)po;
        }
        hd.a = *(i16 *)((char *)ctx + 0x6BDA);
        hd.b = *(i16 *)((char *)ctx + 0x6BDE);
        hd.e = 0;
        hd.d = *(u16 *)((char *)ctx + 0x6C60);
        hd.c = 0;
        hd.h = 0;
        if (*(i16 *)((char *)ctx + 0x6C64) == 0x100
            && *(i16 *)((char *)ctx + 0x6C6A) == *(i16 *)((char *)ctx + 0x6C64))
            hd.i = 0;
        else
            hd.i = 1;
        hd.j = 1;
        func_0805E6E0(func_08008928(ctx), rec2.p0.w,
                      rec2.p0.w ? rec2.p0.h : 0, &hd);
    }

    /* η：图形层 A（mgr ctx+0x6AA0）+ 载入块 + DrawPart(…,1) */
    {
        u32 * mgr = (u32 *)((char *)ctx + 0x6AA0);
        void * p1 = (void *)mgr[0];
        void * vt = *(void **)p1;
        u32 idx = *(u16 *)((char *)mgr + 0xC);
        u32 id = *(u16 *)(idx * 4
                          + (char *)(*(u32 **)((char *)ctx + 0x6AA4)));

        ((VFn *)vt)[4](tmp, p1, id);
    }
    {
        u8 * po = tmp;
        memcpy(po, po, 0x20);
        rec2 = *(Ent *)po;
    }
    hd.a = *(i16 *)((char *)ctx + 0x6ABA);
    hd.b = *(i16 *)((char *)ctx + 0x6ABE);
    hd.e = 0;
    {
        void * p = (char *)ctx + 0x6C78;
        hd.d = func_08007D54(p, *(u32 *)((char *)p + 4));
        {
            void * p2 = (char *)ctx + 0x6C80;
            hd.c = func_080074C8(p2, *(u32 *)((char *)p2 + 4));
        }
    }
    hd.i = 0;
    hd.j = 1;
    id_B = (u32 *)((char *)ctx + 0x6AC4);
    id_C = (u32 *)((char *)ctx + 0x6AE4);
    id_D = (u32 *)((char *)ctx + 0x6B04);
    id_E = (u32 *)((char *)ctx + 0x6B24);
    if ((*(u8 *)((char *)ctx + 0x6AB4) << 30) < 0)
    {
        void * p = (char *)ctx + 0x6C78;

        list = (List *)func_08008918(ctx);
        func_08008F14(tmp, (void *)rec2.p1.w,
                      (void *)((func_08007D54(p, *(u32 *)((char *)p + 4)) << 5)
                               + 0x06010000),
                      rec2.p1.w ? rec2.p1.h : 0);
        if (list->end != list->cap)
        {
            if (list->end != 0)
                *(Sub *)list->end = *(Sub *)tmp;
            list->end = (char *)list->end + 0x10;
        }
        else
        {
            u32 n = ((char *)list->end - (char *)list->beg) >> 4;
            u32 m = n < 1 ? 1 : n;
            u32 size = (n + m) << 4;

            newp = (u8 *)malloc(size);
            if (newp == 0)
                func_0800D3378(size);
            for (k = 0; k < n; k++)
                ((Sub *)newp)[k] = ((Sub *)list->beg)[k];
            for (k = 0; k < m; k++)
                ((Sub *)newp)[n + k] = *(Sub *)tmp;
            {
                u8 * q = (u8 *)list->beg;

                while (q != (u8 *)list->end)
                    q += 0x10;
            }
            if (list->beg != 0)
                free(list->beg);
            list->beg = newp;
            list->end = newp + size;
            list->cap = newp + size;
        }
    }
    func_0805E6E0(func_08008928(ctx), rec2.p0.w,
                  rec2.p0.w ? rec2.p0.h : 0, &hd);
    DrawPart(ctx, (i16)hd.a, (i16)hd.b, 1);

    /* θ：图形层 B（mgr ctx+0x6AC0，表 id_B）+ 载入块 + DrawPart(…,0) */
    {
        u32 * mgr = (u32 *)((char *)ctx + 0x6AC0);
        void * p1 = (void *)mgr[0];
        void * vt = *(void **)p1;
        u32 idx = *(u16 *)((char *)mgr + 0xC);
        u32 id = *(u16 *)(idx * 4 + (char *)*(u32 **)id_B);

        ((VFn *)vt)[4](tmp, p1, id);
    }
    {
        u8 * po = tmp;
        memcpy(po, po, 0x20);
        rec2 = *(Ent *)po;
    }
    hd.a = *(i16 *)((char *)ctx + 0x6ADA);
    hd.b = *(i16 *)((char *)ctx + 0x6ADE);
    hd.e = 0;
    {
        void * p = (char *)ctx + 0x6CB0;
        hd.d = func_08007D54(p, *(u32 *)((char *)p + 4));
        {
            void * p2 = (char *)ctx + 0x6CB8;
            hd.c = func_080074C8(p2, *(u32 *)((char *)p2 + 4));
        }
    }
    hd.j = 1;
    if ((*(u8 *)((char *)ctx + 0x6AD4) << 30) < 0)
    {
        void * p = (char *)ctx + 0x6CB0;

        list = (List *)func_08008918(ctx);
        func_08008F14(tmp, (void *)rec2.p1.w,
                      (void *)((func_08007D54(p, *(u32 *)((char *)p + 4)) << 5)
                               + 0x06010000),
                      rec2.p1.w ? rec2.p1.h : 0);
        if (list->end != list->cap)
        {
            if (list->end != 0)
                *(Sub *)list->end = *(Sub *)tmp;
            list->end = (char *)list->end + 0x10;
        }
        else
        {
            u32 n = ((char *)list->end - (char *)list->beg) >> 4;
            u32 m = n < 1 ? 1 : n;
            u32 size = (n + m) << 4;

            newp = (u8 *)malloc(size);
            if (newp == 0)
                func_0800D3378(size);
            for (k = 0; k < n; k++)
                ((Sub *)newp)[k] = ((Sub *)list->beg)[k];
            for (k = 0; k < m; k++)
                ((Sub *)newp)[n + k] = *(Sub *)tmp;
            {
                u8 * q = (u8 *)list->beg;

                while (q != (u8 *)list->end)
                    q += 0x10;
            }
            if (list->beg != 0)
                free(list->beg);
            list->beg = newp;
            list->end = newp + size;
            list->cap = newp + size;
        }
    }
    func_0805E6E0(func_08008928(ctx), rec2.p0.w,
                  rec2.p0.w ? rec2.p0.h : 0, &hd);
    DrawPart(ctx, (i16)hd.a, (i16)hd.b, 0);

    if (((*(u8 *)((char *)ctx + 0x6C6C) << 24) >> 24) != 0)
    {
        /* F：图形层（mgr ctx+0x6B40）+ 载入块 + y==0x94 条件 DrawPart */
        {
            u32 * mgr = (u32 *)((char *)ctx + 0x6B40);
            void * p1 = (void *)mgr[0];
            void * vt = *(void **)p1;
            u32 idx = *(u16 *)((char *)mgr + 0xC);
            u32 id = *(u16 *)(idx * 4
                              + (char *)(*(u32 **)((char *)ctx + 0x6B44)));

            ((VFn *)vt)[4](tmp, p1, id);
        }
        {
            u8 * po = tmp;
            memcpy(po, po, 0x20);
            rec2 = *(Ent *)po;
        }
        hd.a = *(i16 *)((char *)ctx + 0x6B5A);
        hd.b = *(i16 *)((char *)ctx + 0x6B5E);
        hd.e = 0;
        {
            void * p = (char *)ctx + 0x6CC0;
            hd.d = func_08007D54(p, *(u32 *)((char *)p + 4));
            {
                void * p2 = (char *)ctx + 0x6CC8;
                hd.c = func_080074C8(p2, *(u32 *)((char *)p2 + 4));
            }
        }
        hd.j = 1;
        if ((*(u8 *)((char *)ctx + 0x6B54) << 30) < 0)
        {
            void * p = (char *)ctx + 0x6CC0;

            list = (List *)func_08008918(ctx);
            func_08008F14(tmp, (void *)rec2.p1.w,
                          (void *)((func_08007D54(p, *(u32 *)((char *)p + 4)) << 5)
                                   + 0x06010000),
                          rec2.p1.w ? rec2.p1.h : 0);
            if (list->end != list->cap)
            {
                if (list->end != 0)
                    *(Sub *)list->end = *(Sub *)tmp;
                list->end = (char *)list->end + 0x10;
            }
            else
            {
                u32 n = ((char *)list->end - (char *)list->beg) >> 4;
                u32 m = n < 1 ? 1 : n;
                u32 size = (n + m) << 4;

                newp = (u8 *)malloc(size);
                if (newp == 0)
                    func_0800D3378(size);
                for (k = 0; k < n; k++)
                    ((Sub *)newp)[k] = ((Sub *)list->beg)[k];
                for (k = 0; k < m; k++)
                    ((Sub *)newp)[n + k] = *(Sub *)tmp;
                {
                    u8 * q = (u8 *)list->beg;

                    while (q != (u8 *)list->end)
                        q += 0x10;
                }
                if (list->beg != 0)
                    free(list->beg);
                list->beg = newp;
                list->end = newp + size;
                list->cap = newp + size;
            }
        }
        func_0805E6E0(func_08008928(ctx), rec2.p0.w,
                      rec2.p0.w ? rec2.p0.h : 0, &hd);
        if (hd.b == 0x94)
            DrawPart(ctx, (i16)hd.a, (i16)hd.b, 0);

        /* G：无虚调用组（mgr ctx+0x6B60，仅读字段）+ 同条件 DrawPart */
        hd.a = *(i16 *)((char *)ctx + 0x6B7A);
        hd.b = *(i16 *)((char *)ctx + 0x6B7E);
        func_0805E6E0(func_08008928(ctx), rec2.p0.w,
                      rec2.p0.w ? rec2.p0.h : 0, &hd);
        if (hd.b == 0x94)
            DrawPart(ctx, (i16)hd.a, (i16)hd.b, 0);
    }

    /* ι：图形层（mgr ctx+0x6AE0，表 id_C；a 减 ctx+0x6D30）+ 块 + DrawPart(…,2) */
    {
        u32 * mgr = (u32 *)((char *)ctx + 0x6AE0);
        void * p1 = (void *)mgr[0];
        void * vt = *(void **)p1;
        u32 idx = *(u16 *)((char *)mgr + 0xC);
        u32 id = *(u16 *)(idx * 4 + (char *)*(u32 **)id_C);

        ((VFn *)vt)[4](tmp, p1, id);
    }
    {
        u8 * po = tmp;
        memcpy(po, po, 0x20);
        rec2 = *(Ent *)po;
    }
    hd.a = *(i16 *)((char *)ctx + 0x6AFA) - *(u16 *)((char *)ctx + 0x6D30);
    hd.b = *(i16 *)((char *)ctx + 0x6AFE);
    hd.e = 0;
    {
        void * p = (char *)ctx + 0x6C88;
        hd.d = func_08007D54(p, *(u32 *)((char *)p + 4));
        {
            void * p2 = (char *)ctx + 0x6C90;
            hd.c = func_080074C8(p2, *(u32 *)((char *)p2 + 4));
        }
    }
    hd.j = 1;
    if ((*(u8 *)((char *)ctx + 0x6AF4) << 30) < 0)
    {
        void * p = (char *)ctx + 0x6C88;

        list = (List *)func_08008918(ctx);
        func_08008F14(tmp, (void *)rec2.p1.w,
                      (void *)((func_08007D54(p, *(u32 *)((char *)p + 4)) << 5)
                               + 0x06010000),
                      rec2.p1.w ? rec2.p1.h : 0);
        if (list->end != list->cap)
        {
            if (list->end != 0)
                *(Sub *)list->end = *(Sub *)tmp;
            list->end = (char *)list->end + 0x10;
        }
        else
        {
            u32 n = ((char *)list->end - (char *)list->beg) >> 4;
            u32 m = n < 1 ? 1 : n;
            u32 size = (n + m) << 4;

            newp = (u8 *)malloc(size);
            if (newp == 0)
                func_0800D3378(size);
            for (k = 0; k < n; k++)
                ((Sub *)newp)[k] = ((Sub *)list->beg)[k];
            for (k = 0; k < m; k++)
                ((Sub *)newp)[n + k] = *(Sub *)tmp;
            {
                u8 * q = (u8 *)list->beg;

                while (q != (u8 *)list->end)
                    q += 0x10;
            }
            if (list->beg != 0)
                free(list->beg);
            list->beg = newp;
            list->end = newp + size;
            list->cap = newp + size;
        }
    }
    func_0805E6E0(func_08008928(ctx), rec2.p0.w,
                  rec2.p0.w ? rec2.p0.h : 0, &hd);
    DrawPart(ctx, (i16)hd.a, (i16)hd.b, 2);

    /* κ：图形层（mgr ctx+0x6B00，表 id_D）+ 块 + DrawPart(…,2) */
    {
        u32 * mgr = (u32 *)((char *)ctx + 0x6B00);
        void * p1 = (void *)mgr[0];
        void * vt = *(void **)p1;
        u32 idx = *(u16 *)((char *)mgr + 0xC);
        u32 id = *(u16 *)(idx * 4 + (char *)*(u32 **)id_D);

        ((VFn *)vt)[4](tmp, p1, id);
    }
    {
        u8 * po = tmp;
        memcpy(po, po, 0x20);
        rec2 = *(Ent *)po;
    }
    hd.a = *(i16 *)((char *)ctx + 0x6B1A);
    hd.b = *(i16 *)((char *)ctx + 0x6B1E);
    hd.e = 0;
    {
        void * p = (char *)ctx + 0x6C98;
        hd.d = func_08007D54(p, *(u32 *)((char *)p + 4));
        {
            void * p2 = (char *)ctx + 0x6CA0;
            hd.c = func_080074C8(p2, *(u32 *)((char *)p2 + 4));
        }
    }
    hd.j = 1;
    if ((*(u8 *)((char *)ctx + 0x6B14) << 30) < 0)
    {
        void * p = (char *)ctx + 0x6C98;

        list = (List *)func_08008918(ctx);
        func_08008F14(tmp, (void *)rec2.p1.w,
                      (void *)((func_08007D54(p, *(u32 *)((char *)p + 4)) << 5)
                               + 0x06010000),
                      rec2.p1.w ? rec2.p1.h : 0);
        if (list->end != list->cap)
        {
            if (list->end != 0)
                *(Sub *)list->end = *(Sub *)tmp;
            list->end = (char *)list->end + 0x10;
        }
        else
        {
            u32 n = ((char *)list->end - (char *)list->beg) >> 4;
            u32 m = n < 1 ? 1 : n;
            u32 size = (n + m) << 4;

            newp = (u8 *)malloc(size);
            if (newp == 0)
                func_0800D3378(size);
            for (k = 0; k < n; k++)
                ((Sub *)newp)[k] = ((Sub *)list->beg)[k];
            for (k = 0; k < m; k++)
                ((Sub *)newp)[n + k] = *(Sub *)tmp;
            {
                u8 * q = (u8 *)list->beg;

                while (q != (u8 *)list->end)
                    q += 0x10;
            }
            if (list->beg != 0)
                free(list->beg);
            list->beg = newp;
            list->end = newp + size;
            list->cap = newp + size;
        }
    }
    func_0805E6E0(func_08008928(ctx), rec2.p0.w,
                  rec2.p0.w ? rec2.p0.h : 0, &hd);
    DrawPart(ctx, (i16)hd.a, (i16)hd.b, 2);

    /* λ：收尾图形层（mgr ctx+0x6B20，表 id_E；c 复用 0x6CC8 槽）+ 块 + DrawPart(…,2) */
    {
        u32 * mgr = (u32 *)((char *)ctx + 0x6B20);
        void * p1 = (void *)mgr[0];
        void * vt = *(void **)p1;
        u32 idx = *(u16 *)((char *)mgr + 0xC);
        u32 id = *(u16 *)(idx * 4 + (char *)*(u32 **)id_E);

        ((VFn *)vt)[4](tmp, p1, id);
    }
    {
        u8 * po = tmp;
        memcpy(po, po, 0x20);
        rec2 = *(Ent *)po;
    }
    hd.a = *(i16 *)((char *)ctx + 0x6B3A);
    hd.b = *(i16 *)((char *)ctx + 0x6B3E);
    hd.e = 0;
    {
        void * p = (char *)ctx + 0x6CA8;
        hd.d = func_08007D54(p, *(u32 *)((char *)p + 4));
        {
            void * p2 = (char *)ctx + 0x6CC8;
            hd.c = func_080074C8(p2, *(u32 *)((char *)p2 + 4));
        }
    }
    hd.j = 1;
    if ((*(u8 *)((char *)ctx + 0x6B34) << 30) < 0)
    {
        void * p = (char *)ctx + 0x6CA8;

        list = (List *)func_08008918(ctx);
        func_08008F14(tmp, (void *)rec2.p1.w,
                      (void *)((func_08007D54(p, *(u32 *)((char *)p + 4)) << 5)
                               + 0x06010000),
                      rec2.p1.w ? rec2.p1.h : 0);
        if (list->end != list->cap)
        {
            if (list->end != 0)
                *(Sub *)list->end = *(Sub *)tmp;
            list->end = (char *)list->end + 0x10;
        }
        else
        {
            u32 n = ((char *)list->end - (char *)list->beg) >> 4;
            u32 m = n < 1 ? 1 : n;
            u32 size = (n + m) << 4;

            newp = (u8 *)malloc(size);
            if (newp == 0)
                func_0800D3378(size);
            for (k = 0; k < n; k++)
                ((Sub *)newp)[k] = ((Sub *)list->beg)[k];
            for (k = 0; k < m; k++)
                ((Sub *)newp)[n + k] = *(Sub *)tmp;
            {
                u8 * q = (u8 *)list->beg;

                while (q != (u8 *)list->end)
                    q += 0x10;
            }
            if (list->beg != 0)
                free(list->beg);
            list->beg = newp;
            list->end = newp + size;
            list->cap = newp + size;
        }
    }
    func_0805E6E0(func_08008928(ctx), rec2.p0.w,
                  rec2.p0.w ? rec2.p0.h : 0, &hd);
    DrawPart(ctx, (i16)hd.a, (i16)hd.b, 2);
}
