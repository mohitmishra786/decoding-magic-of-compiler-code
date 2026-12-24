/* The two polynomials between marks for llvm-mca. It analyses the code between
 * the marks as the body of an endless loop. x stays in xmm0, so that the end of
 * one round fits the start of the next. */
#include "../fewer-instructions/c/poly.c"

// ANCHOR: chained
double chained_horner(double start, const double *c, int n)
{
    register double x __asm__("xmm0") = start;
    while (n--) {
        __asm__ volatile("# LLVM-MCA-BEGIN horner, chained" : "+x"(x));
        x = horner(x, c);
        __asm__ volatile("# LLVM-MCA-END" : "+x"(x));
    }
    return x;
}
// ANCHOR_END: chained

double chained_estrin(double start, const double *c, int n)
{
    register double x __asm__("xmm0") = start;
    while (n--) {
        __asm__ volatile("# LLVM-MCA-BEGIN estrin, chained" : "+x"(x));
        x = estrin(x, c);
        __asm__ volatile("# LLVM-MCA-END" : "+x"(x));
    }
    return x;
}

void independent_horner(double x, const double *c, int n)
{
    while (n--) {
        __asm__ volatile("# LLVM-MCA-BEGIN horner, independent" : "+x"(x));
        double y = horner(x, c);
        __asm__ volatile("# LLVM-MCA-END" : : "x"(y));
    }
}

void independent_estrin(double x, const double *c, int n)
{
    while (n--) {
        __asm__ volatile("# LLVM-MCA-BEGIN estrin, independent" : "+x"(x));
        double y = estrin(x, c);
        __asm__ volatile("# LLVM-MCA-END" : : "x"(y));
    }
}
