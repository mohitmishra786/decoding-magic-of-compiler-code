# rustc 1.100.1, x86-64
# rustc --crate-type=lib --emit=asm -O \
#   -C llvm-args=-x86-asm-syntax=intel rust/crc.rs
crc_rs:
        test    rdx, rdx
        je      .LBB0_1
        test    dl, 1
        jne     .LBB0_5
        mov     rcx, rsi
        cmp     rdx, 1
        jne     .LBB0_7
.LBB0_2:
        ret
.LBB0_1:
        mov     eax, edi
        ret
.LBB0_5:
        mov     eax, edi
        shr     eax, 8
        xor     dil, byte ptr [rsi]
        movzx   ecx, dil
        lea     rdi, [rip + .L.crctable]
        xor     eax, dword ptr [rdi + 4*rcx]
        lea     rcx, [rsi + 1]
        mov     edi, eax
        cmp     rdx, 1
        je      .LBB0_2
.LBB0_7:
        add     rsi, rdx
        lea     rdx, [rip + .L.crctable]
        mov     eax, edi
.LBB0_8:
        mov     edi, eax
        shr     edi, 8
        xor     al, byte ptr [rcx]
        movzx   eax, al
        xor     edi, dword ptr [rdx + 4*rax]
        mov     eax, edi
        shr     eax, 8
        xor     dil, byte ptr [rcx + 1]
        movzx   edi, dil
        xor     eax, dword ptr [rdx + 4*rdi]
        add     rcx, 2
        cmp     rcx, rsi
        jne     .LBB0_8
        jmp     .LBB0_2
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
