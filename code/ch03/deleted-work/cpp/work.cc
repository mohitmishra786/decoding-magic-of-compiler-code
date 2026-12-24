// ANCHOR: keep
template <class T>
inline void keep(const T &value)
{
    asm volatile("" : : "r,m"(value) : "memory");
}
// ANCHOR_END: keep

extern "C" void sum_kept_cpp(const int *a, int n)
{
    int sum = 0;
    for (int i = 0; i < n; i++)
        sum += a[i];
    keep(sum);
}
