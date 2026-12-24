# Time the loops of chapter 16 with one compiler: loops.sh gcc
set -e
flags="-std=gnu17 -O2"
case $1 in
gcc) keep="-fno-tree-loop-distribute-patterns" ;;
*) keep="-fno-builtin-memset" ;;
esac
$1 $flags -c idioms/c/idioms.c invariant/c/invariant.c crc/c/crc.c unroll/c/unroll.c measure/loops.c
$1 $flags $keep -Dclear=clear_loop -Dminus_ones=o1 -Dones=o2 -Dcopy=o3 -Dmove_down=o4 -Dlength=o5 \
    -c idioms/c/idioms.c -o loop.o
$1 -o timed idioms.o loop.o invariant.o crc.o unroll.o loops.o
./timed
for n in 1 2 4 8; do
    $1 $flags -DROUNDS=$n -c unroll/c/unroll.c -o unroll.o
    $1 -o timed idioms.o loop.o invariant.o crc.o unroll.o loops.o
    ./timed $n
done
