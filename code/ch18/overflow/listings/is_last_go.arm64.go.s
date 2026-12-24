// Go 1.26.12, arm64
// go build go/overflow.go
isLast:
        add     x1, x0, #0x1
        cmp     w0, w1
        cset    x0, gt
        ret
