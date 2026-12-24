# Go 1.26.12, x86-64-v3
# GOAMD64=v3 go build go/sum.go
sumInt:
        mov     QWORD PTR [rsp+0x8], rax
        xor     ecx, ecx
        xor     edx, edx
        jmp     .L2
.L1:
        add     edx, DWORD PTR [rax+rcx*4]
        inc     rcx
.L2:
        cmp     rbx, rcx
        jg      .L1
        mov     eax, edx
        ret
