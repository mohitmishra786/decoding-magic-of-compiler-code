# Go 1.26.12, x86-64
# go build go/div.go
div13:
        movsxd  rax, eax
        mov     rcx, rax
        sar     rcx, 0x3f
        mov     edx, 0x9d89d89e
        imul    rax, rdx
        sar     rax, 0x23
        sub     eax, ecx
        ret
