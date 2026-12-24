// Go 1.26.12, arm64
// go build go/power.go
cube:
        nop
        mov     x1, xzr
        orr     x2, xzr, #0x1
        b       .L2
.L1:
        mul     w2, w2, w0
        add     x1, x1, #0x1
.L2:
        cmp     w1, #0x3
        b.lt    .L1
        mov     x0, x2
        ret
