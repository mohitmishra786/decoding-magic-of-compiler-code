/* Exercise 3: a thread counts until the main thread tells it to stop. At -O0 the
 * program ends after a moment. With GCC at -O2 it never does. Repair it for both
 * compilers and every level. volatile is not the answer. */
#include <pthread.h>
#include <stdio.h>
#include <unistd.h>

static int stop;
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
