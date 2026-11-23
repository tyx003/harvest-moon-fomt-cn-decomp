@ ==================================================================
@ 01_boot：ARM 启动代码 0x0000C0-0x00018C（0xCC 字节）
@
@   0xC0  设置 IRQ/SVC 栈，等待 BIOS
@   0xE0  DMA3 拷贝 0x0877F610 -> 0x03000490（0x212 个字，进 IWRAM）
@   0x10C 调 0x080CFA65(0x02001F10, 0x02040000)（堆/内存初始化）
@   0x124 遍历 0x080E7A40 的初始化函数表并逐个调用
@   0x148 跳转 AgbMain（Thumb，0x0800018C），返回地址设为复位桩 0x08000180
@   0x180 Thumb 复位桩：RegisterRamReset + SoftReset
@
@ 对应美版命名：asm/_080000C0.s（无符号的 boot piece）
@ 字面池按 ROM 顺序手写；ldr 全部用显式 [pc, #imm]。
@ ==================================================================

	.section .cn_fill_001,"a",%progbits

	.arm
	.global _080000C0
_080000C0:
	mov	r0, #0x12		@ IRQ 模式
	msr	CPSR_fc, r0
	ldr	sp, [pc, #0x84]		@ 0x03007FA0  IRQ 栈
	mov	r0, #0x1F		@ SVC 模式
	msr	CPSR_fc, r0
	ldr	sp, [pc, #0x7C]		@ 0x03007F00  SVC/系统栈
	mov	r0, #3
	svc	0x00010000		@ BIOS 调用

	ldr	r3, [pc, #0x74]		@ 0x03000490  DMA3 目标（IWRAM）
	mov	r1, #0x04000000
	str	r3, [r1, #0xD8]		@ DMA3DAD
	ldr	r2, [pc, #0x6C]		@ 0x03000CD8  DMA3 终点
	sub	r3, r2, r3
	add	r3, r3, #3
	movs	r3, r3, lsr #2		@ 字数
	orrne	r2, r3, #0x84000000	@ 32bit + 使能
	ldrne	r3, [pc, #0x5C]		@ 0x0877F610  DMA3SAD
	strne	r3, [r1, #0xD4]
	strne	r2, [r1, #0xDC]		@ DMA3CNT

	ldr	r0, [pc, #0x54]		@ 0x02001F10
	ldr	r1, [pc, #0x54]		@ 0x02040000
	sub	r1, r1, r0
	ldr	r2, [pc, #0x50]		@ 0x080CFA65  初始化（堆）
	mov	lr, pc
	bx	r2

	ldr	r4, [pc, #0x48]		@ 0x080E7A40  初始化函数表
	ldr	r5, [r4], #4		@ 个数
	cmp	r5, #0
1:	ldrne	r6, [r4], #4		@ 函数指针
	cmpne	r6, #0
	movne	lr, pc
	bxne	r6
	subnes	r5, r5, #1
	bne	1b

	ldr	r1, [pc, #0x28]		@ 0x0800018D  AgbMain（Thumb）
	ldr	lr, [pc, #0x28]		@ 0x08000181  返回桩（Thumb）
	bx	r1

	@ ---- 字面池（按 ROM 顺序） ----
	.word	0x03007FA0
	.word	0x03007F00
	.word	0x03000490
	.word	0x03000CD8
	.word	0x0877F610
	.word	0x02001F10
	.word	0x02040000
	.word	0x080CFA65
	.word	0x080E7A40
	.word	0x0800018D
	.word	0x08000181

	.thumb
	.thumb_func
sub_08000180:
	movs	r0, #0xE0		@ RegisterRamReset 参数
	svc	1
	svc	0			@ SoftReset
	.short	0x0000			@ 填充
	bx	lr
	.short	0x0000
