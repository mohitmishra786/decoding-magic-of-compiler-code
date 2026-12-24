// Clang 23.1.8, arm64
// clang++ -std=c++20 -O2 -S cpp/bits.cc
bits_cast:
        fmov    w0, s0
        ret
