# Examples

Made by `make index` from [examples.toml](examples.toml).

| Example | Question | What it shows | Languages | Targets |
|---|---|---|---|---|
| 01-01 | [The sum from 1 to n](ch01/sum-to-n/README.md) | One compiler keeps the loop and another replaces it with a formula | C, Rust, Go | arm64, x86-64 |
| 01-02 | [A store that nobody reads](ch01/dead-store/README.md) | A store can go when nothing can see the value in between | C | arm64, x86-64 |
| 02-01 | [One C function for each instruction](ch02/first-instructions/README.md) | Most small functions become one or two instructions | C, Rust | arm64, x86-64 |
| 02-02 | [Where the arguments are](ch02/argument-registers/README.md) | The operating system and the processor decide the registers of a call | C | arm64, x86-64, x86-64-windows |
| 02-03 | [A call at the end](ch02/tail-call/README.md) | A call with nothing after it becomes a jump | C, Rust, Go | arm64, x86-64 |
| 02-04 | [What a function keeps on the stack](ch02/stack-frame/README.md) | A value that must survive a call needs a place that the call respects | C | arm64, x86-64 |
| 03-01 | [A benchmark that measures nothing](ch03/deleted-work/README.md) | A loop whose result nobody uses is deleted | C, C++, Rust, Go | arm64, x86-64 |
| 03-02 | [Fewer instructions, more time](ch03/fewer-instructions/README.md) | Two orders of one polynomial differ in how many operations wait for each other | C, Rust | arm64, x86-64 |
| 04-01 | [`lea` as an adder](ch04/lea-adder/README.md) | One address calculation adds two registers and a constant | C | arm64, x86-64 |
| 04-02 | [Division by a constant](ch04/div-by-13/README.md) | A known divisor becomes a multiplication and shifts | C, Rust, Go | arm64, x86-64 |
| 04-03 | [Division by a power of two](ch04/div-by-8/README.md) | A signed quotient needs a correction that an unsigned one does not | C | arm64, x86-64 |
| 04-04 | [Overflow in C and in Rust](ch04/overflow/README.md) | `x * 2 / 2` is `x` only when overflow is ruled out | C, Rust | arm64, x86-64 |
| 04-05 | [Division of floats](ch04/float-divide/README.md) | A division may become a multiplication only when the reciprocal is exact | C | arm64, x86-64 |
| 04-06 | [One rounding or two](ch04/fused-multiply-add/README.md) | The language decides whether a product and a sum may share one rounding | C, Rust, Go | arm64, x86-64, x86-64-v3 |
| 04-07 | [Two ways to count bits](ch04/bit-count/README.md) | The compiler knows one loop as a bit count and not the other | C, Rust | arm64, x86-64, x86-64-v3 |
| 05-01 | [One loop in four parts](ch05/add-arrays/README.md) | A vector loop needs a check in front and a tail behind | C, C++ | arm64, arm64-sve2, x86-64, x86-64-v3, x86-64-v4 |
| 05-02 | [The sum that stays scalar](ch05/two-sums/README.md) | Integers may be added in any order, floats may not | C, Rust, Go | arm64, x86-64-v3 |
| 05-03 | [How far back a loop looks](ch05/distance/README.md) | A loop that needs a result from 8 rounds ago can still run in blocks | C | arm64, x86-64-v3 |
| 05-04 | [Two bounds checks in a loop](ch05/bounds/README.md) | LLVM moves the checks out of most rounds, and Go keeps them in each | C, Rust, Go | arm64, x86-64-v3 |
| 06-01 | [Two orders of the same loop](ch06/two-orders/README.md) | GCC exchanges two loops at -O3 when the order of the additions is free | C, Rust | arm64, x86-64 |
| 06-02 | [The inner loop of a matrix product](ch06/multiply/README.md) | The order of three loops decides whether the inner one reads along a row | C | arm64, x86-64-v3 |
| 06-03 | [A load that starts early](ch06/prefetch/README.md) | A prefetch helps when the address is known long before the value is needed | C | arm64, x86-64 |
| 07-01 | [What the pragma becomes](ch07/outlined/README.md) | The loop moves into a function of its own, and the runtime calls it | C | arm64, x86-64 |
| 07-02 | [A racy sum and a correct one](ch07/reduction/README.md) | Each thread adds into its own copy, and the copies are joined once | C, Rust | arm64, x86-64 |
| 07-03 | [Counters on one cache line](ch07/counters/README.md) | An atomic counter goes to memory in each round, a plain one does not | C, Rust | arm64, x86-64 |
| 07-04 | [Threads without a pragma](ch07/by-itself/README.md) | GCC can split a loop over threads when nothing is carried between rounds | C | arm64, x86-64 |
| 08-01 | [A length that is computed again](ch08/length/README.md) | A store through a pointer may change the length of the string | C | arm64, x86-64 |
| 08-02 | [The same helper in another file](ch08/helper/README.md) | A call into another file hides what it computes and what it changes | C | arm64, x86-64, x86-64-v3 |
| 08-03 | [Waiting for another thread](ch08/waiting/README.md) | A plain load may happen once, an atomic load happens in every round | C | arm64, x86-64 |
| 08-04 | [An allocation that disappears](ch08/allocation/README.md) | Memory that never leaves the function needs no allocator | C, Rust, Go | arm64, x86-64 |
| 08-05 | [A size that is known](ch08/known-size/README.md) | A constant size turns a library call into two moves | C | arm64, x86-64 |
| 08-06 | [A square root with a side effect](ch08/root/README.md) | sqrtf may set errno, and one option gives that up | C | arm64, x86-64 |
| 09-01 | [One call in five forms](ch09/five-forms/README.md) | Each form tells the compiler more about the class of the object | C++ | arm64, x86-64 |
| 09-02 | [The table of a class](ch09/table/README.md) | A virtual call loads twice, and the slot follows the order of declaration | C++ | arm64, x86-64 |
| 09-03 | [Tables in C, Rust and Go](ch09/languages/README.md) | The table pointer sits in the object or beside the pointer to it | C, Rust, Go | arm64, x86-64 |
| 09-04 | [A set of types that is closed](ch09/closed-set/README.md) | When all types are known, a number replaces the table | C++ | arm64, x86-64 |
| 10-01 | [A value that is loaded twice](ch10/two-loads/README.md) | C must allow the pointers to be equal, Rust forbids it | C, Rust | arm64, x86-64 |
| 10-02 | [A counter behind a pointer](ch10/counter/README.md) | An int and a float may not be the same object, two ints may | C | arm64, x86-64 |
| 10-03 | [The overlap check](ch10/overlap/README.md) | The compiler tests at run time whether two arrays overlap | C, Rust | arm64, x86-64-v3 |
| 10-04 | [The bits of a float](ch10/bits/README.md) | memcpy of four bytes is one move | C, C++ | arm64, x86-64 |
| 11-01 | [Two orders of one struct](ch11/offsets/README.md) | The order of the members decides the size, and Rust picks the order itself | C, C++, Rust, Go | arm64, x86-64 |
| 11-02 | [Array of structs, struct of arrays](ch11/arrays/README.md) | A loop over one member wants the member in an array of its own | C, Rust | arm64, x86-64-v3 |
| 11-03 | [A bit field and a byte](ch11/bit-fields/README.md) | Writing three bits needs a load, a mask and a store | C | arm64, x86-64 |
| 11-04 | [Four bytes become one load](ch11/bytes/README.md) | The portable way to read a number costs nothing | C, Rust, Go | arm64, x86-64 |
| 12-01 | [Four searches](ch12/search/README.md) | Counting has no exit and becomes vector code. A search without branches never guesses wrong | C, Rust | arm64, x86-64, x86-64-v3 |
| 12-02 | [Recursion that becomes a loop](ch12/recursion/README.md) | A single recursive call turns into a loop. Two of them stay exponential | C, Rust | arm64, x86-64 |
| 12-03 | [A loop that becomes a formula](ch12/formula/README.md) | Clang replaces some loops by arithmetic, and only for sums it can write down | C | arm64, x86-64 |
| 13-01 | [One loop at four levels](ch13/levels/README.md) | The level sets how much code a vector loop may cost | C | arm64, x86-64 |
| 13-02 | [The type of an index](ch13/index/README.md) | An unsigned index may wrap in the middle of the loop | C | arm64, x86-64 |
| 13-03 | [Facts that the source does not show](ch13/attributes/README.md) | pure removes a call, a promise removes the tail, cold moves a path away | C | arm64, x86-64 |
| 13-04 | [A small interpreter](ch13/machine/README.md) | One program for link-time and profile-guided optimization, in C, Rust and Go | C, Rust, Go | arm64, x86-64 |
| 14-01 | [A loop nest for Polly](ch14/tiles/README.md) | Polly reorders and tiles a matrix product that the ordinary passes leave in place | C | arm64, x86-64 |
| 15-01 | [A power with a known exponent](ch15/power/README.md) | After inlining, a loop with a constant number of rounds disappears | C, Rust, Go | arm64, x86-64 |
| 15-02 | [A small function in a loop](ch15/blend/README.md) | The inlined body becomes vector code, and a call would stay one by one | C, Rust | arm64, x86-64 |
| 15-03 | [Functions with a suffix](ch15/clones/README.md) | noinline keeps the call, and the function behind it may still change | C | arm64, x86-64 |
| 15-04 | [Four ways to pass a comparison](ch15/sort/README.md) | The type of a lambda names one function, and the type of a pointer does not | C, C++, Rust | arm64, x86-64 |
| 15-05 | [One body or a thousand](ch15/sites/README.md) | A thousand copies cost size, and in a straight line no time | C | arm64, x86-64 |
| 16-01 | [Loops that become a call](ch16/idioms/README.md) | A loop that writes the same byte everywhere is a call to memset | C, Rust, Go | arm64, x86-64 |
| 16-02 | [A division that stays in the loop](ch16/invariant/README.md) | The compiler moves a product out of a loop, and it may not move a quotient | C | arm64, x86-64 |
| 16-03 | [A counter that becomes an address](ch16/induction/README.md) | A product with the counter becomes an addition, and the counter disappears | C | arm64, x86-64 |
| 16-04 | [Four rounds in one](ch16/unroll/README.md) | Writing out rounds helps when they are independent and short | C | arm64, x86-64 |
| 16-05 | [A checksum without its inner loop](ch16/crc/README.md) | Two compilers recognise a CRC and compute its table while compiling | C, Rust | arm64, x86-64 |
| 17-01 | [Keep the positive numbers](ch17/keep/README.md) | A jump that depends on random data costs more than the work it avoids | C, Rust | arm64, x86-64 |
| 17-02 | [Three choices](ch17/pick/README.md) | A selection needs both values, and a load may not happen early | C | arm64, x86-64 |
| 17-03 | [The days of a month](ch17/days/README.md) | A switch with constant results becomes a table or a test of bits | C, Rust, Go | arm64, x86-64 |
| 17-04 | [A jump through a table](ch17/step/README.md) | A switch with many cases jumps to an address from an array | C | arm64, x86-64 |
| 17-05 | [A swap that must not tell](ch17/swap/README.md) | A compiler may turn a mask into a jump on the secret bit | C | arm64, x86-64 |
| 18-01 | [A test for overflow that disappears](ch18/overflow/README.md) | A signed sum that does not fit has no meaning, so a test for it is always false | C, Rust, Go | arm64, x86-64 |
| 18-02 | [A test that comes too late](ch18/late/README.md) | After an access the compiler knows that the pointer was good | C | arm64, x86-64 |
| 18-03 | [One round too many](ch18/bounds/README.md) | If the last round would leave the array, the loop must have ended before | C, Rust | arm64, x86-64 |
| 18-04 | [A shift by 32](ch18/shift/README.md) | Processors differ, so C leaves the result open, and other languages choose one | C, Rust, Go | arm64, x86-64 |
| 18-05 | [A function that nobody called](ch18/handler/README.md) | A pointer that is null or one address must be that address | C | arm64, x86-64 |
| 19-01 | [A sum that corrects itself](ch19/sum/README.md) | On paper the correction is 0, and an option allows the rules of paper | C, Rust, Go | arm64, x86-64 |
| 19-02 | [A number that is not there](ch19/missing/README.md) | An option says that NaN never occurs, so the test for it returns 0 | C | arm64, x86-64 |
| 19-03 | [Adding zero](ch19/zero/README.md) | x + 0.0 changes one number, and a division by zero sets a flag | C | arm64, x86-64 |
| 19-04 | [Multiplying by the reciprocal](ch19/divide/README.md) | A third cannot be stored exactly, so the product may differ in the last digit | C | arm64, x86-64 |
| 19-05 | [The largest number](ch19/largest/README.md) | NaN and the two zeros keep a loop scalar | C | arm64, x86-64 |
| 20-01 | [One column of a table](ch20/total/README.md) | A call that looks for the end of the text makes the loop quadratic | C, Rust | arm64, x86-64 |
| 20-02 | [Eight characters at once](ch20/words/README.md) | Without wrong guesses a chain of loads is left, and a second chain runs beside it | C | arm64, x86-64 |
| 20-03 | [Fast for the usual line](ch20/checked/README.md) | Checks that never fail cost almost nothing | C | arm64, x86-64 |

