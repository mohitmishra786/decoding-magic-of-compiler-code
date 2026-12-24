// ANCHOR: step
int step(int op, int x)
{
    switch (op) {
    case 0: return x + 1;
    case 1: return x * 3;
    case 2: return x ^ 0x55;
    case 3: return x / 7;
    case 4: return -x;
    case 5: return x << 2;
    default: return x;
    }
}
// ANCHOR_END: step

// ANCHOR: trusting
int step_trusting(int op, int x)
{
    switch (op) {
    case 0: return x + 1;
    case 1: return x * 3;
    case 2: return x ^ 0x55;
    case 3: return x / 7;
    case 4: return -x;
    case 5: return x << 2;
    default: __builtin_unreachable();
    }
}
// ANCHOR_END: trusting
