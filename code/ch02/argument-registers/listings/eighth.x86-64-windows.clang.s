# Clang 23.1.8, x86-64-windows
# clang -std=c17 -O2 --target=x86_64-pc-windows-msvc -S -masm=intel \
#   c/args.c
eighth:
        mov     eax, dword ptr [rsp + 64]
        ret
