/* The two string loops for growing strings, and the helper in this file, in
 * another file, and in another file with link-time optimisation (-flto). */
#include "../../common/bench.h"

int count_spaces(const char *);
void replace_spaces(char *), replace_once(char *);
void adjust_here(unsigned *, int), adjust_there(unsigned *, int);

static char *text;
static unsigned *numbers;
static int repeat;
static volatile int sink;
enum { N = 4096, ROUNDS = 50 };

static void count(void *u) { (void)u; for (int r = 0; r < repeat; r++) sink = count_spaces(text); }
static void each_round(void *u) { (void)u; for (int r = 0; r < repeat; r++) replace_spaces(text); }
static void once(void *u) { (void)u; for (int r = 0; r < repeat; r++) replace_once(text); }
static void here(void *u) { (void)u; for (int r = 0; r < ROUNDS; r++) adjust_here(numbers, N); }
static void there(void *u) { (void)u; for (int r = 0; r < ROUNDS; r++) adjust_there(numbers, N); }

int main(void)
{
    text = malloc(100001);
    numbers = calloc(N, sizeof *numbers);
    bench_header();
    for (int n = 100; n <= 100000; n *= 10) {
        for (int i = 0; i < n; i++)
            text[i] = i % 7 ? 'x' : ' ';
        text[n] = 0;
        repeat = 100000 / n;
        char name[40];
        double all = (double)n * repeat;
        snprintf(name, sizeof name, "count, n = %d", n);
        bench(name, count, 0, all);
        snprintf(name, sizeof name, "replace, n = %d", n);
        bench(name, each_round, 0, all);
        snprintf(name, sizeof name, "replace once, n = %d", n);
        bench(name, once, 0, all);
    }
    bench("helper here", here, 0, (double)N * ROUNDS);
    bench("helper in another file", there, 0, (double)N * ROUNDS);
}
