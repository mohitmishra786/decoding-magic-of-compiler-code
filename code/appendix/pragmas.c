/* Each pragma stands in front of a loop. The compiler warns about unknown ones. */
void copy(int *a, const int *b, int n)
{
#pragma GCC unroll 4
    for (int i = 0; i < n; i++) a[i] = b[i];
#pragma GCC ivdep
    for (int i = 0; i < n; i++) a[i] = b[i];
#pragma omp simd
    for (int i = 0; i < n; i++) a[i] = b[i];
#pragma clang loop unroll_count(4)
    for (int i = 0; i < n; i++) a[i] = b[i];
#pragma clang loop vectorize(enable)
    for (int i = 0; i < n; i++) a[i] = b[i];
#pragma unroll(4)
    for (int i = 0; i < n; i++) a[i] = b[i];
}
#pragma pack(push, 1)
struct entry { char kind; int value; };
#pragma pack(pop)
#pragma GCC push_options
#pragma GCC optimize("O3")
int size(void) { return sizeof(struct entry); }
#pragma GCC pop_options
