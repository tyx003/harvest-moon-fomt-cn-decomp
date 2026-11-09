@ ==================================================================
@ 角色状态函数 BB（0x0803D928..0x0803DA5C，308 字节）
@
@ 【状态】未反编译成功，保留原始字节。
@   逻辑、跳表、字面池、尾部贴片全部还原，仅剩 63 字节差异，
@   全部来自「共享 return-2 贴片」的块序位置（-freorder-blocks 决策）。
@
@ 详细分析见 analysis/out/try/bh5/BB_分析.md
@ 最佳稿（差 63 字节）见下面的注释
@
@ 该函数在 32 个角色状态函数里唯一未匹配；其余 31 个已转 C++ 并逐字节匹配，
@ 位于 src/code_entities_0803D698/
@ ==================================================================

	.section .cn_fill_041b,"a",%progbits

	.global func_0803D928
	.thumb_func
func_0803D928:

	.incbin "rom/HMCN_original.gba", 0x3D928, 0x134

@ ==================================================================
@ 以下是最佳候选的源码（差 63 字节，未启用）
@
@ 三个关键点（都靠它从差 140 压到 63）：
@   1. return 4 必须写在源码末尾 —— 字面池才会落在 +0x30（ROM 的位置）
@   2. func_0803D2B8 返回 u8（ROM 有 lsls r0,r0,#24）
@   3. switch 的 case 体顺序是 12, 3, 19, 21, 25（不是 3 在前）
@
@ 剩余差异：gcc 把共享的 movs r0,#2 放到函数末尾，ROM 放在 case 12 测试之后，
@ 导致所有 beq/b 的位移差 1~0x12 个半字。
@
@ EC u32 func_0809FDBC(void * p);
@ EC u32 func_0809E510(void);
@ EC u32 func_0809FEC8(void * p);
@ EC void func_0803D1A0(void * out, void * src);
@ EC u8  func_0803D2B8(u32 a, u32 b);
@
@ EC u32 func_0803D928(void * self)
@ {
@     void *p = (char *)self + 7380;
@     u8 tmp[4];
@     u8 *q;
@     u8 a, b, c;
@     u32 n, v;
@     u8 r2;
@
@     if (func_0809FDBC(p) != 0)
@     {
@         if (func_0809E510() <= 59)
@         {
@             n = func_0809FEC8(p);
@
@             if (n == 31)
@                 return 3;
@
@             q = tmp;
@             func_0803D1A0(q, (char *)self + 16);
@             a = q[1];
@             b = q[2];
@             c = q[3];
@
@             if (a == 2 && b == 13)
@                 return 5;
@
@             if (func_0803D2B8(a, b))
@                 return 2;
@
@             v = *(u32 *)((char *)self + 8);
@
@             if (v == 3)
@                 return 2;
@
@             if (v == 4)
@                 return 2;
@
@             r2 = *(u8 *)((char *)self + 8520);
@
@             switch (n)
@             {
@             case 12:
@                 if (c != 1)
@                     return 1;
@                 return 2;
@
@             case 3:
@                 if (r2 == 0)
@                     return 2;
@                 if (c != 0)
@                     return 1;
@                 return 2;
@
@             case 19:
@                 if (r2 == 0)
@                     return 2;
@                 if (c == 2)
@                     return 2;
@                 if (c != 0)
@                     return 1;
@                 return 2;
@
@             case 21:
@                 if (c == 3)
@                     return 2;
@                 return 1;
@
@             case 25:
@                 if (r2 == 0)
@                     return 2;
@                 return 1;
@
@             case 31:
@             default:
@                 return 1;
@             }
@         }
@
@         return 4;
@     }
@
@     return 0;
@ }
@ ==================================================================
