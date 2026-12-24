// Go 1.26.12, arm64
// go build go/days.go
days:
        cmp     x0, #0x4
        b.gt    .L2
        cmp     x0, #0x2
        b.eq    .L1
        cmp     x0, #0x4
        b.eq    .L3
        b       .L4
.L1:
        orr     x0, xzr, #0x1c
        ret
.L2:
        cmp     x0, #0x6
        b.eq    .L3
        cmp     x0, #0x9
        b.eq    .L3
        cmp     x0, #0xb
        b.ne    .L4
.L3:
        orr     x0, xzr, #0x1e
        ret
.L4:
        orr     x0, xzr, #0x1f
        ret
