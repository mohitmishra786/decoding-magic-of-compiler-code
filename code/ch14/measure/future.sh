# Time Polly and BOLT. Run in code/ch14, beside code/ch13.
set -e
c=tiles/c/multiply.c; m=measure/multiply.c; i=../ch13/machine/c
clang -std=gnu17 -O3 -march=native -o t $m $c && ./t "clang -O3"
clang -std=gnu17 -O3 -march=native -mllvm -polly -o t $m $c && ./t "clang -O3 -mllvm -polly"
gcc -std=gnu17 -O3 -march=native -o t $m $c && ./t "gcc -O3"
clang -std=gnu17 -O2 -Wl,--emit-relocs -fuse-ld=lld -o t measure/machine.c $i/machine.c $i/checked.c && ./t "interpreter, clang -O2"
llvm-bolt t -instrument -instrumentation-file="$PWD/fdata" -o t.inst >/dev/null 2>&1 && ./t.inst "instrumented"
llvm-bolt t -data=fdata -reorder-blocks=ext-tsp -reorder-functions=cdsort -split-functions -o t.bolt >/dev/null 2>&1 && ./t.bolt "interpreter, after BOLT"
