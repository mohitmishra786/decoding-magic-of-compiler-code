# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/clones.c
volume:
        call    power.constprop.0
        add     eax, 1
        ret
