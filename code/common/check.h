/* Compare an optimised function with a plain reference. The test build
 * compiles each source twice: with the flags from the book, and at -O0 with
 * every symbol renamed to ref_<name>. A test calls both. */
#ifndef CHECK_H
#define CHECK_H
#include <limits.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

static uint64_t check_state = 0x9E3779B97F4A7C15u;

static inline uint32_t random_u32(void) /* xorshift64*, fixed seed */
{
    check_state ^= check_state >> 12;
    check_state ^= check_state << 25;
    check_state ^= check_state >> 27;
    return (uint32_t)((check_state * 0x2545F4914F6CDD1Du) >> 32);
}

static const uint32_t check_edges[] = {
    0, 1, 2, 3, 6, 7, 8, 9, 12, 13, 14, 15, 16, 17, 25, 26, 27, 0x7F, 0x80,
    0xFF, 0x100, 0xFFFF, 0x10000, 0x3FFFFFFF, 0x40000000, 0x7FFFFFFE,
    0x7FFFFFFF, 0x80000000, 0x80000001, 0xFFFFFFF0, 0xFFFFFFF3, 0xFFFFFFF8,
    0xFFFFFFFE, 0xFFFFFFFF};
enum { CHECK_EDGES = sizeof check_edges / sizeof *check_edges, CHECK_RANDOM = 1000000 };

/* The i-th test input: the edge cases first, then random values. */
static inline uint32_t check_input(int i)
{
    return i < CHECK_EDGES ? check_edges[i] : random_u32();
}

#define CHECK_SAME(got, want, input)                                          \
    do {                                                                      \
        long long g_ = (long long)(got), w_ = (long long)(want);              \
        if (g_ != w_) {                                                       \
            printf("%s:%d: input %lld: got %lld, expected %lld\n", __FILE__,  \
                   __LINE__, (long long)(input), g_, w_);                     \
            exit(1);                                                          \
        }                                                                     \
    } while (0)
#endif
