/* How many steps do the numbers 1 to r0 - 1 need until they reach 1? */
// ANCHOR: program
static const struct step collatz[] = {
    {SET, 1, 0, 0, 1},      /*  0  r1 = 1, the number  */
    {SET, 2, 0, 0, 0},      /*  1  r2 = 0, the total   */
    {SET, 3, 0, 0, 1},      /*  2  r3 = 1              */
    {LESS, 4, 1, 0, 0},     /*  3  r4 = r1 < r0        */
    {JUMP_IF, 4, 0, 0, 6},  /*  4                      */
    {HALT, 2, 0, 0, 0},     /*  5                      */
    {ADD, 5, 1, 7, 0},      /*  6  r5 = r1, r7 stays 0 */
    {LESS, 4, 3, 5, 0},     /*  7  r4 = 1 < r5         */
    {JUMP_IF, 4, 0, 0, 11}, /*  8                      */
    {ADD, 1, 1, 3, 0},      /*  9  r1 = r1 + 1         */
    {JUMP, 0, 0, 0, 3},     /* 10                      */
    {ADD, 2, 2, 3, 0},      /* 11  r2 = r2 + 1         */
    {ODD, 6, 5, 0, 0},      /* 12  r6 = r5 & 1         */
    {JUMP_IF, 6, 0, 0, 16}, /* 13                      */
    {HALF, 5, 5, 0, 0},     /* 14  r5 = r5 / 2         */
    {JUMP, 0, 0, 0, 7},     /* 15                      */
    {TRIPLE, 5, 5, 0, 0},   /* 16  r5 = 3 * r5 + 1     */
    {JUMP, 0, 0, 0, 7},     /* 17                      */
};
// ANCHOR_END: program
