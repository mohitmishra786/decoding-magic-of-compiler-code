# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/crc.c
crc_if:
        mov     eax, edi
        test    rdx, rdx
        je      .LBB0_5
        cmp     rdx, 1
        jne     .LBB0_6
        xor     ecx, ecx
        jmp     .LBB0_4
.LBB0_6:
        mov     rdi, rdx
        and     rdi, -2
        xor     ecx, ecx
        lea     r8, [rip + .L.crctable]
.LBB0_7:
        mov     r9d, eax
        shr     r9d, 8
        xor     al, byte ptr [rsi + rcx]
        movzx   eax, al
        xor     r9d, dword ptr [r8 + 4*rax]
        mov     eax, r9d
        shr     eax, 8
        xor     r9b, byte ptr [rsi + rcx + 1]
        movzx   r9d, r9b
        xor     eax, dword ptr [r8 + 4*r9]
        add     rcx, 2
        cmp     rdi, rcx
        jne     .LBB0_7
        test    dl, 1
        je      .LBB0_5
.LBB0_4:
        mov     edx, eax
        shr     edx, 8
        xor     al, byte ptr [rsi + rcx]
        movzx   eax, al
        lea     rcx, [rip + .L.crctable]
        xor     edx, dword ptr [rcx + 4*rax]
        mov     eax, edx
.LBB0_5:
        ret
.L.crctable:
        .long   0
        .long   1996959894
        .long   3993919788
        .long   2567524794
        .long   124634137
        .long   1886057615
        .long   3915621685
        .long   2657392035
        .long   249268274
        .long   2044508324
        .long   3772115230
        .long   2547177864
        .long   162941995
        .long   2125561021
        .long   3887607047
        .long   2428444049
        .long   498536548
        .long   1789927666
        .long   4089016648
        .long   2227061214
        .long   450548861
        .long   1843258603
        .long   4107580753
        .long   2211677639
        .long   325883990
        .long   1684777152
        .long   4251122042
        .long   2321926636
        .long   335633487
        .long   1661365465
        .long   4195302755
        .long   2366115317
