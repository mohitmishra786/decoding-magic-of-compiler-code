/* The time of one load when each address depends on the load before it. The
 * elements lie on separate 64-byte lines and are visited in random order. */
#include "../../common/bench.h"

enum { STEPS = 1000000, LINE = 16 };
static unsigned *next;
static volatile unsigned sink;

unsigned follow(const unsigned *next, unsigned at, int steps);

static void chase(void *unused)
{
    (void)unused;
    sink = follow(next, sink, STEPS);
}

int main(void)
{
    static const int kib[] = {16, 32, 64, 256, 512, 1024, 2048, 8192, 32768, 131072, 262144};
    next = aligned_alloc(4096, (size_t)262144 * 1024);
    unsigned *order = malloc((size_t)262144 * 1024 / 64 * sizeof *order);
    uint64_t state = 88172645463325252u;
    bench_header();
    for (int k = 0; k < 11; k++) {
        unsigned lines = (unsigned)kib[k] * 16;
        for (unsigned i = 0; i < lines; i++)
            order[i] = i;
        for (unsigned i = lines - 1; i > 0; i--) {
            state ^= state << 13, state ^= state >> 7, state ^= state << 17;
            unsigned j = (unsigned)(state % (i + 1)), t = order[i];
            order[i] = order[j], order[j] = t;
        }
        for (unsigned i = 0; i < lines; i++)
            next[order[i] * LINE] = order[(i + 1) % lines] * LINE;
        sink = order[0] * LINE;
        char name[40];
        snprintf(name, sizeof name, "%d KiB", kib[k]);
        bench(name, chase, 0, STEPS);
    }
}
