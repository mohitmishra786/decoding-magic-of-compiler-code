// Go 1.26.12, arm64
// go build go/sum.go
sumInt:
        str     x0, [sp, #8]
        mov     x2, xzr
        mov     x3, xzr
        b       .L2
.L1:
        ldrsw   x4, [x0, x2, lsl #2]
        add     x3, x3, x4
        add     x2, x2, #0x1
.L2:
        cmp     x1, x2
        b.gt    .L1
        mov     x0, x3
        ret
