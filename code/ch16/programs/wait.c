/* One thread waits for the other. The flag has no protection. */
#include <pthread.h>
#include <stdio.h>
#include <unistd.h>
#ifndef FLAG
#define FLAG int
#endif

// ANCHOR: wait
static FLAG done;
static int result;

static void *compute(void *unused)
{
    usleep(200000);
    result = 42;
    done = 1;
    return unused;
}

int main(void)
{
    pthread_t thread;
    pthread_create(&thread, 0, compute, 0);
    while (!done)
        ;
    printf("result %d\n", result);
}
// ANCHOR_END: wait
