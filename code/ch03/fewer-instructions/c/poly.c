// ANCHOR: horner
double horner(double x, const double *c)
{
    return ((((((c[7] * x + c[6]) * x + c[5]) * x + c[4]) * x
            + c[3]) * x + c[2]) * x + c[1]) * x + c[0];
}
// ANCHOR_END: horner

// ANCHOR: estrin
double estrin(double x, const double *c)
{
    double x2 = x * x, x4 = x2 * x2;
    double low = (c[0] + c[1] * x) + (c[2] + c[3] * x) * x2;
    double high = (c[4] + c[5] * x) + (c[6] + c[7] * x) * x2;
    return low + high * x4;
}
// ANCHOR_END: estrin
