// Go 1.26.12, arm64
// go build go/shape.go
areaOf:
.L1:
        ldr     x16, [x28, #16]
        cmp     sp, x16
        b.ls    .L2
        str     x30, [sp, #-32]!
        stur    x29, [sp, #-8]
        sub     x29, sp, #0x8
        str     x0, [sp, #40]
        str     x1, [sp, #48]
        ldr     x2, [x0, #24]
        mov     x0, x1
        blr     x2
        ldur    x29, [sp, #-8]
        ldr     x30, [sp], #32
        ret
.L2:
        stp     x0, x1, [sp, #8]
        mov     x3, x30
        bl      runtime.morestack_noctxt.abi0
        ldp     x0, x1, [sp, #8]
        b       .L1
