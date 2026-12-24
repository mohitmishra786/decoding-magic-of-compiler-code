// Clang 23.1.8, arm64
// clang++ -std=c++20 -O2 -S cpp/forms.cc
through_final:
        ldp     w8, w9, [x0, #8]
        mul     w0, w9, w8
        ret
