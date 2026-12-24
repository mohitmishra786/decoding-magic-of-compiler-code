# Three goals, three sets of flags

- `small`: `-Os` keeps the optimizations that do not add code. `-Oz` also passes.
- `exact`: `-O3` alone passes on x86-64 and fails on Arm64. There GCC 16.2 joins
  the multiplication and the addition into `fmadd`, which rounds once instead of
  twice. `-ffp-contract=off` forbids that. Chapter 4 explains the instruction.
- `fast`: `-ffast-math` lets the compiler add the products in another order, so it
  can add several at a time. Chapter 5 shows the loop.

Common wrong answer: `-Ofast` for `exact`. It turns on `-ffast-math`, and the last
digits change.
