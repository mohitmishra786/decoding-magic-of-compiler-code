# Four loops with each part of -ffast-math: parts.sh gcc
set -e
gcc -std=gnu17 -O2 -c measure/parts.c
row() {
    $cc -std=gnu17 -O3 "$@" -c sum/c/sum.c largest/c/largest.c divide/c/divide.c
    gcc -o timed parts.o sum.o largest.o divide.o -lm
    ./timed "$cc -O3 $*"
}
cc=$1
row
for o in -fno-math-errno -ffinite-math-only -fno-signed-zeros -fno-trapping-math -freciprocal-math; do row $o; done
row -ffinite-math-only -fno-signed-zeros
row -fassociative-math -fno-signed-zeros -fno-trapping-math
row -funsafe-math-optimizations
row -ffast-math
