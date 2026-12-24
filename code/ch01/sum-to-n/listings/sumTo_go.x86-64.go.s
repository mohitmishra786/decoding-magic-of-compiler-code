# Go 1.26.12, x86-64
# go build go/sum.go
sumTo:
        mov     ecx, 0x1
        xor     edx, edx
        jmp     .L2
.L1:
        add     edx, ecx
        inc     ecx
.L2:
        cmp     eax, ecx
        jge     .L1
        mov     eax, edx
        ret
