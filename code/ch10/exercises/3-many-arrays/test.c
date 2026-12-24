#include "check.h"
struct rows {
    unsigned *out[4];
    const unsigned *in[4];
};
void blend(const struct rows *, int);

int main(void)
{
    static unsigned out[4][100], in[4][100];
    struct rows r;
    for (int k = 0; k < 4; k++) {
        r.out[k] = out[k];
        r.in[k] = in[k];
    }
    for (int n = 0; n <= 100; n++) {
        memset(out, 0, sizeof out);
        for (int i = 0; i < 400; i++)
            in[i / 100][i % 100] = random_u32();
        blend(&r, n);
        for (int k = 0; k < 4; k++)
            for (int i = 0; i < 100; i++)
                CHECK_SAME(out[k][i], i < n ? in[k][i] + in[(k + 1) % 4][i] : 0, n);
    }
    return 0;
}
