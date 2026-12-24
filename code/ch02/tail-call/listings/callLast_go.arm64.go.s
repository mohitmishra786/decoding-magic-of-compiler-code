// Go 1.26.12, arm64
// go build go/tail.go
callLast:
.L1:
        ldr     x16, [x28, #16]
        cmp     sp, x16
        b.ls    .L2
        str     x30, [sp, #-32]!
        stur    x29, [sp, #-8]
        sub     x29, sp, #0x8
        add     x0, x0, #0x1
        bl      main.step
        ldur    x29, [sp, #-8]
        ldr     x30, [sp], #32
        ret
.L2:
        str     w0, [sp, #8]
        mov     x3, x30
        bl      runtime.morestack_noctxt.abi0
        ldrsw   x0, [sp, #8]
        b       .L1
