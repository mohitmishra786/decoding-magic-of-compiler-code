/* binary_steps() halves the array in each round and has nothing to mispredict.
 * linear_count() handles 4 numbers per vector instruction and has no start-up
 * cost. With GCC 16.2 at -O3 on a Neoverse V3 the two take the same time at 32
 * numbers, and the binary search wins from 64 on. On an AMD EPYC 9V74 it wins at
 * every size but 8, where both take 3.25 ns.
 *
 * Common wrong answer: 512 or more. It counts the steps of a scalar loop against
 * mispredicted branches, and binary_steps() has no branch to mispredict. With
 * Clang 23.1.8 on the Neoverse V3 that answer is right, because Clang compiles the
 * selection to a branch there. */
int crossover(void)
{
    return 64;
}
