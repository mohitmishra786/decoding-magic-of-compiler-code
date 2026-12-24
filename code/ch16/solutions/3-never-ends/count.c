/* Nothing in the loop changes stop, so an optimiser reads it once in front of the loop.
 * _Atomic says that another thread may write it. Every round reads it again, and the
 * program has no data race.
 *
 * Common wrong answer: volatile. It forces the read as well, and the program ends. But
 * C17 still calls the two accesses a data race, and volatile orders nothing else. The
 * rounds that main prints would not be protected by it. Here pthread_join does that.
 *
 * Another one: a call of usleep in the loop. The compiler cannot see into it and reads
 * stop again. This works by accident and slows the loop down. */
#include <pthread.h>
#include <stdio.h>
#include <unistd.h>

static _Atomic int stop;
static unsigned long rounds;

static void *count(void *unused)
{
    while (!stop)
        rounds++;
    return unused;
}

int main(void)
{
    pthread_t thread;
    if (pthread_create(&thread, 0, count, 0))
        return 1;
    usleep(100000);
    stop = 1;
    pthread_join(thread, 0);
    puts(rounds > 0 ? "counted" : "no round at all");
    return rounds == 0;
}
