#include "check.h"
#include <stdbool.h>
bool has_pair(int, int);
static int a[1000];
static long reads;
int at(int i) { reads++; return a[i]; }

int main(void)
{
    for (int round = 0; round < 60; round++) {
        int n = round < 20 ? round : 100;
        for (int i = 0; i < n; i++)
            a[i] = (i ? a[i - 1] : -50) + (int)(random_u32() % 8);
        for (int sum = -120; sum < 900; sum += 3) {
            bool want = false;
            for (int i = 0; i < n; i++)
                for (int j = i + 1; j < n; j++)
                    want |= a[i] + a[j] == sum;
            reads = 0;
            CHECK_SAME(has_pair(n, sum), want, sum);
            CHECK_SAME(reads <= 4 * n, 1, reads);
        }
    }
    return 0;
}
