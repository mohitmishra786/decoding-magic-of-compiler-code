// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/sites.c
mix_shared:
        eor     w0, w0, w0, lsl 13
        eor     w0, w0, w0, lsr 17
        eor     w0, w0, w0, lsl 5
        eor     w0, w0, w0, lsl 13
        eor     w0, w0, w0, lsr 17
        eor     w0, w0, w0, lsl 5
        eor     w0, w0, w0, lsl 13
        eor     w0, w0, w0, lsr 17
        eor     w0, w0, w0, lsl 5
        eor     w0, w0, w0, lsl 13
        eor     w0, w0, w0, lsr 17
        eor     w0, w0, w0, lsl 5
        eor     w0, w0, w0, lsl 13
        eor     w0, w0, w0, lsr 17
        eor     w0, w0, w0, lsl 5
        eor     w0, w0, w0, lsl 13
        eor     w0, w0, w0, lsr 17
        eor     w0, w0, w0, lsl 5
        eor     w0, w0, w0, lsl 13
        eor     w0, w0, w0, lsr 17
        eor     w0, w0, w0, lsl 5
        eor     w0, w0, w0, lsl 13
        eor     w0, w0, w0, lsr 17
        eor     w0, w0, w0, lsl 5
        ret
