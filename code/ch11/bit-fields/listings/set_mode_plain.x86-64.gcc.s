# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/fields.c
set_mode_plain:
        and     esi, 7
        mov     BYTE PTR [rdi+1], sil
        ret
