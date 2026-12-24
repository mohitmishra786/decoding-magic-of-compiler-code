// Go 1.26.12, arm64
// go build go/sum.go
sumTo:
        orr     x1, xzr, #0x1
        mov     x2, xzr
        b       .L2
.L1:
        add     x2, x2, x1
        add     x1, x1, #0x1
.L2:
        cmp     w0, w1
        b.ge    .L1
        mov     x0, x2
        ret
