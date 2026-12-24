# rustc 1.100.1, x86-64
# rustc --crate-type=lib --emit=asm -O \
#   -C llvm-args=-x86-asm-syntax=intel rust/box.rs
through_heap_rs:
        push    rbx
        mov     ebx, edi
        call    qword ptr [rip + rust_no_alloc_shim_is_unstable_v2@GOTPCREL]
        inc     ebx
        mov     eax, ebx
        pop     rbx
        ret
