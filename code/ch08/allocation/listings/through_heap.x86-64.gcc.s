# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/box.c
through_heap:
        lea     eax, [rdi+1]
        ret
