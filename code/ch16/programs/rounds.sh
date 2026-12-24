# How many rounds of a loop with a fixed count does a compiler write out?
# The count grows until a jump is left in the function.
largest() {
    n=1
    while [ $n -lt 100 ]; do
        cat > t.c <<END
#include <stdint.h>
void f(uint8_t *restrict out, const uint8_t *restrict in,
       const uint8_t table[restrict 256])
{ for (int i = 0; i < $((n + 1)); i++) out[i] = table[in[i]]; }
END
        "$@" -S t.c -o t.s || exit 1
        grep -qE '^\s+(j[a-z]+|b\.?(ne|eq|lo|hi|cc|cs|lt|gt)|cbn?z|tbn?z)\s' t.s && break
        n=$((n + 1))
    done
    echo "$*: $n"
}
largest gcc -O2
largest gcc -O3
largest clang -O2
largest clang -O3
largest clang -Os
