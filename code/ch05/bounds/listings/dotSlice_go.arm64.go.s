// Go 1.26.12, arm64
// go build go/dot.go
dotSlice:
.L1:
        ldr     x16, [x28, #16]
        cmp     sp, x16
        b.ls    .L6
        str     x30, [sp, #-16]!
        stur    x29, [sp, #-8]
        sub     x29, sp, #0x8
        str     x0, [sp, #24]
        str     x3, [sp, #48]
        cmp     x2, x6
        b.cc    .L5
        cmp     x5, x6
        b.cc    .L4
        mov     x1, xzr
        mov     x2, xzr
        b       .L3
.L2:
        ldr     w4, [x0, x1, lsl #2]
        ldr     w5, [x3, x1, lsl #2]
        madd    w2, w5, w4, w2
        add     x1, x1, #0x1
.L3:
        cmp     x6, x1
        b.gt    .L2
        mov     x0, x2
        ldur    x29, [sp, #-8]
        ldr     x30, [sp], #16
        ret
.L4:
        bl      runtime.panicBounds
.L5:
        bl      runtime.panicBounds
        nop
.L6:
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
