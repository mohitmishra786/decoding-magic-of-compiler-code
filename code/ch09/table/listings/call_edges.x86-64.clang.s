# Clang 23.1.8, x86-64
# clang++ -std=c++20 -O2 -S -masm=intel cpp/table.cc
call_edges:
        push    rax
        mov     rax, qword ptr [rdi]
        call    qword ptr [rax + 8]
        inc     eax
        pop     rcx
        ret
