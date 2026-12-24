# Reorder the interpreter of chapter 13 after it was linked.
i=../ch13/machine/c
code="../ch13/programs/train.c $i/machine.c $i/checked.c"
clang -std=gnu17 -O2 -Wl,--emit-relocs -fuse-ld=lld -o usual $code
llvm-bolt usual -instrument -instrumentation-file="$PWD/counts" \
    -o count > log
./count
llvm-bolt usual -data=counts -reorder-blocks=ext-tsp \
    -split-functions -dyno-stats -o best > log
./best
grep -E 'reordering modified|taken branches' log
