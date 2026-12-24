# Go 1.26.12, x86-64
# go build go/power.go
cube:
        xor     ecx, ecx
        mov     edx, 0x1
        jmp     .L2
.L1:
        imul    edx, eax
        inc     ecx
.L2:
        cmp     ecx, 0x3
        jl      .L1
        mov     eax, edx
        ret
