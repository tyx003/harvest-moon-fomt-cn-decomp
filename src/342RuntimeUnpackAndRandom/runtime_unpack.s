.syntax unified
.cpu arm7tdmi
.thumb
.text
.balign 4

@ r0 = packed stream, r1 = destination. r7 points to 0x420 bytes of scratch.
@ r8 = output limit, r9 = symbol reader, r10 = pending byte.
.global Unpack
.thumb_func
Unpack:
    push   {r4, r5, r6, r7, lr}
    mov    r4, r8
    mov    r5, r9
    mov    r6, sl
    mov    r7, fp
    push   {r4, r5, r6, r7}
    ldr    r2, .Lreserve
    add    sp, r2
    mov    r7, sp
    ldmia  r0!, {r4}
    lsrs   r4, r4, #8
    push   {r4}
    mov    r8, r4
    subs   r1, #2
    add    r8, r1
    movs   r2, #0
    adds   r3, r2, #0
    movs   r4, #8
    bl     .LreadBits
    str    r4, [r7, #0]
    adds   r6, r4, #0
    lsls   r4, r4, #27
    lsrs   r4, r4, #30
    subs   r4, #1
    beq    .L820
    subs   r4, #1
    beq    .L826
    ldr    r5, .LrawReader
    b      .L82E
.L820:
    movs   r4, #4
    ldr    r5, .LnibbleReader
    b      .L82A
.L826:
    movs   r4, #8
    ldr    r5, .LsymbolReader
.L82A:
    bl     .LbuildTree

@ The low three bits of the header select the decoder.
.L82E:
    mov    r9, r5
    push   {r1}
    lsls   r6, r6, #29
    lsrs   r6, r6, #29
    subs   r6, #1
    beq    .L84C
    subs   r6, #1
    beq    .L852
    subs   r6, #1
    beq    .L858
    subs   r6, #1
    beq    .L85E
    bl     .Ldecode0
    b      .L862
.L84C:
    bl     .Ldecode1
    b      .L862
.L852:
    bl     .Ldecode2
    b      .L862
.L858:
    bl     .Ldecode3
    b      .L862
.L85E:
    bl     .LcopySymbols

@ Apply an optional delta filter in place.
.L862:
    pop    {r0}
    ldr    r4, [r7, #0]
    lsls   r4, r4, #24
    lsrs   r4, r4, #29
    subs   r4, #1
    beq    .L87C
    subs   r4, #1
    beq    .L882
    subs   r4, #1
    beq    .L888
    subs   r4, #1
    beq    .L88E
    b      .L892
.L87C:
    bl     .Ldelta4
    b      .L892
.L882:
    bl     .Ldelta8
    b      .L892
.L888:
    bl     .Ldelta16
    b      .L892
.L88E:
    bl     .LdeltaPlanes
.L892:
    pop    {r0}
    ldr    r2, .Lrelease
    add    sp, r2
    pop    {r4, r5, r6, r7}
    mov    r8, r4
    mov    r9, r5
    mov    sl, r6
    mov    fp, r7
    pop    {r4, r5, r6, r7}
    pop    {r1}
    bx     r1

.LbuildTree:
    push   {r1, r5, r6, lr}
    mov    sl, r4
    movs   r6, #1
    subs   r5, r6, #2
    lsls   r6, r4
    adds   r4, r5, #0
    adds   r1, r7, #0
    adds   r1, #32
.L8B8:
    stmia  r1!, {r4, r5}
    subs   r6, #2
    bgt    .L8B8
    movs   r4, #32
    mov    fp, r4
    movs   r5, #0
    mov    ip, r5
    mov    r6, sl
    lsls   r6, r6, #1
.L8CA:
    lsls   r5, r5, #1
    mov    r4, sl
    bl     .LreadBits
    tst    r4, r4
    beq    .L918
    push   {r6}
.L8D8:
    mov    r9, r4
    movs   r1, #32
    mov    r6, ip
    tst    r6, r6
    beq    .L8FE
.L8E2:
    adds   r4, r5, #0
    lsrs   r4, r6
    lsls   r4, r4, #31
    lsrs   r4, r4, #30
    adds   r4, r4, r1
    ldrsh  r1, [r7, r4]
    tst    r1, r1
    bpl    .L8FA
    mov    r1, fp
    adds   r1, #4
    mov    fp, r1
    strh   r1, [r7, r4]
.L8FA:
    subs   r6, #1
    bne    .L8E2
.L8FE:
    lsls   r6, r5, #31
    lsrs   r6, r6, #30
    adds   r6, r6, r1
    mov    r4, sl
    bl     .LreadBits
    mvns   r4, r4
    strh   r4, [r7, r6]
    adds   r5, #1
    mov    r4, r9
    subs   r4, #1
    bne    .L8D8
    pop    {r6}
.L918:
    movs   r1, #1
    add    ip, r1
    subs   r6, #1
    bne    .L8CA
    pop    {r1, r5, r6, pc}

.LreadRawByte:
    movs   r4, #8
    b      .LreadBits

.LreadTwoNibbles:
    push   {r5, r6, lr}
    bl     .LwalkTree
    lsls   r6, r4, #4
    bl     .LwalkTree
    orrs   r4, r6
    pop    {r5, r6, pc}

.LreadSymbol:
    push   {r5, lr}
    bl     .LwalkTree
    pop    {r5, pc}

.LwalkTree:
    movs   r4, #32
.L940:
    subs   r3, #1
    bmi    .L956
.L944:
    lsrs   r5, r2, #31
    lsls   r2, r2, #1
    lsls   r5, r5, #1
    adds   r5, r5, r4
    ldrsh  r4, [r7, r5]
    tst    r4, r4
    bpl    .L940
    mvns   r4, r4
    bx     lr
.L956:
    ldmia  r0!, {r2}
    adds   r3, #32
    b      .L944

@ Read r4 bits from the stream buffered in r2/r3, returning the value in r4.
.LreadBits:
    push   {r5, r6, lr}
    movs   r5, #32
    subs   r5, r5, r4
    adds   r6, r2, #0
    lsrs   r6, r5
    subs   r3, r3, r4
    bmi    .L970
    lsls   r2, r4
    adds   r4, r6, #0
    pop    {r5, r6, pc}
.L970:
    ldmia  r0!, {r2}
    negs   r5, r3
    adds   r4, r2, #0
    lsls   r2, r5
    adds   r3, #32
    lsrs   r4, r3
    orrs   r4, r6
    pop    {r5, r6, pc}
.Lreserve:
    .word -0x420
.LrawReader:
    .word .LreadRawByte + 1
.LnibbleReader:
    .word .LreadTwoNibbles + 1
.LsymbolReader:
    .word .LreadSymbol + 1
.Lrelease:
    .word 0x420

@ The seed setter and the linear congruential generator share one literal pool.
.global srand
.thumb_func
srand:
    ldr    r1, .LrandomParams
    str    r0, [r1, #0]
    bx     lr
    .balign 4, 0

.global rand
.thumb_func
rand:
    adr    r0, .LrandomParams
    ldmia  r0!, {r1, r2, r3}
    ldr    r0, [r1, #0]
    muls   r0, r2
    adds   r0, r0, r3
    str    r0, [r1, #0]
    lsls   r0, r0, #1
    lsrs   r0, r0, #1
    bx     lr
    .balign 4, 0
.LrandomParams:
    .word 0x03000A50
    .word 0x41C64E6D
    .word 12345

.LcopySymbols:
    push   {lr}
    mov    r6, r8
    subs   r6, r6, r1
.L9C2:
    mov    lr, pc
    bx     r9
    adds   r1, #1
    lsls   r5, r1, #31
    bmi    .L9D2
    lsls   r4, r4, #8
    add    r4, sl
    strh   r4, [r1, #0]
.L9D2:
    mov    sl, r4
    subs   r6, #1
    bne    .L9C2
    pop    {r4}
    bx     r4

.Ldecode0:
    push   {lr}
    movs   r5, #2
    bl     .LreadLengths
    ldr    r4, .Lresume0
    mov    ip, r4
.L9E8:
    movs   r4, #2
    bl     .LreadBits
    cmp    r4, #2
    bcc    .LA14
    beq    .LA2C
    movs   r4, #6
    bl     .LreadBits
    adds   r6, r4, #1
    movs   r4, #8
    bl     .LreadBits
    adds   r1, #1
    lsls   r5, r1, #31
    bmi    .LA0E
    lsls   r4, r4, #8
    add    r4, sl
    strh   r4, [r1, #0]
.LA0E:
    mov    sl, r4
    movs   r5, #1
    b      .LcopyRun
.LA14:
    lsls   r5, r4, #2
    adds   r5, r5, r7
    ldrb   r4, [r5, #6]
    bl     .LreadBits
    ldrh   r5, [r5, #4]
    adds   r5, r5, r4
    movs   r4, #6
    bl     .LreadBits
    adds   r6, r4, #3
    b      .LcopyRun
.LA2C:
    movs   r4, #6
    bl     .LreadBits
    adds   r6, r4, #1
.LA34:
    mov    lr, pc
    bx     r9
    adds   r1, #1
    lsls   r5, r1, #31
    bmi    .LA44
    lsls   r4, r4, #8
    add    r4, sl
    strh   r4, [r1, #0]
.LA44:
    mov    sl, r4
    subs   r6, #1
    bne    .LA34

.Lcheck0:
    cmp    r1, r8
    bcc    .L9E8
    pop    {r4}
    bx     r4

.Ldecode1:
    push   {lr}
    movs   r5, #4
    bl     .LreadLengths
    ldr    r4, .Lresume1
    mov    ip, r4
.LA5E:
    subs   r3, #1
    bmi    .LA9E
.LA62:
    lsls   r2, r2, #1
    bcc    .LA84
    movs   r4, #2
    bl     .LreadBits
    lsls   r5, r4, #2
    adds   r5, r5, r7
    ldrb   r4, [r5, #6]
    bl     .LreadBits
    ldrh   r5, [r5, #4]
    adds   r5, r5, r4
    movs   r4, #4
    bl     .LreadBits
    adds   r6, r4, #3
    b      .LcopyRun
.LA84:
    mov    lr, pc
    bx     r9
    adds   r1, #1
    lsls   r6, r1, #31
    bmi    .LA94
    lsls   r4, r4, #8
    add    r4, sl
    strh   r4, [r1, #0]
.LA94:
    mov    sl, r4

.Lcheck1:
    cmp    r1, r8
    bcc    .LA5E
    pop    {r4}
    bx     r4
.LA9E:
    ldmia  r0!, {r2}
    adds   r3, #32
    b      .LA62

.Ldecode2:
    push   {lr}
    movs   r5, #7
    bl     .LreadLengths
    ldr    r4, .Lresume2
    mov    ip, r4
.LAB0:
    subs   r3, #1
    bmi    .LB48
.LAB4:
    lsls   r2, r2, #1
    bcc    .LB2E
    movs   r4, #3
    bl     .LreadBits
    cmp    r4, #7
    beq    .LADA
    lsls   r5, r4, #2
    adds   r5, r5, r7
    ldrb   r4, [r5, #6]
    bl     .LreadBits
    ldrh   r5, [r5, #4]
    adds   r5, r5, r4
    movs   r4, #4
    bl     .LreadBits
    adds   r6, r4, #3
    b      .LcopyRun
.LADA:
    movs   r6, #0
.LADC:
    movs   r4, #4
    bl     .LreadBits
    lsls   r6, r6, #4
    adds   r6, r6, r4
    lsrs   r6, r6, #1
    bcs    .LADC
    subs   r3, #1
    bmi    .LB4E
.LAEE:
    lsls   r2, r2, #1
    bcc    .LB14
    movs   r4, #3
    bl     .LreadBits
    lsls   r5, r4, #2
    adds   r5, r5, r7
    ldrb   r4, [r5, #6]
    bl     .LreadBits
    ldrh   r5, [r5, #4]
    adds   r5, r5, r4
    movs   r4, #4
    bl     .LreadBits
    lsls   r6, r6, #4
    adds   r6, r6, r4
    adds   r6, #3
    b      .LcopyRun
.LB14:
    adds   r6, #1
.LB16:
    mov    lr, pc
    bx     r9
    adds   r1, #1
    lsls   r5, r1, #31
    bmi    .LB26
    lsls   r4, r4, #8
    add    r4, sl
    strh   r4, [r1, #0]
.LB26:
    mov    sl, r4
    subs   r6, #1
    bne    .LB16
    b      .Lcheck2
.LB2E:
    mov    lr, pc
    bx     r9
    adds   r1, #1
    lsls   r5, r1, #31
    bmi    .LB3E
    lsls   r4, r4, #8
    add    r4, sl
    strh   r4, [r1, #0]
.LB3E:
    mov    sl, r4

.Lcheck2:
    cmp    r1, r8
    bcc    .LAB0

@ The Chinese release branches to a translation-specific routine in the data region.
    bl     CnUnpackHook
.LB48:
    ldmia  r0!, {r2}
    adds   r3, #32
    b      .LAB4
.LB4E:
    ldmia  r0!, {r2}
    adds   r3, #32
    b      .LAEE

.Ldecode3:
    push   {lr}
    movs   r5, #3
    bl     .LreadLengths
.LB5C:
    subs   r3, #1
    bmi    .LC08
.LB60:
    lsls   r2, r2, #1
    bcs    .LB78
    mov    lr, pc
    bx     r9
    adds   r5, r4, #0
    mov    lr, pc
    bx     r9
    lsls   r4, r4, #8
    orrs   r4, r5
    adds   r1, #2
    strh   r4, [r1, #0]
    b      .LC00
.LB78:
    movs   r4, #2
    bl     .LreadBits
    cmp    r4, #3
    beq    .LB9C
    lsls   r5, r4, #2
    adds   r5, r5, r7
    ldrb   r4, [r5, #6]
    bl     .LreadBits
    ldrh   r5, [r5, #4]
    adds   r5, r5, r4
    lsls   r5, r5, #1
    movs   r4, #3
    bl     .LreadBits
    adds   r6, r4, #2
    b      .LBF2
.LB9C:
    movs   r6, #0
.LB9E:
    movs   r4, #3
    bl     .LreadBits
    lsls   r6, r6, #3
    adds   r6, r6, r4
    lsrs   r6, r6, #1
    bcs    .LB9E
    subs   r3, #1
    bmi    .LC0E
.LBB0:
    lsls   r2, r2, #1
    bcc    .LBD8
    movs   r4, #2
    bl     .LreadBits
    lsls   r5, r4, #2
    adds   r5, r5, r7
    ldrb   r4, [r5, #6]
    bl     .LreadBits
    ldrh   r5, [r5, #4]
    adds   r5, r5, r4
    lsls   r5, r5, #1
    movs   r4, #3
    bl     .LreadBits
    lsls   r6, r6, #3
    adds   r6, r6, r4
    adds   r6, #2
    b      .LBF2
.LBD8:
    adds   r6, #1
.LBDA:
    mov    lr, pc
    bx     r9
    adds   r5, r4, #0
    mov    lr, pc
    bx     r9
    lsls   r4, r4, #8
    adds   r4, r4, r5
    adds   r1, #2
    strh   r4, [r1, #0]
    subs   r6, #1
    bne    .LBDA
    b      .LC00
.LBF2:
    subs   r5, r1, r5
.LBF4:
    adds   r5, #2
    ldrh   r4, [r5, #0]
    adds   r1, #2
    strh   r4, [r1, #0]
    subs   r6, #1
    bne    .LBF4
.LC00:
    cmp    r1, r8
    bcc    .LB5C
    pop    {r4}
    bx     r4
.LC08:
    ldmia  r0!, {r2}
    adds   r3, #32
    b      .LB60
.LC0E:
    ldmia  r0!, {r2}
    adds   r3, #32
    b      .LBB0

@ Copy a back-reference, returning via the decoder continuation in ip.
.LcopyRun:
    mov    lr, ip
    push   {r2, lr}
    mov    r2, sl
    cmp    r5, #1
    beq    .LrepeatByte
    lsls   r4, r5, #31
    bne    .LoddDistance
    subs   r5, r1, r5
    lsls   r4, r5, #31
    beq    .LC3A
    adds   r5, #1
    ldrh   r4, [r5, #0]
    lsrs   r4, r4, #8
    lsls   r4, r4, #8
    orrs   r4, r2
    adds   r1, #1
    strh   r4, [r1, #0]
    subs   r6, #1
    beq    .LC4C
.LC3A:
    adds   r5, #2
    ldrh   r4, [r5, #0]
    adds   r1, #2
    strh   r4, [r1, #0]
    subs   r6, #2
    bgt    .LC3A
    lsls   r4, r4, #24
    lsrs   r2, r4, #24
    adds   r1, r1, r6
.LC4C:
    mov    sl, r2
    pop    {r2, pc}

.LoddDistance:
    subs   r5, r1, r5
    lsls   r4, r5, #31
    beq    .LC62
    adds   r5, #1
    ldrh   r2, [r5, #0]
    lsrs   r2, r2, #8
    adds   r1, #1
    subs   r6, #1
    beq    .LC7A
.LC62:
    subs   r1, #1
.LC64:
    adds   r5, #2
    ldrh   r4, [r5, #0]
    lsls   r4, r4, #8
    orrs   r4, r2
    adds   r1, #2
    strh   r4, [r1, #0]
    lsrs   r2, r4, #16
    subs   r6, #2
    bgt    .LC64
    adds   r6, #1
    adds   r1, r1, r6
.LC7A:
    mov    sl, r2
    pop    {r2, pc}

.LrepeatByte:
    lsls   r4, r1, #31
    bpl    .LC8C
    lsls   r4, r2, #8
    orrs   r4, r2
    adds   r1, #1
    adds   r6, #1
    b      .LC96
.LC8C:
    ldrh   r4, [r1, #0]
    lsrs   r4, r4, #8
    lsls   r2, r4, #8
    orrs   r4, r2
.LC94:
    adds   r1, #2
.LC96:
    strh   r4, [r1, #0]
    subs   r6, #2
    bgt    .LC94
    lsrs   r2, r4, #8
    adds   r1, r1, r6
    mov    sl, r2
    pop    {r2, pc}

.LreadLengths:
    push   {r1, r7, lr}
    movs   r6, #1
.LCA8:
    movs   r4, #4
    bl     .LreadBits
    adds   r4, #1
    strb   r4, [r7, #6]
    strh   r6, [r7, #4]
    adds   r7, #4
    movs   r1, #1
    lsls   r1, r4
    adds   r6, r6, r1
    subs   r5, #1
    bne    .LCA8
    pop    {r1, r7, pc}
    .balign 4, 0
.Lresume0:
    .word .Lcheck0
.Lresume1:
    .word .Lcheck1
.Lresume2:
    .word .Lcheck2

@ Reconstruct packed nibbles, bytes, halfwords, or independent byte planes.
.Ldelta4:
    movs   r6, #15
    movs   r5, #0
.LCD4:
    ldrh   r2, [r0, #2]
    lsrs   r1, r2, #4
    lsrs   r3, r2, #12
    lsrs   r4, r2, #8
    adds   r1, r1, r5
    adds   r2, r2, r1
    adds   r3, r3, r2
    adds   r5, r4, r3
    ands   r1, r6
    ands   r2, r6
    ands   r5, r6
    lsls   r1, r1, #4
    lsls   r3, r3, #12
    lsls   r4, r5, #8
    orrs   r1, r2
    orrs   r1, r3
    orrs   r1, r4
    strh   r1, [r0, #2]
    adds   r0, #2
    cmp    r0, r8
    bcc    .LCD4
    bx     lr

.Ldelta8:
    movs   r5, #255
    movs   r4, #0
.LD04:
    ldrh   r2, [r0, #2]
    lsrs   r3, r2, #8
    adds   r2, r2, r4
    ands   r2, r5
    adds   r4, r3, r2
    lsls   r1, r4, #8
    orrs   r1, r2
    strh   r1, [r0, #2]
    adds   r0, #2
    cmp    r0, r8
    bcc    .LD04
    bx     lr

.Ldelta16:
    movs   r4, #0
.LD1E:
    ldrh   r2, [r0, #2]
    adds   r4, r4, r2
    strh   r4, [r0, #2]
    adds   r0, #2
    cmp    r0, r8
    bcc    .LD1E
    bx     lr

.LdeltaPlanes:
    movs   r3, #255
    lsls   r6, r3, #8
    movs   r4, #0
    movs   r5, #0
.LD34:
    ldrh   r2, [r0, #2]
    adds   r4, r4, r2
    ands   r4, r3
    adds   r5, r5, r2
    ands   r5, r6
    adds   r1, r5, #0
    orrs   r1, r4
    strh   r1, [r0, #2]
    adds   r0, #2
    cmp    r0, r8
    bcc    .LD34
    bx     lr
