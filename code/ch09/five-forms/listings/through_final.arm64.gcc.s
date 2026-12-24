// GCC 16.2.0, arm64
// g++ -std=c++20 -O2 -S cpp/forms.cc
through_final:
        ldp     w1, w0, [x0, 8]
        mul     w0, w1, w0
        ret
