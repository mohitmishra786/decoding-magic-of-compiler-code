# Where the arguments are

## Question

Where does a function find its third argument, and where its eighth? Does the
answer change on Windows and on Arm64?

## Hint

Compile functions that return one of their arguments. The only register that
the listing reads is the one you are looking for.

## Explanation

Linux and macOS on x86-64 follow the System V calling convention. It passes
the first six integer arguments in `rdi`, `rsi`, `rdx`, `rcx`, `r8` and `r9`,
and the rest on the stack. Windows passes four, in `rcx`, `rdx`, `r8` and
`r9`. Arm64 passes eight, in `x0` to `x7`.

Floating-point arguments use other registers. In System V and on Arm64 they
are counted separately, so `y` in `mixed` is the second floating-point
argument and arrives in `xmm1` or `d1`. Windows counts positions, and `y` is
the fourth argument there, so it arrives in `xmm3`.

The Windows listings come from Clang with the option
`--target=x86_64-pc-windows-msvc`.

## Answer

The place depends on the calling convention of the platform and not on the
language or the compiler. Check the platform before you read a listing.
