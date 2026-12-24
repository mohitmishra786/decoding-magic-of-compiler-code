# Bytes of code in the interpreter, and what link-time optimization removes.
bytes() { size "$1" | awk 'NR == 2 {print $1}'; }
for cc in gcc clang; do
    for level in -O0 -O1 -O2 -O3 -Os; do
        $cc $level -c machine/c/machine.c -o machine.o
        echo "$cc $level: run() and its table take $(bytes machine.o) bytes"
    done
done
set -- programs/train.c machine/c/machine.c machine/c/checked.c
gcc -O2 -o plain "$@" && echo "gcc -O2: $(nm plain | grep -c ' T checked') checked functions in the program"
gcc -O2 -flto -o lto "$@" && echo "gcc -O2 -flto: $(nm lto | grep -c 'checked') checked functions in the program"
