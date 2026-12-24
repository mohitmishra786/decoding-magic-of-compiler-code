# Go 1.26.12, x86-64
# go build go/idioms.go
clearRange:
.L1:
        cmp     rsp, QWORD PTR [r14+0x10]
        jbe     .L3
        push    rbp
        mov     rbp, rsp
        sub     rsp, 0x10
        mov     QWORD PTR [rsp+0x20], rax
        test    rbx, rbx
        je      .L2
        shl     rbx, 0x2
        nop     DWORD PTR [rax+0x0]
        call    runtime.memclrNoHeapPointers
.L2:
        add     rsp, 0x10
        pop     rbp
        ret
.L3:
        mov     QWORD PTR [rsp+0x8], rax
        mov     QWORD PTR [rsp+0x10], rbx
        mov     QWORD PTR [rsp+0x18], rcx
        call    runtime.morestack_noctxt.abi0
        mov     rax, QWORD PTR [rsp+0x8]
        mov     rbx, QWORD PTR [rsp+0x10]
        mov     rcx, QWORD PTR [rsp+0x18]
        jmp     .L1
