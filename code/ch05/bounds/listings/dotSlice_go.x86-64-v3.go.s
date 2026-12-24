# Go 1.26.12, x86-64-v3
# GOAMD64=v3 go build go/dot.go
dotSlice:
        push    rbp
        mov     rbp, rsp
        mov     QWORD PTR [rsp+0x10], rax
        mov     QWORD PTR [rsp+0x28], rdi
        cmp     rcx, r9
        jb      .L4
        cmp     r8, r9
        jb      .L3
        xor     ecx, ecx
        xor     edx, edx
        jmp     .L2
.L1:
        mov     ebx, DWORD PTR [rax+rcx*4]
        mov     esi, DWORD PTR [rdi+rcx*4]
        imul    ebx, esi
        add     edx, ebx
        inc     rcx
.L2:
        cmp     r9, rcx
        jg      .L1
        mov     eax, edx
        pop     rbp
        ret
.L3:
        call    runtime.panicBounds
.L4:
        call    runtime.panicBounds
