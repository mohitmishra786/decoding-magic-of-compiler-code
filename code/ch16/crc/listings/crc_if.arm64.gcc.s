// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/crc.c
crc_if:
        cbz     x2, .L1
        adrp    x4, .LC0
        add     x3, x1, x2
        add     x4, x4, :lo12:.LC0
.L3:
        ldrb    w2, [x1], 1
        eor     w0, w2, w0
        ror     w0, w0, 16
        rev16   w0, w0
        and     w2, w0, 252645135
        and     w0, w0, -252645136
        lsr     w0, w0, 4
        orr     w0, w0, w2, lsl 4
        and     w2, w0, 858993459
        and     w0, w0, -858993460
        lsr     w0, w0, 2
        orr     w0, w0, w2, lsl 2
        and     w2, w0, 1431655765
        and     w0, w0, -1431655766
        lsr     w0, w0, 1
        orr     w0, w0, w2, lsl 1
        lsr     w2, w0, 24
        lsl     w2, w2, 2
        ldr     w2, [x4, w2, uxtw]
        eor     w0, w2, w0, lsl 8
        ror     w0, w0, 16
        rev16   w0, w0
        and     w2, w0, 252645135
        and     w0, w0, -252645136
        lsr     w0, w0, 4
        orr     w0, w0, w2, lsl 4
        and     w2, w0, 858993459
        and     w0, w0, -858993460
        lsr     w0, w0, 2
        orr     w0, w0, w2, lsl 2
        and     w2, w0, 1431655765
        and     w0, w0, -1431655766
        lsr     w0, w0, 1
        orr     w0, w0, w2, lsl 1
        cmp     x3, x1
        bne     .L3
.L1:
        ret
.LC0:
        .word   0
        .word   79764919
        .word   159529838
        .word   222504665
        .word   319059676
        .word   398814059
        .word   445009330
        .word   507990021
        .word   638119352
        .word   583659535
        .word   797628118
        .word   726387553
        .word   890018660
        .word   835552979
        .word   1015980042
        .word   944750013
        .word   1276238704
        .word   1221641927
        .word   1167319070
        .word   1095957929
        .word   1595256236
        .word   1540665371
        .word   1452775106
        .word   1381403509
        .word   1780037320
        .word   1859660671
        .word   1671105958
        .word   1733955601
        .word   2031960084
        .word   2111593891
        .word   1889500026
        .word   1952343757
