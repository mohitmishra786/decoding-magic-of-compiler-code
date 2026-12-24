#include "check.h"
float root(float);

int main(void)
{
    for (int i = 0; i < 4000; i++)
        CHECK_SAME(root((float)(i * i)), i, i);
    puts("ok");
}
