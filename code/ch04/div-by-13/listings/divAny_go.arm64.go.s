// Go 1.26.12, arm64
// go build go/div.go
divAny:
.L1:
        ldr     x16, [x28, #16]
        cmp     sp, x16
        b.ls    .L3
        str     x30, [sp, #-16]!
        stur    x29, [sp, #-8]
        sub     x29, sp, #0x8
        cbz     w1, .L2
        sdiv    w0, w0, w1
        ldur    x29, [sp, #-8]
        ldr     x30, [sp], #16
        ret
.L2:
        bl      runtime.panicdivide
        nop
.L3:
        stp     w0, w1, [sp, #8]
        mov     x3, x30
        bl      runtime.morestack_noctxt.abi0
        ldp     w0, w1, [sp, #8]
        b       .L1
