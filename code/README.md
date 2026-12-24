# The code of the book

Each example is a folder with one idea in it, listed in [INDEX.md](INDEX.md).

```text
ch04/div-by-13/
    README.md     the question, a hint, the explanation and the answer
    c/ rust/ go/  the functions
    test/         compares them with a plain reference
    listings/     the generated assembly
```

Read the question, predict the assembly, and open a listing. The name of a
listing is the function, the target and the compiler, for example
`div13.x86-64.gcc.s`.

## Commands

Run these in the root of the repository.

```text
make ch04                  build and test chapter 4 with every compiler found
make exercise CH=04 N=1    test your answer to exercise 1
make exercises-ch04        check that starters fail and solutions pass
make shell                 open a shell with the pinned compilers, in Docker
make listings              regenerate all listings, inside that shell
```

The tests compile each C function twice: with optimisation, and without it
under another name. Then they compare the two on edge cases and random
numbers.

## Exercises

Edit the starter file in `ch04/exercises/`, then run `make exercise`. A
complete solution with a comment is in `ch04/solutions/`.

Generated listings are the same everywhere only with the pinned compilers.
With another version, trust your own output and look for the reason.
