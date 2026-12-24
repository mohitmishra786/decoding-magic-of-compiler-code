// Clang 23.1.8, arm64
// clang++ -std=c++20 -O2 -S cpp/forms.cc
through_base:
        ldr     x8, [x0]
        ldr     x1, [x8]
        br      x1
