    .INCLUDE "asm/macro.inc"
    .SYNTAX UNIFIED

    thumb_func_start func_08000914
func_08000914: @ 0x08000914
    push {r4, r5, r6, lr}
    mov r6, sl
    mov r5, sb
    mov r4, r8
    push {r4, r5, r6}
    adds r5, r0, #0
    bl func_0800844C
    ldr r0, .L08000CB0 @ =vtable_unk_080E5A0C
    str r0, [r5, #4]
    adds r0, r5, #0
    adds r0, #8
    movs r1, #0
    bl func_08008B5C
    adds r0, r5, #0
    adds r0, #0xc
    movs r1, #1
    bl func_08008B5C
    adds r4, r5, #0
    adds r4, #0x10
    ldr r0, .L08000CB4 @ =gUnk_08747A74
    adds r1, r4, #0
    bl Unpack
    ldr r0, .L08000CB8 @ =0x00006A10
    adds r0, r0, r5
    mov sb, r0
    adds r1, r4, #0
    bl func_0805E410
    ldr r1, .L08000CBC @ =0x00006A40
    adds r1, r1, r5
    mov sl, r1
    ldr r1, .L08000CC0 @ =gUnk_0874E530
    mov r0, sl
    bl func_0805E410
    ldr r0, .L08000CC4 @ =0x00006A70
    adds r0, r0, r5
    mov r8, r0
    ldr r1, .L08000CC8 @ =gUnk_0858BA28
    bl func_0805E410
    ldr r1, .L08000CCC @ =0x00006AA0
    adds r4, r5, r1
    adds r0, r4, #0
    mov r1, r8
    movs r2, #0xb0
    lsls r2, r2, #1
    movs r3, #0x80
    lsls r3, r3, #1
    bl func_0805E568
    movs r6, #0
    str r6, [r4, #0x18]
    str r6, [r4, #0x1c]
    ldr r0, .L08000CD0 @ =0x00006AC0
    adds r4, r5, r0
    adds r0, r4, #0
    mov r1, r8
    ldr r2, .L08000CD4 @ =0x00000342
    movs r3, #0x80
    lsls r3, r3, #1
    bl func_0805E568
    str r6, [r4, #0x18]
    str r6, [r4, #0x1c]
    ldr r1, .L08000CD8 @ =0x00006AE0
    adds r4, r5, r1
    adds r0, r4, #0
    mov r1, r8
    movs r2, #0xf1
    lsls r2, r2, #3
    movs r3, #0x80
    lsls r3, r3, #1
    bl func_0805E568
    str r6, [r4, #0x18]
    str r6, [r4, #0x1c]
    movs r0, #0xd6
    lsls r0, r0, #7
    adds r4, r5, r0
    adds r0, r4, #0
    mov r1, r8
    ldr r2, .L08000CDC @ =0x000002B2
    movs r3, #0x80
    lsls r3, r3, #1
    bl func_0805E568
    str r6, [r4, #0x18]
    str r6, [r4, #0x1c]
    ldr r1, .L08000CE0 @ =0x00006B20
    adds r4, r5, r1
    adds r0, r4, #0
    mov r1, r8
    ldr r2, .L08000CE4 @ =0x00000924
    movs r3, #0x80
    lsls r3, r3, #1
    bl func_0805E568
    str r6, [r4, #0x18]
    str r6, [r4, #0x1c]
    ldr r0, .L08000CE8 @ =0x00006B40
    adds r4, r5, r0
    adds r0, r4, #0
    mov r1, r8
    movs r2, #0xe6
    lsls r2, r2, #3
    movs r3, #0x80
    lsls r3, r3, #1
    bl func_0805E568
    str r6, [r4, #0x18]
    str r6, [r4, #0x1c]
    ldr r1, .L08000CEC @ =0x00006B60
    adds r4, r5, r1
    adds r0, r4, #0
    mov r1, r8
    movs r2, #0xe6
    lsls r2, r2, #3
    movs r3, #0x80
    lsls r3, r3, #1
    bl func_0805E568
    str r6, [r4, #0x18]
    str r6, [r4, #0x1c]
    movs r0, #0xd7
    lsls r0, r0, #7
    adds r4, r5, r0
    adds r0, r4, #0
    mov r1, r8
    ldr r2, .L08000CF0 @ =0x0000091A
    movs r3, #0x80
    lsls r3, r3, #1
    bl func_0805E568
    str r6, [r4, #0x18]
    str r6, [r4, #0x1c]
    ldr r1, .L08000CF4 @ =0x00006BA0
    adds r4, r5, r1
    adds r0, r4, #0
    mov r1, sb
    movs r2, #0
    movs r3, #0x80
    lsls r3, r3, #1
    bl func_0805E568
    str r6, [r4, #0x18]
    str r6, [r4, #0x1c]
    ldr r0, .L08000CF8 @ =0x00006BC0
    adds r4, r5, r0
    adds r0, r4, #0
    mov r1, sb
    movs r2, #1
    movs r3, #0x80
    lsls r3, r3, #1
    bl func_0805E568
    str r6, [r4, #0x18]
    str r6, [r4, #0x1c]
    ldr r1, .L08000CFC @ =0x00006BE0
    adds r4, r5, r1
    adds r0, r4, #0
    mov r1, sb
    movs r2, #2
    movs r3, #0x80
    lsls r3, r3, #1
    bl func_0805E568
    str r6, [r4, #0x18]
    str r6, [r4, #0x1c]
    movs r0, #0xd8
    lsls r0, r0, #7
    adds r4, r5, r0
    adds r0, r4, #0
    mov r1, sb
    movs r2, #5
    movs r3, #0x80
    lsls r3, r3, #1
    bl func_0805E568
    str r6, [r4, #0x18]
    str r6, [r4, #0x1c]
    ldr r1, .L08000D00 @ =0x00006C20
    adds r4, r5, r1
    adds r0, r4, #0
    mov r1, sb
    movs r2, #8
    movs r3, #0x80
    lsls r3, r3, #1
    bl func_0805E568
    str r6, [r4, #0x18]
    str r6, [r4, #0x1c]
    ldr r0, .L08000D04 @ =0x00006C40
    adds r4, r5, r0
    adds r0, r4, #0
    mov r1, sl
    movs r2, #0
    movs r3, #0x80
    lsls r3, r3, #1
    bl func_0805E568
    str r6, [r4, #0x18]
    str r6, [r4, #0x1c]
    ldr r1, .L08000D08 @ =0x00006C70
    adds r4, r5, r1
    adds r0, r4, #0
    bl func_0800787C
    adds r0, r4, #0
    movs r1, #0
    movs r2, #0xc0
    lsls r2, r2, #2
    bl func_08007A30
    ldr r0, .L08000D0C @ =0x00006C74
    adds r4, r5, r0
    adds r0, r4, #0
    bl func_08007130
    adds r0, r4, #0
    movs r1, #9
    movs r2, #7
    bl func_080071C4
    ldr r1, .L08000D10 @ =0x00006C78
    adds r4, r5, r1
    adds r0, r4, #0
    bl func_0800787C
    adds r0, r4, #0
    movs r1, #4
    bl func_08007B5C
    str r0, [r4, #4]
    movs r0, #0xd9
    lsls r0, r0, #7
    adds r4, r5, r0
    adds r0, r4, #0
    bl func_08007130
    adds r0, r4, #0
    bl func_08007374
    str r0, [r4, #4]
    ldr r1, .L08000D14 @ =0x00006C88
    adds r4, r5, r1
    adds r0, r4, #0
    bl func_0800787C
    adds r0, r4, #0
    movs r1, #4
    bl func_08007B5C
    str r0, [r4, #4]
    ldr r0, .L08000D18 @ =0x00006C90
    adds r4, r5, r0
    adds r0, r4, #0
    bl func_08007130
    adds r0, r4, #0
    bl func_08007374
    str r0, [r4, #4]
    ldr r1, .L08000D1C @ =0x00006C98
    adds r4, r5, r1
    adds r0, r4, #0
    bl func_0800787C
    adds r0, r4, #0
    movs r1, #4
    bl func_08007B5C
    str r0, [r4, #4]
    ldr r0, .L08000D20 @ =0x00006CA0
    adds r4, r5, r0
    adds r0, r4, #0
    bl func_08007130
    adds r0, r4, #0
    bl func_08007374
    str r0, [r4, #4]
    ldr r1, .L08000D24 @ =0x00006CA8
    adds r4, r5, r1
    adds r0, r4, #0
    bl func_0800787C
    adds r0, r4, #0
    movs r1, #4
    bl func_08007B5C
    str r0, [r4, #4]
    ldr r0, .L08000D28 @ =0x00006CB0
    adds r4, r5, r0
    adds r0, r4, #0
    bl func_0800787C
    adds r0, r4, #0
    movs r1, #2
    bl func_08007B5C
    str r0, [r4, #4]
    ldr r1, .L08000D2C @ =0x00006CB8
    adds r4, r5, r1
    adds r0, r4, #0
    bl func_08007130
    adds r0, r4, #0
    bl func_08007374
    str r0, [r4, #4]
    ldr r0, .L08000D30 @ =0x00006CC0
    adds r4, r5, r0
    adds r0, r4, #0
    bl func_0800787C
    adds r0, r4, #0
    movs r1, #2
    bl func_08007B5C
    str r0, [r4, #4]
    ldr r1, .L08000D34 @ =0x00006CC8
    adds r4, r5, r1
    adds r0, r4, #0
    bl func_08007130
    adds r0, r4, #0
    bl func_08007374
    str r0, [r4, #4]
    ldr r0, .L08000D38 @ =0x00006CD0
    adds r4, r5, r0
    adds r0, r4, #0
    bl func_0800787C
    adds r0, r4, #0
    movs r1, #1
    bl func_08007B5C
    str r0, [r4, #4]
    ldr r1, .L08000D3C @ =0x00006CD8
    adds r4, r5, r1
    adds r0, r4, #0
    bl func_0800787C
    adds r0, r4, #0
    movs r1, #1
    bl func_08007B5C
    str r0, [r4, #4]
    ldr r0, .L08000D40 @ =0x00006CE0
    adds r4, r5, r0
    adds r0, r4, #0
    bl func_0800787C
    adds r0, r4, #0
    movs r1, #3
    bl func_08007B5C
    str r0, [r4, #4]
    ldr r1, .L08000D44 @ =0x00006CE8
    adds r4, r5, r1
    adds r0, r4, #0
    bl func_08007130
    adds r0, r4, #0
    bl func_08007374
    str r0, [r4, #4]
    ldr r0, .L08000D48 @ =0x00006CF0
    adds r4, r5, r0
    adds r0, r4, #0
    bl func_0800787C
    adds r0, r4, #0
    movs r1, #5
    bl func_08007B5C
    str r0, [r4, #4]
    ldr r1, .L08000D4C @ =0x00006CF8
    adds r4, r5, r1
    adds r0, r4, #0
    bl func_0800787C
    adds r0, r4, #0
    movs r1, #5
    bl func_08007B5C
    str r0, [r4, #4]
    movs r0, #0xda
    lsls r0, r0, #7
    adds r4, r5, r0
    adds r0, r4, #0
    bl func_08007130
    adds r0, r4, #0
    bl func_08007374
    str r0, [r4, #4]
    ldr r1, .L08000D50 @ =0x00006D08
    adds r4, r5, r1
    adds r0, r4, #0
    bl func_0800787C
    adds r0, r4, #0
    movs r1, #6
    bl func_08007B5C
    str r0, [r4, #4]
    ldr r0, .L08000D54 @ =0x00006D10
    adds r4, r5, r0
    adds r0, r4, #0
    bl func_08007130
    adds r0, r4, #0
    bl func_08007374
    str r0, [r4, #4]
    ldr r1, .L08000D58 @ =0x00006D18
    adds r4, r5, r1
    adds r0, r4, #0
    bl func_0800787C
    adds r0, r4, #0
    movs r1, #2
    bl func_08007B5C
    str r0, [r4, #4]
    ldr r0, .L08000D5C @ =0x00006D20
    adds r4, r5, r0
    adds r0, r4, #0
    bl func_08007130
    adds r0, r4, #0
    bl func_08007374
    str r0, [r4, #4]
    ldr r1, .L08000D60 @ =0x00006D28
    adds r0, r5, r1
    str r6, [r0]
    adds r1, #4
    adds r0, r5, r1
    str r6, [r0]
    subs r1, #0xbf
    adds r0, r5, r1
    strb r6, [r0]
    adds r1, #1
    adds r0, r5, r1
    strb r6, [r0]
    adds r0, r5, #0
    pop {r3, r4, r5}
    mov r8, r3
    mov sb, r4
    mov sl, r5
    pop {r4, r5, r6}
    pop {r1}
    bx r1
    .align 2, 0
.L08000CB0: .4byte 0x080E4E4C
.L08000CB4: .4byte 0x084CDBDC
.L08000CB8: .4byte 0x00006A10
.L08000CBC: .4byte 0x00006A40
.L08000CC0: .4byte 0x084D4CC4
.L08000CC4: .4byte 0x00006A70
.L08000CC8: .4byte 0x08311B84
.L08000CCC: .4byte 0x00006AA0
.L08000CD0: .4byte 0x00006AC0
.L08000CD4: .4byte 0x00000342
.L08000CD8: .4byte 0x00006AE0
.L08000CDC: .4byte 0x000002B2
.L08000CE0: .4byte 0x00006B20
.L08000CE4: .4byte 0x00000924
.L08000CE8: .4byte 0x00006B40
.L08000CEC: .4byte 0x00006B60
.L08000CF0: .4byte 0x0000091A
.L08000CF4: .4byte 0x00006BA0
.L08000CF8: .4byte 0x00006BC0
.L08000CFC: .4byte 0x00006BE0
.L08000D00: .4byte 0x00006C20
.L08000D04: .4byte 0x00006C40
.L08000D08: .4byte 0x00006C70
.L08000D0C: .4byte 0x00006C74
.L08000D10: .4byte 0x00006C78
.L08000D14: .4byte 0x00006C88
.L08000D18: .4byte 0x00006C90
.L08000D1C: .4byte 0x00006C98
.L08000D20: .4byte 0x00006CA0
.L08000D24: .4byte 0x00006CA8
.L08000D28: .4byte 0x00006CB0
.L08000D2C: .4byte 0x00006CB8
.L08000D30: .4byte 0x00006CC0
.L08000D34: .4byte 0x00006CC8
.L08000D38: .4byte 0x00006CD0
.L08000D3C: .4byte 0x00006CD8
.L08000D40: .4byte 0x00006CE0
.L08000D44: .4byte 0x00006CE8
.L08000D48: .4byte 0x00006CF0
.L08000D4C: .4byte 0x00006CF8
.L08000D50: .4byte 0x00006D08
.L08000D54: .4byte 0x00006D10
.L08000D58: .4byte 0x00006D18
.L08000D5C: .4byte 0x00006D20
.L08000D60: .4byte 0x00006D28

@ ==========================================================================
@ 反编译草稿 —— func_08000914 —— IntroScene 构造函数
@ 地址 0x08000914 / 1104 字节
@ 状态：未匹配（卡在 agbcc 常量代价 CONST_COSTS，需改编译器）
@ 评分：无（结构已还原，字面池 45 个字与 ROM 同序）
@ 上下文：工厂 func_08003718 调用 mem->ctx = func_08000914(malloc(0x6D34))
@ 字段表 / 对象布局 / 与 ROM 的差异见 analysis/decSkill.md §8.2
@
@ 下面是当前最好的 C++ 候选（未匹配），编译用：
@   cpp -I vendor/agbcc/include ... | agbcp -O2 -fhex-asm | arm-none-eabi-as
@ ==========================================================================
@ // ===========================================================================
@ // func_08000914 @ 0x08000914 -- 1104 bytes (real body 1088), 483 instructions
@ //
@ // 干净版：无 .org 钉桩、无 .set、无 register 钉桩，可单独编译（cpp + agbcp）。
@ // 字段表 / 对象布局 / 与 ROM 的差异分析见 ../NOTES.md。
@ //
@ // 这是「过场动画场景」的上下文 ctx 构造函数：
@ //   工厂 func_08003718: mem->ctx = func_08000914(malloc(0x6D34))
@ // 返回 ctx 本身。
@ //
@ // ⚠ 接线注意：字面池里的数据符号地址取的是 ROM 真值，与当前 hmcn.elf 的值不同
@ //   （vtable_unk_080E5A0C: ROM 0x080E4E4C / ELF 0x080E4EAC；三个 gUnk_* 差得更远）。
@ //   见 NOTES.md §5。
@ // ===========================================================================
@ #include "prelude.h"
@
@ // --- 被调函数（原型按调用点反推；本项目里都还没有声明）--------------------
@ EC void * func_0800844C(void * self);                                  // 基类构造，写 self->[4] = vtable
@ EC u32 func_08008B5C(void * self, u32 index);                          // self->[0] = func_08008B2C(index)
@ EC void Unpack(void * src, void * dst);                                // 解包
@ EC u32 func_0805E410(void * self, void * src);                          // SprRes 构造
@ EC u32 func_0805E568(void * self, void * res, u32 w, u32 h);            // Anim 初始化
@ EC void func_0800787C(void * self);                                     // 槽初始化 A（配 func_08007B5C）
@ EC void func_08007A30(void * self, u32 a, u32 b);
@ EC u32 func_08007B5C(void * self, u32 n);
@ EC void func_08007130(void * self);                                     // 槽初始化 B（配 func_08007374）
@ EC void func_080071C4(void * self, u32 a, u32 b);
@ EC u32 func_08007374(void * self);
@
@ extern u32 vtable_unk_080E5A0C[];
@ extern u8 gUnk_08747A74[];
@ extern u8 gUnk_0874E530[];
@ extern u8 gUnk_0858BA28[];
@
@ // --- 子对象 ---------------------------------------------------------------
@ // SprRes：0x30 字节。func_0805E410 写 [0]=vtable、[4..0x1C]=7 个指针、[0x20..0x2C]=7 个 u16。
@ struct SprRes
@ {
@     /*0x00*/ void * vtable;
@     /*0x04*/ u8 * unk_04;
@     /*0x08*/ u8 * unk_08;
@     /*0x0C*/ u8 * unk_0C;
@     /*0x10*/ u8 * unk_10;
@     /*0x14*/ u8 * unk_14;
@     /*0x18*/ u8 * unk_18;
@     /*0x1C*/ u8 * unk_1C;
@     /*0x20*/ u16 unk_20;
@     /*0x22*/ u16 unk_22;
@     /*0x24*/ u16 unk_24;
@     /*0x26*/ u16 unk_26;
@     /*0x28*/ u16 unk_28;
@     /*0x2A*/ u16 unk_2A;
@     /*0x2C*/ u16 unk_2C;
@     /*0x2E*/ u16 unk_2E;
@ };
@
@ // Anim：0x20 字节。func_0805E568 写 [0]=res、[0xC]=0、[0xE]=res[2]<<8、[0x10]=h、[0x12]=1。
@ struct Anim
@ {
@     /*0x00*/ void * res;
@     /*0x04*/ u8 * unk_04;
@     /*0x08*/ u8 * unk_08;
@     /*0x0C*/ u16 unk_0C;
@     /*0x0E*/ u16 unk_0E;
@     /*0x10*/ u16 unk_10;
@     /*0x12*/ u8 unk_12;
@     /*0x13*/ u8 pad_13[5];
@     /*0x18*/ u32 unk_18;
@     /*0x1C*/ u32 unk_1C;
@ };
@
@ // 0x6C78 起 22 个 8 字节槽：func_0800787C/func_08007130 初始化 [0]，
@ // 再把 func_08007B5C/func_08007374 的返回值存到 [4]。
@ struct SpriteSlot
@ {
@     /*0x00*/ u32 unk_0;
@     /*0x04*/ u32 unk_4;
@ };
@
@ // --- ctx（malloc(0x6D34)，尾部 0x6D30 本函数不碰）--------------------------
@ struct IntroCtx
@ {
@     /*0x0000*/ u32 unk_0000;
@     /*0x0004*/ void * vtable;
@     /*0x0008*/ u32 songA;
@     /*0x000C*/ u32 songB;
@     /*0x0010*/ u8 res[0x6A00];
@     /*0x6A10*/ SprRes sprA;
@     /*0x6A40*/ SprRes sprB;
@     /*0x6A70*/ SprRes sprC;
@     /*0x6AA0*/ Anim anims[14];
@     /*0x6C60*/ u8 unk_6C60[0x0D];
@     /*0x6C6D*/ u8 unk_6C6D;
@     /*0x6C6E*/ u8 unk_6C6E;
@     /*0x6C6F*/ u8 unk_6C6F;
@     /*0x6C70*/ u32 gfxCtxA;
@     /*0x6C74*/ u32 gfxCtxB;
@     /*0x6C78*/ SpriteSlot slots[22];
@     /*0x6D28*/ u32 unk_6D28;
@     /*0x6D2C*/ u32 unk_6D2C;
@     /*0x6D30*/ u32 unk_6D30;
@ };
@
@ EC void * func_08000914(void * mem)
@ {
@     IntroCtx * self = (IntroCtx *)mem;
@     Anim * an;
@     SpriteSlot * slot;
@
@     func_0800844C(self);
@     self->vtable = (void *)vtable_unk_080E5A0C;
@
@     func_08008B5C(&self->songA, 0);
@     func_08008B5C(&self->songB, 1);
@
@     Unpack(gUnk_08747A74, self->res);
@     func_0805E410(&self->sprA, self->res);         // A 用刚解包出来的缓冲
@     func_0805E410(&self->sprB, gUnk_0874E530);
@     func_0805E410(&self->sprC, gUnk_0858BA28);
@
@     // 14 个动画实例：anims[0..7] 用 sprC，anims[8..12] 用 sprA，anims[13] 用 sprB
@     an = &self->anims[0];
@     func_0805E568(an, &self->sprC, 0x160, 0x100);
@     an->unk_18 = 0;
@     an->unk_1C = 0;
@
@     an = &self->anims[1];
@     func_0805E568(an, &self->sprC, 0x342, 0x100);
@     an->unk_18 = 0;
@     an->unk_1C = 0;
@
@     an = &self->anims[2];
@     func_0805E568(an, &self->sprC, 0x788, 0x100);
@     an->unk_18 = 0;
@     an->unk_1C = 0;
@
@     an = &self->anims[3];
@     func_0805E568(an, &self->sprC, 0x2B2, 0x100);
@     an->unk_18 = 0;
@     an->unk_1C = 0;
@
@     an = &self->anims[4];
@     func_0805E568(an, &self->sprC, 0x924, 0x100);
@     an->unk_18 = 0;
@     an->unk_1C = 0;
@
@     an = &self->anims[5];
@     func_0805E568(an, &self->sprC, 0x730, 0x100);
@     an->unk_18 = 0;
@     an->unk_1C = 0;
@
@     an = &self->anims[6];
@     func_0805E568(an, &self->sprC, 0x730, 0x100);
@     an->unk_18 = 0;
@     an->unk_1C = 0;
@
@     an = &self->anims[7];
@     func_0805E568(an, &self->sprC, 0x91A, 0x100);
@     an->unk_18 = 0;
@     an->unk_1C = 0;
@
@     an = &self->anims[8];
@     func_0805E568(an, &self->sprA, 0, 0x100);
@     an->unk_18 = 0;
@     an->unk_1C = 0;
@
@     an = &self->anims[9];
@     func_0805E568(an, &self->sprA, 0, 0x100);
@     an->unk_18 = 0;
@     an->unk_1C = 0;
@
@     an = &self->anims[10];
@     func_0805E568(an, &self->sprA, 1, 0x100);
@     an->unk_18 = 0;
@     an->unk_1C = 0;
@
@     an = &self->anims[11];
@     func_0805E568(an, &self->sprA, 4, 0x100);
@     an->unk_18 = 0;
@     an->unk_1C = 0;
@
@     an = &self->anims[12];
@     func_0805E568(an, &self->sprA, 7, 0x100);
@     an->unk_18 = 0;
@     an->unk_1C = 0;
@
@     an = &self->anims[13];
@     func_0805E568(an, &self->sprB, 0, 0x100);
@     an->unk_18 = 0;
@     an->unk_1C = 0;
@
@     // 两块图形上下文
@     func_0800787C(&self->gfxCtxA);
@     func_08007A30(&self->gfxCtxA, 0, 0x300);
@
@     func_08007130(&self->gfxCtxB);
@     func_080071C4(&self->gfxCtxB, 9, 7);
@
@     // 22 个精灵槽：两种站点（A: 0800787C+08007B5C / B: 08007130+08007374）
@     slot = &self->slots[0];
@     func_0800787C(slot);
@     slot->unk_4 = func_08007B5C(slot, 4);
@
@     slot = &self->slots[1];
@     func_08007130(slot);
@     slot->unk_4 = func_08007374(slot);
@
@     slot = &self->slots[2];
@     func_0800787C(slot);
@     slot->unk_4 = func_08007B5C(slot, 4);
@
@     slot = &self->slots[3];
@     func_08007130(slot);
@     slot->unk_4 = func_08007374(slot);
@
@     slot = &self->slots[4];
@     func_0800787C(slot);
@     slot->unk_4 = func_08007B5C(slot, 4);
@
@     slot = &self->slots[5];
@     func_08007130(slot);
@     slot->unk_4 = func_08007374(slot);
@
@     slot = &self->slots[6];
@     func_0800787C(slot);
@     slot->unk_4 = func_08007B5C(slot, 4);
@
@     slot = &self->slots[7];
@     func_0800787C(slot);
@     slot->unk_4 = func_08007B5C(slot, 2);
@
@     slot = &self->slots[8];
@     func_08007130(slot);
@     slot->unk_4 = func_08007374(slot);
@
@     slot = &self->slots[9];
@     func_0800787C(slot);
@     slot->unk_4 = func_08007B5C(slot, 2);
@
@     slot = &self->slots[10];
@     func_08007130(slot);
@     slot->unk_4 = func_08007374(slot);
@
@     slot = &self->slots[11];
@     func_0800787C(slot);
@     slot->unk_4 = func_08007B5C(slot, 1);
@
@     slot = &self->slots[12];
@     func_0800787C(slot);
@     slot->unk_4 = func_08007B5C(slot, 1);
@
@     slot = &self->slots[13];
@     func_0800787C(slot);
@     slot->unk_4 = func_08007B5C(slot, 3);
@
@     slot = &self->slots[14];
@     func_08007130(slot);
@     slot->unk_4 = func_08007374(slot);
@
@     slot = &self->slots[15];
@     func_0800787C(slot);
@     slot->unk_4 = func_08007B5C(slot, 5);
@
@     slot = &self->slots[16];
@     func_0800787C(slot);
@     slot->unk_4 = func_08007B5C(slot, 5);
@
@     slot = &self->slots[17];
@     func_08007130(slot);
@     slot->unk_4 = func_08007374(slot);
@
@     slot = &self->slots[18];
@     func_0800787C(slot);
@     slot->unk_4 = func_08007B5C(slot, 6);
@
@     slot = &self->slots[19];
@     func_08007130(slot);
@     slot->unk_4 = func_08007374(slot);
@
@     slot = &self->slots[20];
@     func_0800787C(slot);
@     slot->unk_4 = func_08007B5C(slot, 2);
@
@     slot = &self->slots[21];
@     func_08007130(slot);
@     slot->unk_4 = func_08007374(slot);
@
@     self->unk_6D28 = 0;
@     self->unk_6D2C = 0;
@     self->unk_6C6D = 0;
@     self->unk_6C6E = 0;
@
@     return self;
@ }
