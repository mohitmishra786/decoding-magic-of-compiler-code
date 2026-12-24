# Go 1.26.12, x86-64-v3
# GOAMD64=v3 go build go/dot.go
dotIndex:
        push    rbp
        mov     rbp, rsp
        mov     QWORD PTR [rsp+0x10], rax
        mov     QWORD PTR [rsp+0x28], rdi
        xor     ecx, ecx
        xor     edx, edx
        jmp     .L2
.L1:
        mov     r10d, DWORD PTR [rdi+rcx*4]
        imul    r8d, r10d
        add     edx, r8d
        inc     rcx
.L2:
        cmp     r9, rcx
        jle     .L3
        cmp     rbx, rcx
        jbe     .L5
        mov     r8d, DWORD PTR [rax+rcx*4]
        cmp     rsi, rcx
        ja      .L1
        jmp     .L4
.L3:
        mov     eax, edx
        pop     rbp
        ret
.L4:
        nop     DWORD PTR [rax+rax*1+0x0]
        call    runtime.panicBounds
.L5:
        call    runtime.panicBounds
