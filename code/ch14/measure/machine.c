/* The interpreter of chapter 13 on the numbers below 30,000. */
#include "../../common/bench.h"
#include "../../ch13/machine/c/machine.h"
#include "../../ch13/machine/c/collatz.h"
static volatile long sink;
static void once(void *unused) { (void)unused; sink = run(collatz, 30000); }

int main(int count, char **arguments)
{
    bench(count > 1 ? arguments[1] : "machine", once, 0, 1);
}
