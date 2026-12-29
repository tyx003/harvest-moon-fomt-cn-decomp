.syntax unified
.cpu arm7tdmi
.thumb
.text
.balign 4

@ Store the three register arguments through r3.
.global func_080D0674
.thumb_func
func_080D0674:
    stmia  r3!, {r0, r1, r2}
    bx     lr

.LzeroDivisor:
    push   {lr}
    movs   r0, #0
    pop    {r1}
    bx     r1

@ BIOS Div returns quotient in r0 and remainder in r1.
.global __divsi3
.thumb_func
__divsi3:
    cmp    r1, #0
    beq    .LzeroDivisor
    svc    6
    bx     lr

.global __modsi3
.thumb_func
__modsi3:
    cmp    r1, #0
    beq    .LzeroDivisor
    svc    6
    adds   r0, r1, #0
    bx     lr

@ Use BIOS Div for nonnegative signed operands; otherwise scale and subtract.
.global __udivsi3
.thumb_func
__udivsi3:
    adds   r3, r0, #0
    orrs   r3, r1
    bpl    __divsi3
    cmp    r1, #0
    beq    .LzeroDivisor
    movs   r3, #1
    movs   r2, #0
    push   {r4}
    cmp    r0, r1
    bcc    .LquotientDone
    movs   r4, #1
    lsls   r4, r4, #28

.LscaleQuotient4:
    cmp    r1, r4
    bcs    .L6B8
    cmp    r1, r0
    bcs    .L6B8
    lsls   r1, r1, #4
    lsls   r3, r3, #4
    b      .LscaleQuotient4
.L6B8:
    lsls   r4, r4, #3

.LscaleQuotient1:
    cmp    r1, r4
    bcs    .LquotientLoop
    cmp    r1, r0
    bcs    .LquotientLoop
    lsls   r1, r1, #1
    lsls   r3, r3, #1
    b      .LscaleQuotient1

.LquotientLoop:
    cmp    r0, r1
    bcc    .L6D0
    subs   r0, r0, r1
    orrs   r2, r3
.L6D0:
    lsrs   r4, r1, #1
    cmp    r0, r4
    bcc    .L6DC
    subs   r0, r0, r4
    lsrs   r4, r3, #1
    orrs   r2, r4
.L6DC:
    lsrs   r4, r1, #2
    cmp    r0, r4
    bcc    .L6E8
    subs   r0, r0, r4
    lsrs   r4, r3, #2
    orrs   r2, r4
.L6E8:
    lsrs   r4, r1, #3
    cmp    r0, r4
    bcc    .L6F4
    subs   r0, r0, r4
    lsrs   r4, r3, #3
    orrs   r2, r4
.L6F4:
    cmp    r0, #0
    beq    .LquotientDone
    lsrs   r3, r3, #4
    beq    .LquotientDone
    lsrs   r1, r1, #4
    b      .LquotientLoop

.LquotientDone:
    adds   r0, r2, #0
    pop    {r4}
    bx     lr

@ Unsigned remainder. The slow path restores any overshoot in the last group.
.global __umodsi3
.thumb_func
__umodsi3:
    adds   r3, r0, #0
    orrs   r3, r1
    bpl    __modsi3
    cmp    r1, #0
    beq    .LzeroDivisor
    movs   r3, #1
    cmp    r0, r1
    bcs    .L718
    bx     lr
.L718:
    push   {r4}
    movs   r4, #1
    lsls   r4, r4, #28
.L71E:
    cmp    r1, r4
    bcs    .L72C
    cmp    r1, r0
    bcs    .L72C
    lsls   r1, r1, #4
    lsls   r3, r3, #4
    b      .L71E
.L72C:
    lsls   r4, r4, #3
.L72E:
    cmp    r1, r4
    bcs    .L73C
    cmp    r1, r0
    bcs    .L73C
    lsls   r1, r1, #1
    lsls   r3, r3, #1
    b      .L72E
.L73C:
    movs   r2, #0
    cmp    r0, r1
    bcc    .L744
    subs   r0, r0, r1
.L744:
    lsrs   r4, r1, #1
    cmp    r0, r4
    bcc    .L756
    subs   r0, r0, r4
    mov    ip, r3
    movs   r4, #1
    rors   r3, r4
    orrs   r2, r3
    mov    r3, ip
.L756:
    lsrs   r4, r1, #2
    cmp    r0, r4
    bcc    .L768
    subs   r0, r0, r4
    mov    ip, r3
    movs   r4, #2
    rors   r3, r4
    orrs   r2, r3
    mov    r3, ip
.L768:
    lsrs   r4, r1, #3
    cmp    r0, r4
    bcc    .L77A
    subs   r0, r0, r4
    mov    ip, r3
    movs   r4, #3
    rors   r3, r4
    orrs   r2, r3
    mov    r3, ip
.L77A:
    mov    ip, r3
    cmp    r0, #0
    beq    .L788
    lsrs   r3, r3, #4
    beq    .L788
    lsrs   r1, r1, #4
    b      .L73C
.L788:
    movs   r4, #14
    lsls   r4, r4, #28
    ands   r2, r4
    bne    .L794
    pop    {r4}
    bx     lr
.L794:
    mov    r3, ip
    movs   r4, #3
    rors   r3, r4
    tst    r2, r3
    beq    .L7A2
    lsrs   r4, r1, #3
    adds   r0, r0, r4
.L7A2:
    mov    r3, ip
    movs   r4, #2
    rors   r3, r4
    tst    r2, r3
    beq    .L7B0
    lsrs   r4, r1, #2
    adds   r0, r0, r4
.L7B0:
    mov    r3, ip
    movs   r4, #1
    rors   r3, r4
    tst    r2, r3
    beq    .LremainderDone
    lsrs   r4, r1, #1
    adds   r0, r0, r4

.LremainderDone:
    pop    {r4}
    bx     lr
    .balign 4, 0
