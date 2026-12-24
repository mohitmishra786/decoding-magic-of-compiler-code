// Go 1.26.12, arm64
// go build go/dot.go
dotIndex:
.L1:
        ldr     x16, [x28, #16]
        cmp     sp, x16
        b.ls    .L7
        str     x30, [sp, #-16]!
        stur    x29, [sp, #-8]
        sub     x29, sp, #0x8
        str     x0, [sp, #24]
        str     x3, [sp, #48]
        mov     x2, xzr
        mov     x5, xzr
        b       .L3
.L2:
        ldr     w8, [x3, x2, lsl #2]
        madd    w5, w8, w7, w5
        add     x2, x2, #0x1
.L3:
        cmp     x6, x2
        b.le    .L4
        cmp     x1, x2
        b.ls    .L6
        ldr     w7, [x0, x2, lsl #2]
        cmp     x4, x2
        b.hi    .L2
        b       .L5
.L4:
        mov     x0, x5
        ldur    x29, [sp, #-8]
        ldr     x30, [sp], #16
        ret
.L5:
        bl      runtime.panicBounds
.L6:
        bl      runtime.panicBounds
        nop
.L7:
        stp     x0, x1, [sp, #8]
        stp     x2, x3, [sp, #24]
        stp     x4, x5, [sp, #40]
        str     x6, [sp, #56]
        mov     x3, x30
        bl      runtime.morestack_noctxt.abi0
        ldp     x0, x1, [sp, #8]
        ldp     x2, x3, [sp, #24]
        ldp     x4, x5, [sp, #40]
        ldr     x6, [sp, #56]
        b       .L1
