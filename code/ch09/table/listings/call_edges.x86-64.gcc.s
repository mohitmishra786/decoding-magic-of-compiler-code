# GCC 16.2.0, x86-64
# g++ -std=c++20 -O2 -S -masm=intel cpp/table.cc
call_edges:
        mov     rax, QWORD PTR [rdi]
        mov     rdx, QWORD PTR [rax+8]
        cmp     rdx, OFFSET FLAT:_ZNK5Shape4areaEv
        jne     .L24
        mov     eax, 1
        ret
.L24:
        sub     rsp, 8
        call    rdx
        add     rsp, 8
        add     eax, 1
        ret
