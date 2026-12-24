// Go 1.26.12, arm64
// go build go/bytes.go
readLittle:
.L1:
        ldr     x16, [x28, #16]
        cmp     sp, x16
        b.ls    .L3
        str     x30, [sp, #-16]!
        stur    x29, [sp, #-8]
        sub     x29, sp, #0x8
        str     x0, [sp, #24]
        cmp     x1, #0x3
        b.ls    .L2
        ldr     w0, [x0]
        ldur    x29, [sp, #-8]
        ldr     x30, [sp], #16
        ret
.L2:
        bl      runtime.panicBounds
        nop
.L3:
        stp     x0, x1, [sp, #8]
        str     x2, [sp, #24]
        mov     x3, x30
        bl      runtime.morestack_noctxt.abi0
        ldp     x0, x1, [sp, #8]
        ldr     x2, [sp, #24]
        b       .L1
