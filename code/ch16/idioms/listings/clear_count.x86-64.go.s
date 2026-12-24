# Go 1.26.12, x86-64
# go build go/idioms.go
clearCount:
        mov     QWORD PTR [rsp+0x8], rax
        xor     ecx, ecx
        jmp     .L2
.L1:
        mov     DWORD PTR [rax+rcx*4], 0x0
        inc     rcx
.L2:
        cmp     rbx, rcx
        jg      .L1
        ret
