// Go 1.26.12, arm64
// go build go/div.go
div13:
        sxtw    x1, w0
        mov     x2, #0xd89e
        movk    x2, #0x9d89, lsl #16
        mul     x2, x1, x2
        asr     x2, x2, #35
        sub     x0, x2, x1, asr #63
        ret
