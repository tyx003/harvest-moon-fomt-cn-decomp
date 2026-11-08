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

