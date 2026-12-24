// Go 1.26.12, arm64
// go build go/idioms.go
clearRange:
.L1:
        ldr     x16, [x28, #16]
        cmp     sp, x16
        b.ls    .L3
        str     x30, [sp, #-32]!
        stur    x29, [sp, #-8]
        sub     x29, sp, #0x8
        str     x0, [sp, #40]
        cbz     x1, .L2
        lsl     x1, x1, #2
        bl      runtime.memclrNoHeapPointers
.L2:
        ldur    x29, [sp, #-8]
        ldr     x30, [sp], #32
        ret
.L3:
        stp     x0, x1, [sp, #8]
        str     x2, [sp, #24]
        mov     x3, x30
        bl      runtime.morestack_noctxt.abi0
        ldp     x0, x1, [sp, #8]
        ldr     x2, [sp, #24]
        b       .L1
