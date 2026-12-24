// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/ops.c
from_unsigned:
        ldrb    w0, [x0]
        ret
