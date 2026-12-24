# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/power.c
cube_apart:
        mov     esi, 3
        jmp     power_apart
