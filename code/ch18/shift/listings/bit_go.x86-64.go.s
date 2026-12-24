# Go 1.26.12, x86-64
# go build go/shift.go
bit:
        mov     ecx, eax
        mov     edx, 0x1
        shl     edx, cl
        cmp     eax, 0x20
        sbb     eax, eax
        and     eax, edx
        ret
