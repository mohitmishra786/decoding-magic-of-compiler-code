# Which options does each level of GCC switch on? Prints the differences.
for l in 0 1 2 3 s; do
    gcc -Q -O$l --help=optimizers | awk '/\[enabled\]/ {print $1}' | sort > O$l
done
added() { echo; echo "on at -O$2, off at -O$1:"; comm -13 O$1 O$2 | fmt -w 72; }
added 0 1
added 1 2
added 2 3
added 2 s
added s 2
