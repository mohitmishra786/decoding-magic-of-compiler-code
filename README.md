# Decoding the Magic of Compilers: the code

The programs of the book *Decoding the Magic of Compilers: What optimising
compilers do to C, C++, Rust and Go*. Each example is one small function, the
assembly that GCC, Clang, rustc or Go makes of it, and a test.

This repository has the code only. The text of the book is not in it.

## Run the code

```sh
git clone https://github.com/mohitmishra786/decoding-magic-of-compiler-code.git
cd decoding-magic-of-compiler-code
make ch04                  # build and test the examples of chapter 4
make exercise CH=04 N=1    # test your answer to an exercise
```

This needs Python 3.11 or later, make, and GCC or Clang. Rust and Go are
needed for the examples in those languages. [code/README.md](code/README.md)
has the details, and [code/INDEX.md](code/INDEX.md) lists every example.

The listings come from GCC 16.2.0, Clang 23.1.8, rustc 1.100.1 and Go 1.26.12.
`make shell` opens a shell in a container that has these versions.

## What is where

| Path | Content |
|---|---|
| `code/ch01/` to `code/ch20/` | Examples, exercises, solutions and measurements of each chapter |
| `code/appendix/` | The programs of the appendix |
| `code/examples.toml` | The list from which the tests and the listings are made |
| `results/` | What the programs print, and the measurements with their machines |
| `tools/` | Scripts that test the code and make the listings |

## Mistakes

Please open an issue for a mistake in the code or in the book. If a listing on
your machine differs, include the compiler version and the command.

## Licence

MIT, for everything in this repository. See [LICENSE](LICENSE).
