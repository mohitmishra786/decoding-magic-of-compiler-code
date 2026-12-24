/* Exercise 3: a loop that reads and writes rows of an image. The run-time check
 * of the compiler compares every pair of rows that might overlap. With this many
 * rows GCC gives up and keeps the loop scalar. The rows never overlap. Change the
 * function so that GCC and Clang vectorise the loop. The struct stays as it is. */
struct rows {
    unsigned *out[4];
    const unsigned *in[4];
};

void blend(const struct rows *r, int n)
{
    for (int i = 0; i < n; i++) {
        r->out[0][i] = r->in[0][i] + r->in[1][i];
        r->out[1][i] = r->in[1][i] + r->in[2][i];
        r->out[2][i] = r->in[2][i] + r->in[3][i];
        r->out[3][i] = r->in[3][i] + r->in[0][i];
    }
}
