# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/args.c
eighth:
        mov     rax, qword ptr [rsp + 16]
        ret
