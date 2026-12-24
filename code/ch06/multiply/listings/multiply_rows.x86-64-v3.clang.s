# Clang 23.1.8, x86-64-v3
# clang -std=c17 -O3 -march=x86-64-v3 -S -masm=intel c/multiply.c
multiply_rows:
        push    rbp
        push    r15
        push    r14
        push    r13
        push    r12
        push    rbx
        sub     rsp, 1640
        mov     rbx, rdx
        mov     r14, rsi
        mov     r15, rdi
        add     rbx, 2016
        xor     r13d, r13d
.LBB1_1:
        mov     rbp, r13
        shl     rbp, 11
        lea     r12, [r15 + rbp]
        mov     edx, 2048
        mov     rdi, r12
        xor     esi, esi
        vzeroupper
        call    memset@PLT
        vmovups ymm15, ymmword ptr [r15 + rbp]
        vmovups ymm14, ymmword ptr [r15 + rbp + 32]
        vmovups ymm13, ymmword ptr [r15 + rbp + 64]
        vmovups ymm12, ymmword ptr [r15 + rbp + 96]
        vmovups ymm11, ymmword ptr [r15 + rbp + 128]
        vmovups ymm10, ymmword ptr [r15 + rbp + 160]
        vmovups ymm9, ymmword ptr [r15 + rbp + 192]
        vmovups ymm8, ymmword ptr [r15 + rbp + 224]
        vmovups ymm7, ymmword ptr [r15 + rbp + 256]
        vmovups ymm6, ymmword ptr [r15 + rbp + 288]
        vmovups ymm5, ymmword ptr [r15 + rbp + 320]
        vmovups ymm4, ymmword ptr [r15 + rbp + 352]
        vmovups ymm3, ymmword ptr [r15 + rbp + 384]
        vmovups ymm2, ymmword ptr [r15 + rbp + 416]
        vmovups ymm0, ymmword ptr [r15 + rbp + 448]
        vmovups ymmword ptr [rsp + 1504], ymm0
        vmovups ymm0, ymmword ptr [r15 + rbp + 480]
        vmovups ymmword ptr [rsp + 1568], ymm0
        mov     rax, rbx
        xor     ecx, ecx
        vmovups ymm0, ymmword ptr [r15 + rbp + 512]
        vmovups ymmword ptr [rsp], ymm0
        vmovups ymm0, ymmword ptr [r15 + rbp + 544]
        vmovups ymmword ptr [rsp + 32], ymm0
        vmovups ymm0, ymmword ptr [r15 + rbp + 576]
        vmovups ymmword ptr [rsp + 64], ymm0
        vmovups ymm0, ymmword ptr [r15 + rbp + 608]
        vmovups ymmword ptr [rsp + 96], ymm0
        vmovups ymm0, ymmword ptr [r15 + rbp + 640]
        vmovups ymmword ptr [rsp + 128], ymm0
        vmovups ymm0, ymmword ptr [r15 + rbp + 672]
        vmovups ymmword ptr [rsp + 160], ymm0
        vmovups ymm0, ymmword ptr [r15 + rbp + 704]
        vmovups ymmword ptr [rsp + 192], ymm0
        vmovups ymm0, ymmword ptr [r15 + rbp + 736]
        vmovups ymmword ptr [rsp + 224], ymm0
        vmovups ymm0, ymmword ptr [r15 + rbp + 768]
        vmovups ymmword ptr [rsp + 256], ymm0
        vmovups ymm0, ymmword ptr [r15 + rbp + 800]
        vmovups ymmword ptr [rsp + 288], ymm0
        vmovups ymm0, ymmword ptr [r15 + rbp + 832]
        vmovups ymmword ptr [rsp + 320], ymm0
        vmovups ymm0, ymmword ptr [r15 + rbp + 864]
        vmovups ymmword ptr [rsp + 352], ymm0
        vmovups ymm0, ymmword ptr [r15 + rbp + 896]
        vmovups ymmword ptr [rsp + 384], ymm0
        vmovups ymm0, ymmword ptr [r15 + rbp + 928]
        vmovups ymmword ptr [rsp + 416], ymm0
        vmovups ymm0, ymmword ptr [r15 + rbp + 960]
        vmovups ymmword ptr [rsp + 448], ymm0
        vmovups ymm0, ymmword ptr [r15 + rbp + 992]
        vmovups ymmword ptr [rsp + 480], ymm0
        vmovups ymm0, ymmword ptr [r15 + rbp + 1024]
        vmovups ymmword ptr [rsp + 512], ymm0
        vmovups ymm0, ymmword ptr [r15 + rbp + 1056]
        vmovups ymmword ptr [rsp + 544], ymm0
        vmovups ymm0, ymmword ptr [r15 + rbp + 1088]
        vmovups ymmword ptr [rsp + 576], ymm0
        vmovups ymm0, ymmword ptr [r15 + rbp + 1120]
        vmovups ymmword ptr [rsp + 608], ymm0
        vmovups ymm0, ymmword ptr [r15 + rbp + 1152]
        vmovups ymmword ptr [rsp + 640], ymm0
        vmovups ymm0, ymmword ptr [r15 + rbp + 1184]
        vmovups ymmword ptr [rsp + 672], ymm0
        vmovups ymm0, ymmword ptr [r15 + rbp + 1216]
        vmovups ymmword ptr [rsp + 704], ymm0
        vmovups ymm0, ymmword ptr [r15 + rbp + 1248]
        vmovups ymmword ptr [rsp + 736], ymm0
        vmovups ymm0, ymmword ptr [r15 + rbp + 1280]
        vmovups ymmword ptr [rsp + 768], ymm0
        vmovups ymm0, ymmword ptr [r15 + rbp + 1312]
        vmovups ymmword ptr [rsp + 800], ymm0
        vmovups ymm0, ymmword ptr [r15 + rbp + 1344]
        vmovups ymmword ptr [rsp + 832], ymm0
        vmovups ymm0, ymmword ptr [r15 + rbp + 1376]
        vmovups ymmword ptr [rsp + 864], ymm0
        vmovups ymm0, ymmword ptr [r15 + rbp + 1408]
        vmovups ymmword ptr [rsp + 896], ymm0
        vmovups ymm0, ymmword ptr [r15 + rbp + 1440]
        vmovups ymmword ptr [rsp + 928], ymm0
        vmovups ymm0, ymmword ptr [r15 + rbp + 1472]
        vmovups ymmword ptr [rsp + 960], ymm0
        vmovups ymm0, ymmword ptr [r15 + rbp + 1504]
        vmovups ymmword ptr [rsp + 992], ymm0
        vmovups ymm0, ymmword ptr [r15 + rbp + 1536]
        vmovups ymmword ptr [rsp + 1024], ymm0
        vmovups ymm0, ymmword ptr [r15 + rbp + 1568]
        vmovups ymmword ptr [rsp + 1056], ymm0
        vmovups ymm0, ymmword ptr [r15 + rbp + 1600]
        vmovups ymmword ptr [rsp + 1088], ymm0
        vmovups ymm0, ymmword ptr [r15 + rbp + 1632]
        vmovups ymmword ptr [rsp + 1120], ymm0
        vmovups ymm0, ymmword ptr [r15 + rbp + 1664]
        vmovups ymmword ptr [rsp + 1152], ymm0
        vmovups ymm0, ymmword ptr [r15 + rbp + 1696]
        vmovups ymmword ptr [rsp + 1184], ymm0
        vmovups ymm0, ymmword ptr [r15 + rbp + 1728]
        vmovups ymmword ptr [rsp + 1216], ymm0
        vmovups ymm0, ymmword ptr [r15 + rbp + 1760]
        vmovups ymmword ptr [rsp + 1248], ymm0
        vmovups ymm0, ymmword ptr [r15 + rbp + 1792]
        vmovups ymmword ptr [rsp + 1280], ymm0
        vmovups ymm0, ymmword ptr [r15 + rbp + 1824]
        vmovups ymmword ptr [rsp + 1312], ymm0
        vmovups ymm0, ymmword ptr [r15 + rbp + 1856]
        vmovups ymmword ptr [rsp + 1344], ymm0
        vmovups ymm0, ymmword ptr [r15 + rbp + 1888]
        vmovups ymmword ptr [rsp + 1376], ymm0
        vmovups ymm0, ymmword ptr [r15 + rbp + 1920]
        vmovups ymmword ptr [rsp + 1408], ymm0
        vmovups ymm0, ymmword ptr [r15 + rbp + 1952]
        vmovups ymmword ptr [rsp + 1440], ymm0
        vmovups ymm0, ymmword ptr [r15 + rbp + 1984]
        vmovups ymmword ptr [rsp + 1472], ymm0
        vmovups ymm0, ymmword ptr [r15 + rbp + 2016]
        vmovups ymmword ptr [rsp + 1536], ymm0
