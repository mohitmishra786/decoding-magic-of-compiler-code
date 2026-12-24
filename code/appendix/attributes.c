/* Every attribute of the table, in the place where it is allowed. */
#include <stddef.h>

// ANCHOR: functions
__attribute__((noinline)) int alone(int x);
__attribute__((always_inline)) static inline int with_caller(int x);
__attribute__((pure)) int look_up(const int *table, int key);
__attribute__((const)) int square(int x);
__attribute__((cold)) void report(int code);
__attribute__((hot)) void step(void);
__attribute__((noreturn)) void stop(int code);
__attribute__((malloc)) void *get(size_t size);
__attribute__((nonnull)) void fill(int *a, size_t n);
// ANCHOR_END: functions

// ANCHOR: data
struct __attribute__((packed)) entry { char kind; int value; };
__attribute__((aligned(64))) long counter;
// ANCHOR_END: data

static inline int with_caller(int x) { return x + 1; }
int alone(int x) { return with_caller(x); }
int size(void) { return sizeof(struct entry) + sizeof counter; }
