// Go 1.26.12, arm64
// go build go/box.go
newBox:
.L1:
        ldr     x16, [x28, #16]
        cmp     sp, x16
        b.ls    .L2
        str     x30, [sp, #-48]!
        stur    x29, [sp, #-8]
        sub     x29, sp, #0x8
        str     x0, [sp, #56]
        adrp    x0, type:*
        add     x0, x0, #0x7a0
        bl      runtime.newobject
        ldr     x1, [sp, #56]
        add     x1, x1, #0x1
        str     x1, [x0]
        ldur    x29, [sp, #-8]
        ldr     x30, [sp], #48
        ret
.L2:
        str     x0, [sp, #8]
        mov     x3, x30
        bl      runtime.morestack_noctxt.abi0
        ldr     x0, [sp, #8]
        b       .L1
