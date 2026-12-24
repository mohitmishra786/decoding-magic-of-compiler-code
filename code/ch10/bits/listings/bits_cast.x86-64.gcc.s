# GCC 16.2.0, x86-64
# g++ -std=c++20 -O2 -S -masm=intel cpp/bits.cc
bits_cast:
        movd    eax, xmm0
        ret
