# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/counters.c
count_plain:
        test    rsi, rsi
        jle     .LBB1_2
        add     qword ptr [rdi], rsi
.LBB1_2:
        ret
