#include "check.h"
struct by_topic { char kind; double price; char currency; int amount; };
struct by_size { double price; int amount; char kind; char currency; };
double total_by_topic(const struct by_topic *, int), total_by_size(const struct by_size *, int);
size_t size_by_topic(void), size_by_size(void), size_message(void), size_tagged(void);
size_t size_free_rs(void), size_like_c_rs(void), size_option_rs(void);

int main(void)
{
    static struct by_topic a[100];
    static struct by_size b[100];
    long long want = 0;
    for (int n = 0; n < 100; n++) {
        CHECK_SAME(total_by_topic(a, n), want, n);
        CHECK_SAME(total_by_size(b, n), want, n);
        a[n].price = b[n].price = random_u32() % 1000;
        want += (long long)a[n].price;
    }
    CHECK_SAME(size_by_topic(), 24, 0);
    CHECK_SAME(size_by_size(), 16, 0);
    CHECK_SAME(size_message(), 8, 0);
    CHECK_SAME(size_tagged(), 4, 0);
    CHECK_SAME(size_free_rs(), 8, 0);
    CHECK_SAME(size_like_c_rs(), 12, 0);
    CHECK_SAME(size_option_rs(), sizeof(void *), 0);
    puts("ok");
}
