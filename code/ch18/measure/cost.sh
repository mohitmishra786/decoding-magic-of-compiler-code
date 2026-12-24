# The same loops with and without the assumptions about undefined behaviour.
set -e
one() { # name, command that writes loops.o
    name=$1; shift
    "$@"
    gcc -o timed cost.o loops.o -lpthread -ldl -lm
    ./timed "$name"
}
gcc -std=gnu17 -O2 -c measure/cost.c
for cc in gcc clang; do
    base="$cc -std=gnu17 -O2 -c measure/loops.c -o loops.o"
    one "$cc" $base
    one "$cc wrapv" $base -fwrapv
    one "$cc trap" $base -fsanitize=signed-integer-overflow -fsanitize-trap=undefined
done
rs="rustc -O --crate-type=staticlib -C panic=abort -o loops.o measure/loops.rs"
one "rustc" $rs
one "rustc checks" $rs -C overflow-checks=on
