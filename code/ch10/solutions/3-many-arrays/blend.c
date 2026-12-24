/* Two blocks are in the way. The pointers are read from *r in every round,
 * because as far as the loop is concerned a store might change them, and the
 * rows might overlap. A function with restrict parameters removes both. The
 * pointers are loaded once, for the call, and each promises that its row is
 * reached through it alone. The call is inlined and the promise stays.
 *
 * Common wrong answer: local variables with restrict. GCC 16.2 and Clang 23.1.8
 * take the promise from parameters only. Clang vectorises that version all the
 * same, because it accepts more tests at run time, and GCC keeps it scalar.
 * Another answer that works is four loops, one for each row that is written. Each
 * then has few enough pairs to test. */
struct rows {
    unsigned *out[4];
    const unsigned *in[4];
};

static void rows4(unsigned *restrict o0, unsigned *restrict o1,
                  unsigned *restrict o2, unsigned *restrict o3,
                  const unsigned *restrict i0, const unsigned *restrict i1,
                  const unsigned *restrict i2, const unsigned *restrict i3,
                  int n)
{
    for (int i = 0; i < n; i++) {
        o0[i] = i0[i] + i1[i];
        o1[i] = i1[i] + i2[i];
        o2[i] = i2[i] + i3[i];
        o3[i] = i3[i] + i0[i];
    }
}

void blend(const struct rows *r, int n)
{
    rows4(r->out[0], r->out[1], r->out[2], r->out[3],
          r->in[0], r->in[1], r->in[2], r->in[3], n);
}
