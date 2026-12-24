# Clang 23.1.8, x86-64
# clang++ -std=c++20 -O2 -S -masm=intel cpp/table.cc
call_area:
        push    rax
        mov     rax, qword ptr [rdi]
        call    qword ptr [rax]
        inc     eax
        pop     rcx
        ret
