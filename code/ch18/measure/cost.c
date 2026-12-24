/* What do the assumptions about overflow buy? Loops with an int as index. */
#include "../../common/bench.h"
int64_t sum_range(const int *, int, int);
void smooth(int *restrict, const int *restrict, int, int);
void shell_sort(int *, int);

enum { WIDTH = 64, HEIGHT = 64, N = WIDTH * HEIGHT };
static int in[N], out[N], work[N];
static volatile int64_t sink;

static void sums(void *unused) { (void)unused; sink = sum_range(in, 0, N); }
static void smooths(void *unused) { (void)unused; smooth(out, in, WIDTH, HEIGHT); sink = out[N / 2]; }
static void sorts(void *unused)
{
    (void)unused;
    memcpy(work, in, sizeof in);
    shell_sort(work, N);
    sink = work[0];
}

int main(int argc, char **argv)
{
    char name[64];
    uint32_t state = 1;
    for (int i = 0; i < N; i++) {
        state ^= state << 13, state ^= state >> 17, state ^= state << 5;
        in[i] = (int)(state >> 12);
    }
    if (argc < 2)
        return 1;
    if (strcmp(argv[1], "gcc") == 0)
        bench_header();
    snprintf(name, sizeof name, "%s, sum", argv[1]);
    bench(name, sums, 0, N);
    snprintf(name, sizeof name, "%s, smooth", argv[1]);
    bench(name, smooths, 0, N);
    snprintf(name, sizeof name, "%s, sort", argv[1]);
    bench(name, sorts, 0, N);
}
