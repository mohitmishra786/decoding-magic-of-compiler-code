/* The matrix product of code/ch14/tiles, timed once per run. */
#include "../../common/bench.h"
enum { N = 512 };
double a[N][N], b[N][N], c[N][N];
void multiply(void);
static void once(void *unused) { (void)unused; multiply(); }

int main(int count, char **arguments)
{
    for (int i = 0; i < N; i++)
        for (int j = 0; j < N; j++)
            a[i][j] = b[i][j] = 1e-3 * (i + j);
    bench(count > 1 ? arguments[1] : "multiply", once, 0, 1);
}
