// ANCHOR: pair
void saxpy(float *y, const float *x, float a, int n)
{
    for (int i = 0; i < n; i++)
        y[i] += a * x[i];
}

void saxpy_restrict(float *restrict y, const float *restrict x,
                    float a, int n)
{
    for (int i = 0; i < n; i++)
        y[i] += a * x[i];
}
// ANCHOR_END: pair

// ANCHOR: many
struct arrays { float *p[8]; };

void sum_of_seven(const struct arrays *s, int n)
{
    for (int i = 0; i < n; i++)
        s->p[0][i] = s->p[1][i] + s->p[2][i] + s->p[3][i] + s->p[4][i]
                   + s->p[5][i] + s->p[6][i] + s->p[7][i];
}
// ANCHOR_END: many

// ANCHOR: jump
void scatter(float *y, const float *x, const int *at, int n)
{
    for (int i = 0; i < n; i++)
        y[at[i]] += x[i];
}
// ANCHOR_END: jump
