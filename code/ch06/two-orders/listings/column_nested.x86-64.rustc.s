# rustc 1.100.1, x86-64
# rustc --crate-type=lib --emit=asm -O \
#   -C llvm-args=-x86-asm-syntax=intel rust/walk.rs
column_nested:
        push    rax
        mov     rax, qword ptr [rdi + 16]
        test    rax, rax
        je      .LBB2_1
        mov     rcx, qword ptr [rdi + 8]
        shl     rax, 3
        lea     rdx, [rax + 2*rax]
        xorps   xmm0, xmm0
        xor     edi, edi
.LBB2_3:
        mov     rax, qword ptr [rcx + rdi + 16]
        cmp     rsi, rax
        jae     .LBB2_6
        mov     rax, qword ptr [rcx + rdi + 8]
        addss   xmm0, dword ptr [rax + 4*rsi]
        add     rdi, 24
        cmp     rdx, rdi
        jne     .LBB2_3
        pop     rax
        ret
.LBB2_1:
        xorps   xmm0, xmm0
        pop     rax
        ret
.LBB2_6:
        lea     rdx, [rip + .Lanon.4]
        mov     rdi, rsi
        mov     rsi, rax
        call    qword ptr [rip + panic_bounds_check@GOTPCREL]
.Lanon.4:
        .quad   .Lanon.1
