# Go 1.26.12, x86-64
# go build go/box.go
newBox:
.L1:
        cmp     rsp, QWORD PTR [r14+0x10]
        jbe     .L2
        push    rbp
        mov     rbp, rsp
        sub     rsp, 0x10
        mov     QWORD PTR [rsp+0x20], rax
        lea     rax, [rip+type:*]
        call    runtime.newobject
        mov     rcx, QWORD PTR [rsp+0x20]
        inc     rcx
        mov     QWORD PTR [rax], rcx
        add     rsp, 0x10
        pop     rbp
        ret
.L2:
        mov     QWORD PTR [rsp+0x8], rax
        call    runtime.morestack_noctxt.abi0
        mov     rax, QWORD PTR [rsp+0x8]
        nop
        jmp     .L1
