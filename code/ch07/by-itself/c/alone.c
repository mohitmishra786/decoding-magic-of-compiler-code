// ANCHOR: pair
void halve(float *restrict out, const float *restrict in, int n)
{
    for (int i = 0; i < n; i++)
        out[i] = in[i] / 2;
}

void running(float *restrict out, const float *restrict in, int n)
{
    float sum = 0;
    for (int i = 0; i < n; i++)
        out[i] = sum += in[i];
}
// ANCHOR_END: pair
