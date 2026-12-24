# rustc 1.100.1, x86-64
# rustc --crate-type=lib --emit=asm -O \
#   -C llvm-args=-x86-asm-syntax=intel rust/overflow.rs
fits_rs:
        add     edi, esi
        setno   cl
        cmp     edi, edx
        setle   al
        and     al, cl
        ret
