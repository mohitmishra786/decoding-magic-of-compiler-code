// Go 1.26.12, arm64
// go build go/shift.go
bit:
        orr     x1, xzr, #0x1
        lsl     x1, x1, x0
        mov     w2, w0
        cmp     x2, #0x40
        csel    x0, x1, xzr, cc
        ret
