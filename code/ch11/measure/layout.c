/* One field out of eight, as structs and as arrays, then a packed struct
 * against a padded one, then a counter in a bit field. */
#include "../../common/bench.h"

struct particle { float x, y, z, vx, vy, vz, mass; int id; };
struct particles { float *x, *y, *z, *vx, *vy, *vz, *mass; int *id; };
void move_structs(struct particle *, float, int), move_arrays(const struct particles *, float, int);

// ANCHOR: packed
struct padded { char kind; int value; };
struct __attribute__((packed)) packed { char kind; int value; };
// ANCHOR_END: packed

static struct particle *structs;
static struct particles arrays;
static struct padded *wide;
static struct packed *tight;
static int n, repeat;
static volatile unsigned sink;

static void by_structs(void *u) { (void)u; for (int r = 0; r < repeat; r++) move_structs(structs, 0, n); }
static void by_arrays(void *u) { (void)u; for (int r = 0; r < repeat; r++) move_arrays(&arrays, 0, n); }

// ANCHOR: sums
static void sum_padded(void *unused)
{
    (void)unused;
    for (int r = 0; r < repeat; r++) {
        unsigned sum = 0;
        for (int i = 0; i < n; i++)
            sum += (unsigned)wide[i].value;
        sink = sum;
    }
}
// ANCHOR_END: sums

static void sum_packed(void *unused)
{
    (void)unused;
    for (int r = 0; r < repeat; r++) {
        unsigned sum = 0;
        for (int i = 0; i < n; i++)
            sum += (unsigned)tight[i].value;
        sink = sum;
    }
}

int main(void)
{
    enum { MOST = 4000000 };
    static const int sizes[] = {1000, 100000, MOST};
    structs = calloc(MOST, sizeof *structs);
    arrays.x = calloc(MOST, sizeof(float));
    arrays.vx = calloc(MOST, sizeof(float));
    wide = calloc(MOST, sizeof *wide);
    tight = calloc(MOST, sizeof *tight);
    for (int i = 0; i < MOST; i++) {
        structs[i].vx = arrays.vx[i] = 1;
        structs[i].x = arrays.x[i] = 1;
        wide[i].value = tight[i].value = i;
    }
    bench_header();
    for (int k = 0; k < 3; k++) {
        char name[40];
        n = sizes[k], repeat = n == MOST ? 1 : 1000000 / n;
        double count = (double)n * repeat;
        snprintf(name, sizeof name, "structs, n = %d", n), bench(name, by_structs, 0, count);
        snprintf(name, sizeof name, "arrays, n = %d", n), bench(name, by_arrays, 0, count);
        snprintf(name, sizeof name, "padded, n = %d", n), bench(name, sum_padded, 0, count);
        snprintf(name, sizeof name, "packed, n = %d", n), bench(name, sum_packed, 0, count);
    }
}
