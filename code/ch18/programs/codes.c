#include <stdio.h>
void set_code(int, int);
int contains(int);

int main(void)
{
    for (int i = 0; i < 4; i++)
        set_code(i, 10 * i + 10);
    printf("20: %d, 99: %d\n", contains(20), contains(99));
}
