# Go 1.26.12, x86-64
# go build go/tail.go
callLast:
.L1:
        cmp     rsp, QWORD PTR [r14+0x10]
        jbe     .L2
        push    rbp
        mov     rbp, rsp
        sub     rsp, 0x8
        inc     eax
        call    main.step
        add     rsp, 0x8
        pop     rbp
        ret
.L2:
        mov     DWORD PTR [rsp+0x8], eax
        nop
        call    runtime.morestack_noctxt.abi0
        mov     eax, DWORD PTR [rsp+0x8]
        jmp     .L1
