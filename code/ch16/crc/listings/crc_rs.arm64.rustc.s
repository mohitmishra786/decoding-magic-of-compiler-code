// rustc 1.100.1, arm64
// rustc --crate-type=lib --emit=asm -O rust/crc.rs
crc_rs:
        cbz     x2, .LBB0_3
        adrp    x8, .L.crctable
        add     x8, x8, :lo12:.L.crctable
.LBB0_2:
        ldrb    w9, [x1], #1
        subs    x2, x2, #1
        eor     w9, w9, w0
        and     x9, x9, #0xff
        ldr     w9, [x8, x9, lsl #2]
        eor     w0, w9, w0, lsr #8
        b.ne    .LBB0_2
.LBB0_3:
        ret
.L.crctable:
        .word   0
        .word   1996959894
        .word   3993919788
        .word   2567524794
        .word   124634137
        .word   1886057615
        .word   3915621685
        .word   2657392035
        .word   249268274
        .word   2044508324
        .word   3772115230
        .word   2547177864
        .word   162941995
        .word   2125561021
        .word   3887607047
        .word   2428444049
        .word   498536548
        .word   1789927666
        .word   4089016648
        .word   2227061214
        .word   450548861
        .word   1843258603
        .word   4107580753
        .word   2211677639
        .word   325883990
        .word   1684777152
        .word   4251122042
        .word   2321926636
        .word   335633487
        .word   1661365465
        .word   4195302755
        .word   2366115317
