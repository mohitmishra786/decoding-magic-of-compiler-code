// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/fields.c
count_plain:
        ldrh    w0, [x0, 2]
        ret
