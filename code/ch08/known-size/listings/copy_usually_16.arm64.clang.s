// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/copy.c
copy_usually_16:
        b       memcpy
