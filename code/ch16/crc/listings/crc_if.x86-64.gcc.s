# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/crc.c
crc_if:
        mov     rcx, rdx
        test    rdx, rdx
        je      .L1
        mov     rdx, rsi
        add     rcx, rsi
.L3:
        movzx   eax, BYTE PTR [rdx]
        xor     eax, edi
        rol     eax, 16
        mov     esi, eax
        and     eax, -16711936
        and     esi, 16711935
        shr     eax, 8
        sal     esi, 8
        or      eax, esi
        mov     esi, eax
        and     eax, -252645136
        and     esi, 252645135
        shr     eax, 4
        sal     esi, 4
        or      eax, esi
        mov     esi, eax
        and     eax, -858993460
        and     esi, 858993459
        shr     eax, 2
        sal     esi, 2
        or      eax, esi
        mov     esi, eax
        and     eax, -1431655766
        and     esi, 1431655765
        shr     eax
        add     esi, esi
        or      eax, esi
        mov     esi, eax
        sal     eax, 8
        shr     esi, 24
        lea     esi, [0+rsi*4]
        xor     eax, DWORD PTR .LC0[rsi]
        rol     eax, 16
        mov     esi, eax
        and     eax, -16711936
        and     esi, 16711935
        shr     eax, 8
        sal     esi, 8
        or      eax, esi
        mov     esi, eax
        and     esi, 252645135
        sal     esi, 4
        and     eax, -252645136
        add     rdx, 1
        shr     eax, 4
        or      eax, esi
        mov     esi, eax
        and     eax, -858993460
        and     esi, 858993459
        shr     eax, 2
        sal     esi, 2
        or      eax, esi
        mov     edi, eax
        and     eax, -1431655766
        and     edi, 1431655765
        shr     eax
        add     edi, edi
        or      edi, eax
        cmp     rcx, rdx
        jne     .L3
.L1:
        mov     eax, edi
        ret
.LC0:
        .long   0
        .long   79764919
        .long   159529838
        .long   222504665
        .long   319059676
        .long   398814059
        .long   445009330
        .long   507990021
        .long   638119352
        .long   583659535
        .long   797628118
        .long   726387553
        .long   890018660
        .long   835552979
        .long   1015980042
        .long   944750013
        .long   1276238704
        .long   1221641927
        .long   1167319070
        .long   1095957929
        .long   1595256236
        .long   1540665371
        .long   1452775106
        .long   1381403509
        .long   1780037320
        .long   1859660671
        .long   1671105958
        .long   1733955601
        .long   2031960084
        .long   2111593891
        .long   1889500026
        .long   1952343757
