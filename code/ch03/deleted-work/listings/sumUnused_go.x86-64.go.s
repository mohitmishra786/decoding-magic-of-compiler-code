# Go 1.26.12, x86-64
# go build go/work.go
sumUnused:
        mov     QWORD PTR [rsp+0x8], rax
        xor     eax, eax
        jmp     .L2
.L1:
        inc     rax
.L2:
        cmp     rbx, rax
        jg      .L1
        ret
