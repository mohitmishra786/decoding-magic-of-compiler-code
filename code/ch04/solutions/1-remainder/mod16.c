/* C rounds the quotient towards zero, so the remainder has the sign of x:
 * -1 % 16 is -1. The mask alone rounds down and gives 15.
 *
 * bias is 15 for negative x and 0 otherwise. Adding it before the mask and
 * taking it off afterwards moves the result from 0..15 to -15..0. The
 * addition is unsigned, so no value of x can overflow.
 *
 * Common wrong answer: x & 15, or (x & 15) - 16 for negative x. The second
 * one fails for multiples of 16, where it gives -16 instead of 0. */
int mod16(int x)
{
    unsigned bias = (unsigned)(x >> 31) >> 28;
    return (int)((((unsigned)x + bias) & 15) - bias);
}
