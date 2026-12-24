# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/handler.c
allow_erase:
        mov     QWORD PTR action[rip], OFFSET FLAT:erase
        ret
