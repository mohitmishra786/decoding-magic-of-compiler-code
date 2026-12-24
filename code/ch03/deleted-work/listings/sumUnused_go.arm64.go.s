// Go 1.26.12, arm64
// go build go/work.go
sumUnused:
        str     x0, [sp, #8]
        mov     x0, xzr
        b       .L2
.L1:
        add     x0, x0, #0x1
.L2:
        cmp     x1, x0
        b.gt    .L1
        ret
