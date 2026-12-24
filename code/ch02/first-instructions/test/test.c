#include "check.h"
struct point { int x, y, z; };
int add(int, int), load(const int *), field(const struct point *);
void store(int *, int), count_zero(int, int *);
int element(const int *, long), field_of_element(const struct point *, long);
int larger(int, int), from_signed(const signed char *), area(int, int);
int from_unsigned(const unsigned char *), total(const int *, int);
int element_rs(const int *, size_t, size_t);

int main(void)
{
    struct point points[] = {{1, 2, 3}, {4, 5, 6}};
    int numbers[] = {10, 20, 30}, count = 0;
    for (int i = 0; i < CHECK_RANDOM; i++) {
        int a = (int)check_input(i) / 2, b = (int)check_input(i) / 2, cell = 0;
        CHECK_SAME(add(a, b), (long long)a + b, a);
        CHECK_SAME(larger(a, b), a > b ? a : b, a);
        store(&cell, a);
        CHECK_SAME(load(&cell), a, a);
        CHECK_SAME(from_signed(&(signed char){(signed char)a}), (signed char)a, a);
        CHECK_SAME(from_unsigned(&(unsigned char){(unsigned char)a}), (unsigned char)a, a);
        CHECK_SAME(area(a % 40000, b % 40000), (long long)(a % 40000) * (b % 40000), a);
    }
    for (int i = 0; i < 3; i++) {
        CHECK_SAME(element(numbers, i), numbers[i], i);
        CHECK_SAME(element_rs(numbers, 3, (size_t)i), numbers[i], i);
        count_zero(i, &count);
    }
    CHECK_SAME(count, 1, 0);
    CHECK_SAME(total(numbers, 3), 60, 3);
    CHECK_SAME(total(numbers, 0), 0, 0);
    CHECK_SAME(field(points), 3, 0);
    CHECK_SAME(field_of_element(points, 1), 6, 1);
    puts("ok");
}
