#define STEP x ^= x << 13; x ^= x >> 17; x ^= x << 5;

// ANCHOR: reasons
static unsigned mix(unsigned x)
{
    STEP STEP STEP STEP STEP STEP STEP STEP
    return x;
}

unsigned twice(unsigned x)
{
    return mix(x) + mix(x + 1);
}
// ANCHOR_END: reasons
