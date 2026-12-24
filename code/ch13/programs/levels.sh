# Which optimizations does each level of GCC add?
list() { gcc "$1" -Q --help=optimizers | awk '$2 == "[enabled]" {print $1}' | sort; }
list -O1 > 1; list -O2 > 2; list -O3 > 3; list -Os > s
echo "-O1 enables $(wc -l < 1), -O2 $(wc -l < 2), -O3 $(wc -l < 3), -Os $(wc -l < s)"
echo; echo "added by -O3:"; comm -13 2 3
echo; echo "in -O2 and not in -Os:"; comm -23 2 s
echo; echo "with a value that changes from -O2 to -O3:"
gcc -O2 -Q --help=optimizers | grep '=' > 2v; gcc -O3 -Q --help=optimizers | grep '=' > 3v
diff 2v 3v | grep '^[<>]' | awk '{print $1, $2, $3}'
