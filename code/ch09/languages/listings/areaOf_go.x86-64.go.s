# Go 1.26.12, x86-64
# go build go/shape.go
areaOf:
.L1:
        cmp     rsp, QWORD PTR [r14+0x10]
        jbe     .L2
        push    rbp
        mov     rbp, rsp
        sub     rsp, 0x8
        mov     QWORD PTR [rsp+0x18], rax
        mov     QWORD PTR [rsp+0x20], rbx
        mov     rcx, QWORD PTR [rax+0x18]
        mov     rax, rbx
        nop
        call    rcx
        add     rsp, 0x8
        pop     rbp
        ret
.L2:
        mov     QWORD PTR [rsp+0x8], rax
        mov     QWORD PTR [rsp+0x10], rbx
        call    runtime.morestack_noctxt.abi0
        mov     rax, QWORD PTR [rsp+0x8]
        mov     rbx, QWORD PTR [rsp+0x10]
        jmp     .L1
