# Waiting for another thread

## Question

`wait_plain` waits until `*ready` is not zero. At `-O2`, what happens in GCC 16.2
and in Clang 23.1.8 if another thread sets the flag a second later?

## Hint

Nothing inside the loop changes `*ready`. How often does it have to be loaded?

## Explanation

GCC loads the flag once. If it is zero, the code jumps to itself for ever.
Clang removes the loop, because the C standard lets it assume that such a loop
ends, and a loop that ends has no other effect here. The function returns at once.

Both are allowed. Two threads that access the flag without any agreement are a
data race, and the C standard gives the program no meaning.

`wait_atomic` loads the flag in every round. The acquire order also makes sure
that what the other thread wrote before the flag is visible after the wait.

`wait_volatile` gives the same loop, since each access in the source has to
happen. It promises nothing about other memory, and it is still a data race.
`twice_volatile` shows the price: two loads where one would do.

## Answer

With GCC the function never returns, with Clang it does not wait. Use an atomic
load.
