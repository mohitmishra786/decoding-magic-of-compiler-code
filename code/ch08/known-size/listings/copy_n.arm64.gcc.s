// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/copy.c
copy_n:
        b       memcpy
