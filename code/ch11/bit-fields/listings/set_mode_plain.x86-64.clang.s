# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/fields.c
set_mode_plain:
        and     sil, 7
        mov     byte ptr [rdi + 1], sil
        ret
