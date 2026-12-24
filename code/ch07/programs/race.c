/* Two threads and one counter, for ThreadSanitizer. */
#include <pthread.h>
#include <stdio.h>

// ANCHOR: race
static int counter;

static void *add(void *unused)
{
    for (int i = 0; i < 100000; i++)
        counter++;
    return unused;
}
// ANCHOR_END: race

int main(void)
{
    pthread_t a, b;
    pthread_create(&a, 0, add, 0);
    pthread_create(&b, 0, add, 0);
    pthread_join(a, 0);
    pthread_join(b, 0);
    printf("done\n");
}