# Exercises

| Exercise | Task | Solution |
|---|---|---|
| 04-1 | [A remainder without a division](ch04/exercises/1-remainder/) | [solution](ch04/solutions/1-remainder/) |
| 04-2 | [A midpoint without a correction](ch04/exercises/2-midpoint/) | [solution](ch04/solutions/2-midpoint/) |
| 04-3 | [The divisor 7](ch04/exercises/3-divide-by-7/) | [solution](ch04/solutions/3-divide-by-7/) |
| 04-4 | [The smallest shift](ch04/exercises/4-smallest-shift/) | [solution](ch04/solutions/4-smallest-shift/) |
| 01-1 | [Find the pass](ch01/exercises/1-find-the-pass/) | [solution](ch01/solutions/1-find-the-pass/) |
| 01-2 | [A sum without a loop](ch01/exercises/2-closed-form/) | [solution](ch01/solutions/2-closed-form/) |
| 01-3 | [A comparison that warns](ch01/exercises/3-below/) | [solution](ch01/solutions/3-below/) |
| 02-1 | [The function behind a short listing](ch02/exercises/1-short-listing/) | [solution](ch02/solutions/1-short-listing/) |
| 02-2 | [The function behind a loop](ch02/exercises/2-loop-listing/) | [solution](ch02/solutions/2-loop-listing/) |
| 02-3 | [A recursion without calls](ch02/exercises/3-tail-call/) | [solution](ch02/solutions/3-tail-call/) |
| 03-1 | [A result that nobody reads](ch03/exercises/1-unused-result/) | [solution](ch03/solutions/1-unused-result/) |
| 03-2 | [An input that the compiler knows](ch03/exercises/2-known-input/) | [solution](ch03/solutions/2-known-input/) |
| 03-3 | [The middle value](ch03/exercises/3-median/) | [solution](ch03/solutions/3-median/) |
| 05-1 | [A count behind a pointer](ch05/exercises/1-count-behind-pointer/) | [solution](ch05/solutions/1-count-behind-pointer/) |
| 05-2 | [A store that may not happen](ch05/exercises/2-maybe-store/) | [solution](ch05/solutions/2-maybe-store/) |
| 05-3 | [A sum with a fixed order](ch05/exercises/3-float-order/) | [solution](ch05/solutions/3-float-order/) |
| 05-4 | [The end of the row](ch05/exercises/4-grey/) | [solution](ch05/solutions/4-grey/) |
| 06-1 | [Count the misses of a walk](ch06/exercises/1-count-misses/) | [solution](ch06/solutions/1-count-misses/) |
| 06-2 | [A transposition with fewer misses](ch06/exercises/2-transpose/) | [solution](ch06/solutions/2-transpose/) |
| 06-3 | [The length of a row](ch06/exercises/3-row-length/) | [solution](ch06/solutions/3-row-length/) |
| 07-1 | [Lost counts](ch07/exercises/1-histogram/) | [solution](ch07/solutions/1-histogram/) |
| 07-2 | [A running sum in two passes](ch07/exercises/2-running-sum/) | [solution](ch07/solutions/2-running-sum/) |
| 07-3 | [Too short for threads](ch07/exercises/3-small-inputs/) | [solution](ch07/solutions/3-small-inputs/) |
| 08-1 | [One length for the whole loop](ch08/exercises/1-length-in-loop/) | [solution](ch08/solutions/1-length-in-loop/) |
| 08-2 | [A gain that may change](ch08/exercises/2-volatile-config/) | [solution](ch08/solutions/2-volatile-config/) |
| 08-3 | [A helper out of sight](ch08/exercises/3-other-file/) | [solution](ch08/solutions/3-other-file/) |
| 08-4 | [A log in the loop](ch08/exercises/4-log-in-loop/) | [solution](ch08/solutions/4-log-in-loop/) |
| 09-1 | [A class without children](ch09/exercises/1-mark-the-class/) | [solution](ch09/solutions/1-mark-the-class/) |
| 09-2 | [One loop for each type](ch09/exercises/2-use-a-template/) | [solution](ch09/solutions/2-use-a-template/) |
| 09-3 | [One question before the loop](ch09/exercises/3-ask-once/) | [solution](ch09/solutions/3-ask-once/) |
| 10-1 | [A program that breaks at -O2](ch10/exercises/1-broken-at-O2/) | [solution](ch10/solutions/1-broken-at-O2/) |
| 10-2 | [A count in a register](ch10/exercises/2-count-once/) | [solution](ch10/solutions/2-count-once/) |
| 10-3 | [Eight rows](ch10/exercises/3-many-arrays/) | [solution](ch10/solutions/3-many-arrays/) |
| 11-1 | [Forty bytes to twenty-four](ch11/exercises/1-shrink/) | [solution](ch11/solutions/1-shrink/) |
| 11-2 | [Equal keys that differ](ch11/exercises/2-equal-keys/) | [solution](ch11/solutions/2-equal-keys/) |
| 11-3 | [A search that reads names](ch11/exercises/3-hot-fields/) | [solution](ch11/solutions/3-hot-fields/) |
| 11-4 | [The loop that packing slowed down](ch11/exercises/4-packed-loop/) | [solution](ch11/solutions/4-packed-loop/) |
| 12-1 | [Where the binary search wins](ch12/exercises/1-crossover/) | [solution](ch12/solutions/1-crossover/) |
| 12-2 | [A merge without guesses](ch12/exercises/2-no-branch/) | [solution](ch12/solutions/2-no-branch/) |
| 12-3 | [A pair with a given sum](ch12/exercises/3-pair-sum/) | [solution](ch12/solutions/3-pair-sum/) |
| 13-1 | [Flags for three goals](ch13/exercises/1-three-goals/) | [solution](ch13/solutions/1-three-goals/) |
| 13-2 | [The lost profile](ch13/exercises/2-lost-profile/) | [solution](ch13/solutions/2-lost-profile/) |
| 13-3 | [A check at the end](ch13/exercises/3-check-late/) | [solution](ch13/solutions/3-check-late/) |
| 14-1 | [An average without overflow](ch14/exercises/1-prove-it/) | [solution](ch14/solutions/1-prove-it/) |
| 14-2 | [An index that Polly can read](ch14/exercises/2-one-tile/) | [solution](ch14/solutions/2-one-tile/) |
| 15-1 | [A callback in a vector loop](ch15/exercises/1-callback/) | [solution](ch15/solutions/1-callback/) |
| 15-2 | [A third less code](ch15/exercises/2-smaller/) | [solution](ch15/solutions/2-smaller/) |
| 15-3 | [An inline function that does not link](ch15/exercises/3-does-not-link/) | [solution](ch15/solutions/3-does-not-link/) |
| 16-1 | [A memset that calls itself](ch16/exercises/1-own-memset/) | [solution](ch16/solutions/1-own-memset/) |
| 16-2 | [One shape for two compilers](ch16/exercises/2-one-shape/) | [solution](ch16/solutions/2-one-shape/) |
| 16-3 | [A thread that never stops](ch16/exercises/3-never-ends/) | [solution](ch16/solutions/3-never-ends/) |
| 17-1 | [Split an array without guesses](ch17/exercises/1-split/) | [solution](ch17/solutions/1-split/) |
| 17-2 | [Two comparisons and no jump](ch17/exercises/2-overlap/) | [solution](ch17/solutions/2-overlap/) |
| 17-3 | [A choice that must not tell](ch17/exercises/3-secret/) | [solution](ch17/solutions/3-secret/) |
| 20-1 | [Refunds](ch20/exercises/1-refunds/) | [solution](ch20/solutions/1-refunds/) |
| 20-2 | [Join words in one pass](ch20/exercises/2-join/) | [solution](ch20/solutions/2-join/) |
| 20-3 | [The number that the test did not try](ch20/exercises/3-counterexample/) | [solution](ch20/solutions/3-counterexample/) |
| 18-1 | [A length that gets past the test](ch18/exercises/1-packet/) | [solution](ch18/solutions/1-packet/) |
| 18-2 | [A name with a negative slot](ch18/exercises/2-slot/) | [solution](ch18/solutions/2-slot/) |
| 18-3 | [The lowest 64 bits](ch18/exercises/3-mask/) | [solution](ch18/solutions/3-mask/) |
| 19-1 | [Find NaN with -ffast-math](ch19/exercises/1-missing/) | [solution](ch19/solutions/1-missing/) |
| 19-2 | [An exact sum with -ffast-math](ch19/exercises/2-exact-sum/) | [solution](ch19/solutions/2-exact-sum/) |
| 19-3 | [The largest number with vector instructions](ch19/exercises/3-largest/) | [solution](ch19/solutions/3-largest/) |
