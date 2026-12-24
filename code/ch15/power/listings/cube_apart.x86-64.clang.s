# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/power.c
cube_apart:
        mov     esi, 3
        jmp     power_apart
