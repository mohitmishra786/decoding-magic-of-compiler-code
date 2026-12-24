// Go 1.26.12, arm64
// go build go/idioms.go
clearCount:
        str     x0, [sp, #8]
        mov     x2, xzr
        b       .L2
.L1:
        str     wzr, [x0, x2, lsl #2]
        add     x2, x2, #0x1
.L2:
        cmp     x1, x2
        b.gt    .L1
        ret
