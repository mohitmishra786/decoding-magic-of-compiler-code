// GCC 16.2.0, arm64
// g++ -std=c++20 -O2 -S cpp/bits.cc
bits_cast:
        fmov    w0, s0
        ret
