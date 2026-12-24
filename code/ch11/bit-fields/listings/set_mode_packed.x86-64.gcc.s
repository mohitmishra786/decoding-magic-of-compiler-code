# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/fields.c
set_mode_packed:
        and     esi, 7
        lea     eax, [rsi+rsi]
        movzx   esi, BYTE PTR [rdi]
        and     esi, -15
        or      esi, eax
        mov     BYTE PTR [rdi], sil
        ret
