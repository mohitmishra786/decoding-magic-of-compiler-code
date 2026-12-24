# Clang 23.1.8, x86-64
# clang++ -std=c++20 -O2 -S -masm=intel cpp/closed.cc
area_variant:
        movzx   ecx, byte ptr [rdi + 8]
        mov     eax, dword ptr [rdi]
        cmp     ecx, 2
        je      .LBB0_4
        cmp     ecx, 1
        jne     .LBB0_2
        imul    eax, eax
.LBB0_4:
        ret
.LBB0_2:
        imul    eax, dword ptr [rdi + 4]
        ret
