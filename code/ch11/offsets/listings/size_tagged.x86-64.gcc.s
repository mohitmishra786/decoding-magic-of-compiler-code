# GCC 16.2.0, x86-64
# g++ -std=c++20 -O2 -S -masm=intel cpp/base.cc
size_tagged:
        mov     eax, 4
        ret
