# Go 1.26.12, x86-64
# go build go/div.go
divAny:
        push    rbp
        mov     rbp, rsp
        test    ebx, ebx
        je      .L3
        cmp     ebx, 0xffffffff
        jne     .L1
        neg     eax
        xor     edx, edx
        jmp     .L2
.L1:
        cdq
        idiv    ebx
.L2:
        pop     rbp
        ret
.L3:
        call    runtime.panicdivide
