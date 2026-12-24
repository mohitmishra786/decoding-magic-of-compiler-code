/* A small model of a first-level data cache: 32 KiB, 8 ways, lines of 64
 * bytes, and the line that was not used for the longest time leaves first.
 * Include check.h first. */
#ifndef CACHESIM_H
#define CACHESIM_H

// ANCHOR: model
enum { SETS = 64, WAYS = 8, LINE_BYTES = 64 };
static uint64_t cache_line[SETS][WAYS], cache_used[SETS][WAYS];
static uint64_t cache_clock;
static long cache_misses;

static inline void cache_touch(uint64_t address)
{
    uint64_t line = address / LINE_BYTES + 1; /* 0 means empty */
    int set = (int)(line % SETS), oldest = 0;
    for (int way = 0; way < WAYS; way++) {
        if (cache_line[set][way] == line) {
            cache_used[set][way] = ++cache_clock;
            return;
        }
        if (cache_used[set][way] < cache_used[set][oldest])
            oldest = way;
    }
    cache_line[set][oldest] = line;
    cache_used[set][oldest] = ++cache_clock;
    cache_misses++;
}
// ANCHOR_END: model

static inline void cache_reset(void)
{
    memset(cache_line, 0, sizeof cache_line);
    memset(cache_used, 0, sizeof cache_used);
    cache_clock = 0;
    cache_misses = 0;
}
#endif
