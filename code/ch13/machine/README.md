# A small interpreter

## Question

`run` calls two small functions in another file. Link-time optimization puts them
into the loop. What else changes in the code of the instruction `JUMP_IF`?

## Hint

Compare `run_apart` and `run_together` for GCC. `run_together` has both files in
one, which is what link-time optimization sees. Look at the first `cmp` with 0.

## Explanation

Apart, `JUMP_IF` compares a register of the small machine with 0 and jumps. The
processor predicts this jump, and starts to read the next instruction early.

Together, there is no call left in `run`, and GCC 16.2 can afford a selection:
`cmove` on x86-64, `csel` on Arm64. Now the position of the next instruction depends
on the result of the comparison, so the processor cannot read it before that result
is there.

`whole/together.c` shows the effect of `-flto` in a listing. The measurement in
`measure/machine.sh` uses `-flto` itself.

The Rust version returns `None` on overflow. The Go version takes a CPU profile of
itself, which `go build -pgo` reads.

## Answer

The jump becomes a conditional move.
