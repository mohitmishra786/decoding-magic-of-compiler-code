/* The loops of chapter 16. ROUNDS says how often the unrolled ones are written out. */
#include "../../common/bench.h"

void clear(int *, size_t), clear_loop(int *, size_t);
int with_product(const int *, size_t, int, int), with_quotient(const int *, size_t, int, int);
int quotient_once(const int *, size_t, int, int);
void translate_by(uint8_t *restrict, const uint8_t *restrict, size_t, const uint8_t *restrict);
uint32_t hash_by(const uint8_t *, size_t), hash_groups(const uint8_t *, size_t);
uint32_t crc_if(uint32_t, const uint8_t *, size_t), crc_bits(uint32_t, const uint8_t *, size_t);
uint32_t crc_table(uint32_t, const uint8_t *, size_t, const uint32_t *);

enum { N = 4096, CALLS = 1024 };
static uint8_t in[N], out[N], table[256];
static uint32_t remainders[256];
static int numbers[N];
static volatile uint32_t sink;
static volatile int divisor = 7;

struct clearing { void (*f)(int *, size_t); size_t n; };
static void clears(void *p)
{
    struct clearing c = *(struct clearing *)p;
    for (int i = 0; i < CALLS; i++)
        c.f(numbers, c.n);
    sink = (uint32_t)numbers[0];
}
static void products(void *p) { sink = (uint32_t)((int (*)(const int *, size_t, int, int))(uintptr_t)p)(numbers, N, 1000, divisor); }
static void translates(void *p) { (void)p; translate_by(out, in, N, table); sink = out[9]; }
static void hashes(void *p) { sink = ((uint32_t (*)(const uint8_t *, size_t))(uintptr_t)p)(in, N); }
static void crcs(void *p) { sink = ((uint32_t (*)(uint32_t, const uint8_t *, size_t))(uintptr_t)p)(1, in, N); }
static void tables(void *p) { (void)p; sink = crc_table(1, in, N, remainders); }

int main(int argc, char **argv)
{
    uint32_t r = 1;
    for (int i = 0; i < 256; i++) {
        uint8_t byte = (uint8_t)i;
        table[i] = (uint8_t)(255 - i);
        remainders[i] = crc_bits(0, &byte, 1);
    }
    for (int i = 0; i < N; i++) {
        r = r * 1664525 + 1013904223;
        in[i] = (uint8_t)(r >> 20);
        numbers[i] = (int)(r >> 12) + 1;
    }
    if (argc > 1) {
        char name[40];
        snprintf(name, sizeof name, "translate, %s at a time", argv[1]);
        bench(name, translates, 0, N);
        snprintf(name, sizeof name, "hash, %s at a time", argv[1]);
        bench(name, hashes, (void *)(uintptr_t)hash_by, N);
        return 0;
    }
    bench_header();
    bench("product, moved out", products, (void *)(uintptr_t)with_product, N);
    bench("quotient, in the loop", products, (void *)(uintptr_t)with_quotient, N);
    bench("quotient, once", products, (void *)(uintptr_t)quotient_once, N);
    bench("hash, groups of 4", hashes, (void *)(uintptr_t)hash_groups, N);
    bench("crc, bit by bit", crcs, (void *)(uintptr_t)crc_bits, N);
    bench("crc, as compiled", crcs, (void *)(uintptr_t)crc_if, N);
    bench("crc, own table", tables, 0, N);
    for (size_t n = 1; n <= 256; n *= 4) {
        char name[40];
        struct clearing call = {clear, n}, loop = {clear_loop, n};
        snprintf(name, sizeof name, "clear %zu, memset", n);
        bench(name, clears, &call, CALLS);
        snprintf(name, sizeof name, "clear %zu, loop", n);
        bench(name, clears, &loop, CALLS);
    }
}
