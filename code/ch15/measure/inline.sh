# Time the examples of chapter 15 with one compiler: inline.sh gcc g++
set -e
flags="-O2 -std=gnu17"
$1 $flags -c power/c/power.c blend/c/blend.c sort/c/sort.c sites/c/sites.c measure/inline.c
$1 $flags -fno-tree-vectorize -fno-tree-slp-vectorize -Drow=row_scalar \
    -Drow_apart=row_apart_2 -Dblend_apart=blend_apart_2 -c blend/c/blend.c -o scalar.o
$2 -O2 -std=c++20 -c sort/cpp/sort.cc -o sort_cpp.o
$2 -o timed power.o blend.o scalar.o sort.o sort_cpp.o sites.o inline.o
./timed
