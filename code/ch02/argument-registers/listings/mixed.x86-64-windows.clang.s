# Clang 23.1.8, x86-64-windows
# clang -std=c17 -O2 --target=x86_64-pc-windows-msvc -S -masm=intel \
#   c/args.c
mixed:
        movaps  xmm0, xmm3
        ret
