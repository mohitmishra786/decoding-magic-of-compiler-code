#ifdef __clang__
#define APART __attribute__((noinline))
#else
#define APART __attribute__((noipa))
#endif

// ANCHOR: mix
#define STEP x ^= x << 13; x ^= x >> 17; x ^= x << 5;

__attribute__((always_inline))
static inline unsigned mix(unsigned x)
{
    STEP STEP STEP STEP STEP STEP STEP STEP
    return x;
}

APART unsigned mix_shared(unsigned x)
{
    return mix(x);
}
// ANCHOR_END: mix

/* 1024 calls that stand in the source one after the other. */
#define FOUR(f, x) x = f(x + 1); x = f(x + 2); x = f(x + 3); x = f(x + 4);
#define SIXTEEN(f, x) FOUR(f, x) FOUR(f, x) FOUR(f, x) FOUR(f, x)
#define SIXTY_FOUR(f, x) SIXTEEN(f, x) SIXTEEN(f, x) SIXTEEN(f, x) SIXTEEN(f, x)
#define CALLS(f, x) SIXTY_FOUR(f, x) SIXTY_FOUR(f, x) SIXTY_FOUR(f, x) SIXTY_FOUR(f, x)

// ANCHOR: sites
unsigned calls_shared(unsigned x)
{
    CALLS(mix_shared, x) CALLS(mix_shared, x)
    CALLS(mix_shared, x) CALLS(mix_shared, x)
    return x;
}

unsigned calls_copied(unsigned x)
{
    CALLS(mix, x) CALLS(mix, x)
    CALLS(mix, x) CALLS(mix, x)
    return x;
}
// ANCHOR_END: sites
