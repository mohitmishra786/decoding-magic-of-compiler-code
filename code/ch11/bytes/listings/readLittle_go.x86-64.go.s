# Go 1.26.12, x86-64
# go build go/bytes.go
readLittle:
        push    rbp
        mov     rbp, rsp
        mov     QWORD PTR [rsp+0x10], rax
        cmp     rbx, 0x3
        jbe     .L1
        mov     eax, DWORD PTR [rax]
        pop     rbp
        ret
.L1:
        call    runtime.panicBounds
