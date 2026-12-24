# One row for each part of -ffast-math. The main program is always built without it.
cc=$1
code="sum/c/sum.c missing/c/missing.c zero/c/zero.c divide/c/divide.c programs/root.c"
gcc -std=gnu17 -O1 -w -c programs/parts.c
printf '%-27s %-5s %-5s %-5s %-5s %-4s %-4s %s\n' "$cc -O2" sum Kahan isnan -0+0 x/3 flag errno
row() { # name, options
    name=$1; shift
    rm -f sum.o missing.o zero.o divide.o root.o
    $cc -std=gnu17 -O2 -w "$@" -c $code
    gcc -o parts parts.o sum.o missing.o zero.o divide.o root.o -lm
    ./parts "$name"
}
row "no option"
for o in -fno-math-errno -ffinite-math-only -fno-signed-zeros -fno-trapping-math -freciprocal-math; do row $o $o; done
row "-fassociative-math and two" -fassociative-math -fno-signed-zeros -fno-trapping-math
row -ffast-math -ffast-math
