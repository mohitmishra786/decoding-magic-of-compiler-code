# Go 1.26.12, x86-64
# go build go/overflow.go
isLast:
        lea     ecx, [rax+0x1]
        cmp     eax, ecx
        setg    al
        ret
