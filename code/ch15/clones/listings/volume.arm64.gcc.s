// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/clones.c
volume:
        stp     x29, x30, [sp, -16]!
        mov     x29, sp
        bl      power.constprop.0
        ldp     x29, x30, [sp], 16
        add     w0, w0, 1
        ret
