#include "check.h"
int count_spaces(const char *);
void replace_spaces(char *), replace_once(char *);

int main(void)
{
    char s[301], a[301], b[301];
    for (int n = 0; n <= 300; n++) {
        int want = 0;
        for (int i = 0; i < n; i++)
            want += (s[i] = random_u32() % 4 ? 'x' : ' ') == ' ';
        s[n] = 0;
        CHECK_SAME(count_spaces(s), want, n);
        strcpy(a, s);
        strcpy(b, s);
        replace_spaces(a);
        replace_once(b);
        for (int i = 0; i <= n; i++) {
            CHECK_SAME(a[i], s[i] == ' ' ? '_' : s[i], n);
            CHECK_SAME(b[i], a[i], n);
        }
    }
    puts("ok");
}
