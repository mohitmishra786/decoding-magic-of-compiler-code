# Go 1.26.12, x86-64
# go build go/days.go
days:
        cmp     rax, 0x4
        jg      .L2
        cmp     rax, 0x2
        je      .L1
        cmp     rax, 0x4
        je      .L3
        jmp     .L4
.L1:
        mov     eax, 0x1c
        ret
        nop     WORD PTR [rax+rax*1+0x0]
.L2:
        cmp     rax, 0x6
        je      .L3
        cmp     rax, 0x9
        je      .L3
        cmp     rax, 0xb
        jne     .L4
.L3:
        mov     eax, 0x1e
        ret
.L4:
        mov     eax, 0x1f
        ret
