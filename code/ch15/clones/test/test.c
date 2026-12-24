#include "check.h"
struct file { int users; char *name; };
int volume(int), two_files(const struct file *, const struct file *);

int main(void)
{
    for (int x = -1200; x <= 1200; x++) {
        struct file a = {x, 0}, b = {3 * x + 1, 0};
        CHECK_SAME(volume(x), x * x * x + 1, x);
        CHECK_SAME(two_files(&a, &b), 28 * x + 7, x);
    }
    puts("ok");
}
