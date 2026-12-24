# The bits of a float

## Question

`bits_memcpy` calls a function to copy four bytes. What does the listing contain,
and which of the three versions is allowed in C and in C++?

## Hint

The compiler knows what `memcpy` does.

## Explanation

All three versions are one move from a vector register to a general one, `movd`
on x86-64 and `fmov` on Arm64. The size is a constant, so the compiler replaces
the call, and then the variable in memory is not needed either.

`memcpy` is defined in both languages. Reading another member of a union is
allowed in C17, 6.5.2.3, and undefined in C++. `std::bit_cast` exists in C++ since
C++20. A cast of the pointer, `*(unsigned *)&x`, is undefined in both.

## Answer

One move. `memcpy` is right in both languages, the union in C only, and
`std::bit_cast` in C++ only.
