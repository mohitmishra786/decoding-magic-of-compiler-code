# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/args.c
eighth:
        mov     rax, QWORD PTR [rsp+16]
        ret