.LBB1_2:
        vbroadcastss ymm0, dword ptr [r14 + 4*rcx]
        vfmadd231ps ymm15, ymm0, ymmword ptr [rax - 2016]
        vmovups ymmword ptr [rsp + 1600], ymm15
        vfmadd231ps ymm14, ymm0, ymmword ptr [rax - 1984]
        vfmadd231ps ymm13, ymm0, ymmword ptr [rax - 1952]
        vfmadd231ps ymm12, ymm0, ymmword ptr [rax - 1920]
        vfmadd231ps ymm11, ymm0, ymmword ptr [rax - 1888]
        vfmadd231ps ymm10, ymm0, ymmword ptr [rax - 1856]
        vfmadd231ps ymm9, ymm0, ymmword ptr [rax - 1824]
        vfmadd231ps ymm8, ymm0, ymmword ptr [rax - 1792]
        vfmadd231ps ymm7, ymm0, ymmword ptr [rax - 1760]
        vfmadd231ps ymm6, ymm0, ymmword ptr [rax - 1728]
        vfmadd231ps ymm5, ymm0, ymmword ptr [rax - 1696]
        vfmadd231ps ymm4, ymm0, ymmword ptr [rax - 1664]
        vfmadd231ps ymm3, ymm0, ymmword ptr [rax - 1632]
        vfmadd231ps ymm2, ymm0, ymmword ptr [rax - 1600]
        vmovups ymm1, ymmword ptr [rsp + 1504]
        vfmadd231ps ymm1, ymm0, ymmword ptr [rax - 1568]
        vmovups ymmword ptr [rsp + 1504], ymm1
        vmovaps ymm15, ymm14
        vmovaps ymm14, ymm13
        vmovaps ymm13, ymm12
        vmovaps ymm12, ymm11
        vmovaps ymm11, ymm10
        vmovaps ymm10, ymm9
        vmovaps ymm9, ymm8
        vmovaps ymm8, ymm7
        vmovaps ymm7, ymm6
        vmovaps ymm6, ymm5
        vmovaps ymm5, ymm4
        vmovups ymm1, ymmword ptr [rsp + 1568]
        vfmadd231ps ymm1, ymm0, ymmword ptr [rax - 1536]
        vmovups ymmword ptr [rsp + 1568], ymm1
        vmovaps ymm4, ymm5
        vmovaps ymm5, ymm6
        vmovaps ymm6, ymm7
        vmovaps ymm7, ymm8
        vmovaps ymm8, ymm9
        vmovaps ymm9, ymm10
        vmovaps ymm10, ymm11
        vmovaps ymm11, ymm12
        vmovaps ymm12, ymm13
        vmovaps ymm13, ymm14
        vmovaps ymm14, ymm15
        vmovups ymm15, ymmword ptr [rsp + 1600]
        vmovups ymm1, ymmword ptr [rsp]
        vfmadd231ps ymm1, ymm0, ymmword ptr [rax - 1504]
        vmovups ymmword ptr [rsp], ymm1
        vmovups ymm1, ymmword ptr [rsp + 32]
        vfmadd231ps ymm1, ymm0, ymmword ptr [rax - 1472]
        vmovups ymmword ptr [rsp + 32], ymm1
        vmovups ymm1, ymmword ptr [rsp + 64]
        vfmadd231ps ymm1, ymm0, ymmword ptr [rax - 1440]
        vmovups ymmword ptr [rsp + 64], ymm1
        vmovups ymm1, ymmword ptr [rsp + 96]
        vfmadd231ps ymm1, ymm0, ymmword ptr [rax - 1408]
        vmovups ymmword ptr [rsp + 96], ymm1
        vmovups ymm1, ymmword ptr [rsp + 128]
        vfmadd231ps ymm1, ymm0, ymmword ptr [rax - 1376]
        vmovups ymmword ptr [rsp + 128], ymm1
        vmovups ymm1, ymmword ptr [rsp + 160]
        vfmadd231ps ymm1, ymm0, ymmword ptr [rax - 1344]
        vmovups ymmword ptr [rsp + 160], ymm1
        vmovups ymm1, ymmword ptr [rsp + 192]
        vfmadd231ps ymm1, ymm0, ymmword ptr [rax - 1312]
        vmovups ymmword ptr [rsp + 192], ymm1
        vmovups ymm1, ymmword ptr [rsp + 224]
        vfmadd231ps ymm1, ymm0, ymmword ptr [rax - 1280]
        vmovups ymmword ptr [rsp + 224], ymm1
        vmovups ymm1, ymmword ptr [rsp + 256]
        vfmadd231ps ymm1, ymm0, ymmword ptr [rax - 1248]
        vmovups ymmword ptr [rsp + 256], ymm1
        vmovups ymm1, ymmword ptr [rsp + 288]
        vfmadd231ps ymm1, ymm0, ymmword ptr [rax - 1216]
        vmovups ymmword ptr [rsp + 288], ymm1
        vmovups ymm1, ymmword ptr [rsp + 320]
        vfmadd231ps ymm1, ymm0, ymmword ptr [rax - 1184]
        vmovups ymmword ptr [rsp + 320], ymm1
        vmovups ymm1, ymmword ptr [rsp + 352]
        vfmadd231ps ymm1, ymm0, ymmword ptr [rax - 1152]
        vmovups ymmword ptr [rsp + 352], ymm1
        vmovups ymm1, ymmword ptr [rsp + 384]
        vfmadd231ps ymm1, ymm0, ymmword ptr [rax - 1120]
        vmovups ymmword ptr [rsp + 384], ymm1
        vmovups ymm1, ymmword ptr [rsp + 416]
        vfmadd231ps ymm1, ymm0, ymmword ptr [rax - 1088]
        vmovups ymmword ptr [rsp + 416], ymm1
        vmovups ymm1, ymmword ptr [rsp + 448]
        vfmadd231ps ymm1, ymm0, ymmword ptr [rax - 1056]
        vmovups ymmword ptr [rsp + 448], ymm1
        vmovups ymm1, ymmword ptr [rsp + 480]
        vfmadd231ps ymm1, ymm0, ymmword ptr [rax - 1024]
        vmovups ymmword ptr [rsp + 480], ymm1
        vmovups ymm1, ymmword ptr [rsp + 512]
        vfmadd231ps ymm1, ymm0, ymmword ptr [rax - 992]
        vmovups ymmword ptr [rsp + 512], ymm1
        vmovups ymm1, ymmword ptr [rsp + 544]
        vfmadd231ps ymm1, ymm0, ymmword ptr [rax - 960]
        vmovups ymmword ptr [rsp + 544], ymm1
        vmovups ymm1, ymmword ptr [rsp + 576]
        vfmadd231ps ymm1, ymm0, ymmword ptr [rax - 928]
        vmovups ymmword ptr [rsp + 576], ymm1
        vmovups ymm1, ymmword ptr [rsp + 608]
        vfmadd231ps ymm1, ymm0, ymmword ptr [rax - 896]
        vmovups ymmword ptr [rsp + 608], ymm1
        vmovups ymm1, ymmword ptr [rsp + 640]
        vfmadd231ps ymm1, ymm0, ymmword ptr [rax - 864]
        vmovups ymmword ptr [rsp + 640], ymm1
        vmovups ymm1, ymmword ptr [rsp + 672]
        vfmadd231ps ymm1, ymm0, ymmword ptr [rax - 832]
        vmovups ymmword ptr [rsp + 672], ymm1
        vmovups ymm1, ymmword ptr [rsp + 704]
        vfmadd231ps ymm1, ymm0, ymmword ptr [rax - 800]
        vmovups ymmword ptr [rsp + 704], ymm1
        vmovups ymm1, ymmword ptr [rsp + 736]
        vfmadd231ps ymm1, ymm0, ymmword ptr [rax - 768]
        vmovups ymmword ptr [rsp + 736], ymm1
        vmovups ymm1, ymmword ptr [rsp + 768]
        vfmadd231ps ymm1, ymm0, ymmword ptr [rax - 736]
        vmovups ymmword ptr [rsp + 768], ymm1
        vmovups ymm1, ymmword ptr [rsp + 800]
        vfmadd231ps ymm1, ymm0, ymmword ptr [rax - 704]
        vmovups ymmword ptr [rsp + 800], ymm1
        vmovups ymm1, ymmword ptr [rsp + 832]
        vfmadd231ps ymm1, ymm0, ymmword ptr [rax - 672]
        vmovups ymmword ptr [rsp + 832], ymm1
        vmovups ymm1, ymmword ptr [rsp + 864]
        vfmadd231ps ymm1, ymm0, ymmword ptr [rax - 640]
        vmovups ymmword ptr [rsp + 864], ymm1
        vmovups ymm1, ymmword ptr [rsp + 896]
        vfmadd231ps ymm1, ymm0, ymmword ptr [rax - 608]
        vmovups ymmword ptr [rsp + 896], ymm1
        vmovups ymm1, ymmword ptr [rsp + 928]
        vfmadd231ps ymm1, ymm0, ymmword ptr [rax - 576]
        vmovups ymmword ptr [rsp + 928], ymm1
        vmovups ymm1, ymmword ptr [rsp + 960]
        vfmadd231ps ymm1, ymm0, ymmword ptr [rax - 544]
        vmovups ymmword ptr [rsp + 960], ymm1
        vmovups ymm1, ymmword ptr [rsp + 992]
        vfmadd231ps ymm1, ymm0, ymmword ptr [rax - 512]
        vmovups ymmword ptr [rsp + 992], ymm1
        vmovups ymm1, ymmword ptr [rsp + 1024]
        vfmadd231ps ymm1, ymm0, ymmword ptr [rax - 480]
        vmovups ymmword ptr [rsp + 1024], ymm1
        vmovups ymm1, ymmword ptr [rsp + 1056]
        vfmadd231ps ymm1, ymm0, ymmword ptr [rax - 448]
        vmovups ymmword ptr [rsp + 1056], ymm1
        vmovups ymm1, ymmword ptr [rsp + 1088]
        vfmadd231ps ymm1, ymm0, ymmword ptr [rax - 416]
        vmovups ymmword ptr [rsp + 1088], ymm1
        vmovups ymm1, ymmword ptr [rsp + 1120]
        vfmadd231ps ymm1, ymm0, ymmword ptr [rax - 384]
        vmovups ymmword ptr [rsp + 1120], ymm1
        vmovups ymm1, ymmword ptr [rsp + 1152]
        vfmadd231ps ymm1, ymm0, ymmword ptr [rax - 352]
        vmovups ymmword ptr [rsp + 1152], ymm1
        vmovups ymm1, ymmword ptr [rsp + 1184]
        vfmadd231ps ymm1, ymm0, ymmword ptr [rax - 320]
        vmovups ymmword ptr [rsp + 1184], ymm1
        vmovups ymm1, ymmword ptr [rsp + 1216]
        vfmadd231ps ymm1, ymm0, ymmword ptr [rax - 288]
        vmovups ymmword ptr [rsp + 1216], ymm1
        vmovups ymm1, ymmword ptr [rsp + 1248]
        vfmadd231ps ymm1, ymm0, ymmword ptr [rax - 256]
        vmovups ymmword ptr [rsp + 1248], ymm1
        vmovups ymm1, ymmword ptr [rsp + 1280]
        vfmadd231ps ymm1, ymm0, ymmword ptr [rax - 224]
        vmovups ymmword ptr [rsp + 1280], ymm1
        vmovups ymm1, ymmword ptr [rsp + 1312]
        vfmadd231ps ymm1, ymm0, ymmword ptr [rax - 192]
        vmovups ymmword ptr [rsp + 1312], ymm1
        vmovups ymm1, ymmword ptr [rsp + 1344]
        vfmadd231ps ymm1, ymm0, ymmword ptr [rax - 160]
        vmovups ymmword ptr [rsp + 1344], ymm1
        vmovups ymm1, ymmword ptr [rsp + 1376]
        vfmadd231ps ymm1, ymm0, ymmword ptr [rax - 128]
        vmovups ymmword ptr [rsp + 1376], ymm1
        vmovups ymm1, ymmword ptr [rsp + 1408]
        vfmadd231ps ymm1, ymm0, ymmword ptr [rax - 96]
        vmovups ymmword ptr [rsp + 1408], ymm1
        vmovups ymm1, ymmword ptr [rsp + 1440]
        vfmadd231ps ymm1, ymm0, ymmword ptr [rax - 64]
        vmovups ymmword ptr [rsp + 1440], ymm1
        vmovups ymm1, ymmword ptr [rsp + 1472]
        vfmadd231ps ymm1, ymm0, ymmword ptr [rax - 32]
        vmovups ymmword ptr [rsp + 1472], ymm1
        vmovups ymm1, ymmword ptr [rsp + 1536]
        vfmadd231ps ymm1, ymm0, ymmword ptr [rax]
        vmovups ymmword ptr [rsp + 1536], ymm1
        inc     rcx
        add     rax, 2048
        cmp     rcx, 512
        jne     .LBB1_2
        vmovups ymmword ptr [r12], ymm15
        vmovups ymmword ptr [r12 + 32], ymm14
        vmovups ymmword ptr [r12 + 64], ymm13
        vmovups ymmword ptr [r12 + 96], ymm12
        vmovups ymmword ptr [r12 + 128], ymm11
        vmovups ymmword ptr [r12 + 160], ymm10
        vmovups ymmword ptr [r12 + 192], ymm9
        vmovups ymmword ptr [r12 + 224], ymm8
        vmovups ymmword ptr [r12 + 256], ymm7
        vmovups ymmword ptr [r12 + 288], ymm6
        vmovups ymmword ptr [r12 + 320], ymm5
        vmovups ymmword ptr [r12 + 352], ymm4
        vmovups ymmword ptr [r12 + 384], ymm3
        vmovups ymmword ptr [r12 + 416], ymm2
        vmovups ymm0, ymmword ptr [rsp + 1504]
        vmovups ymmword ptr [r12 + 448], ymm0
        vmovups ymm0, ymmword ptr [rsp + 1568]
        vmovups ymmword ptr [r12 + 480], ymm0
        vmovups ymm0, ymmword ptr [rsp]
        vmovups ymmword ptr [r12 + 512], ymm0
        vmovups ymm0, ymmword ptr [rsp + 32]
        vmovups ymmword ptr [r12 + 544], ymm0
        vmovups ymm0, ymmword ptr [rsp + 64]
        vmovups ymmword ptr [r12 + 576], ymm0
        vmovups ymm0, ymmword ptr [rsp + 96]
        vmovups ymmword ptr [r12 + 608], ymm0
        vmovups ymm0, ymmword ptr [rsp + 128]
        vmovups ymmword ptr [r12 + 640], ymm0
        vmovups ymm0, ymmword ptr [rsp + 160]
        vmovups ymmword ptr [r12 + 672], ymm0
        vmovups ymm0, ymmword ptr [rsp + 192]
        vmovups ymmword ptr [r12 + 704], ymm0
        vmovups ymm0, ymmword ptr [rsp + 224]
        vmovups ymmword ptr [r12 + 736], ymm0
        vmovups ymm0, ymmword ptr [rsp + 256]
        vmovups ymmword ptr [r12 + 768], ymm0
        vmovups ymm0, ymmword ptr [rsp + 288]
        vmovups ymmword ptr [r12 + 800], ymm0
        vmovups ymm0, ymmword ptr [rsp + 320]
        vmovups ymmword ptr [r12 + 832], ymm0
        vmovups ymm0, ymmword ptr [rsp + 352]
        vmovups ymmword ptr [r12 + 864], ymm0
        vmovups ymm0, ymmword ptr [rsp + 384]
        vmovups ymmword ptr [r12 + 896], ymm0
        vmovups ymm0, ymmword ptr [rsp + 416]
        vmovups ymmword ptr [r12 + 928], ymm0
        vmovups ymm0, ymmword ptr [rsp + 448]
        vmovups ymmword ptr [r12 + 960], ymm0
        vmovups ymm0, ymmword ptr [rsp + 480]
        vmovups ymmword ptr [r12 + 992], ymm0
        vmovups ymm0, ymmword ptr [rsp + 512]
        vmovups ymmword ptr [r12 + 1024], ymm0
        vmovups ymm0, ymmword ptr [rsp + 544]
        vmovups ymmword ptr [r12 + 1056], ymm0
        vmovups ymm0, ymmword ptr [rsp + 576]
        vmovups ymmword ptr [r12 + 1088], ymm0
        vmovups ymm0, ymmword ptr [rsp + 608]
        vmovups ymmword ptr [r12 + 1120], ymm0
        vmovups ymm0, ymmword ptr [rsp + 640]
        vmovups ymmword ptr [r12 + 1152], ymm0
        vmovups ymm0, ymmword ptr [rsp + 672]
        vmovups ymmword ptr [r12 + 1184], ymm0
        vmovups ymm0, ymmword ptr [rsp + 704]
        vmovups ymmword ptr [r12 + 1216], ymm0
        vmovups ymm0, ymmword ptr [rsp + 736]
        vmovups ymmword ptr [r12 + 1248], ymm0
        vmovups ymm0, ymmword ptr [rsp + 768]
        vmovups ymmword ptr [r12 + 1280], ymm0
        vmovups ymm0, ymmword ptr [rsp + 800]
        vmovups ymmword ptr [r12 + 1312], ymm0
        vmovups ymm0, ymmword ptr [rsp + 832]
        vmovups ymmword ptr [r12 + 1344], ymm0
        vmovups ymm0, ymmword ptr [rsp + 864]
        vmovups ymmword ptr [r12 + 1376], ymm0
        vmovups ymm0, ymmword ptr [rsp + 896]
        vmovups ymmword ptr [r12 + 1408], ymm0
        vmovups ymm0, ymmword ptr [rsp + 928]
        vmovups ymmword ptr [r12 + 1440], ymm0
        vmovups ymm0, ymmword ptr [rsp + 960]
        vmovups ymmword ptr [r12 + 1472], ymm0
        vmovups ymm0, ymmword ptr [rsp + 992]
        vmovups ymmword ptr [r12 + 1504], ymm0
        vmovups ymm0, ymmword ptr [rsp + 1024]
        vmovups ymmword ptr [r12 + 1536], ymm0
        vmovups ymm0, ymmword ptr [rsp + 1056]
        vmovups ymmword ptr [r12 + 1568], ymm0
        vmovups ymm0, ymmword ptr [rsp + 1088]
        vmovups ymmword ptr [r12 + 1600], ymm0
        vmovups ymm0, ymmword ptr [rsp + 1120]
        vmovups ymmword ptr [r12 + 1632], ymm0
        vmovups ymm0, ymmword ptr [rsp + 1152]
        vmovups ymmword ptr [r12 + 1664], ymm0
        vmovups ymm0, ymmword ptr [rsp + 1184]
        vmovups ymmword ptr [r12 + 1696], ymm0
        vmovups ymm0, ymmword ptr [rsp + 1216]
        vmovups ymmword ptr [r12 + 1728], ymm0
        vmovups ymm0, ymmword ptr [rsp + 1248]
        vmovups ymmword ptr [r12 + 1760], ymm0
        vmovups ymm0, ymmword ptr [rsp + 1280]
        vmovups ymmword ptr [r12 + 1792], ymm0
        vmovups ymm0, ymmword ptr [rsp + 1312]
        vmovups ymmword ptr [r12 + 1824], ymm0
        vmovups ymm0, ymmword ptr [rsp + 1344]
        vmovups ymmword ptr [r12 + 1856], ymm0
        vmovups ymm0, ymmword ptr [rsp + 1376]
        vmovups ymmword ptr [r12 + 1888], ymm0
        vmovups ymm0, ymmword ptr [rsp + 1408]
        vmovups ymmword ptr [r12 + 1920], ymm0
        vmovups ymm0, ymmword ptr [rsp + 1440]
        vmovups ymmword ptr [r12 + 1952], ymm0
        vmovups ymm0, ymmword ptr [rsp + 1472]
        vmovups ymmword ptr [r12 + 1984], ymm0
        vmovups ymm0, ymmword ptr [rsp + 1536]
        vmovups ymmword ptr [r12 + 2016], ymm0
        inc     r13
        add     r14, 2048
        cmp     r13, 512
        jne     .LBB1_1
        add     rsp, 1640
        pop     rbx
        pop     r12
        pop     r13
        pop     r14
        pop     r15
        pop     rbp
        vzeroupper
        ret
