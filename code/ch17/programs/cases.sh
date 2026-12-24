# From how many cases on does a compiler make a table of addresses?
# Dense: 0, 1, 2, ... Spread: 0, 10, 20, ...
body() { # the number of cases, the distance between them
    echo "int f(int op, int x) { switch (op) {"
    i=0
    while [ $i -lt $1 ]; do
        echo "case $((i * $2)): return w$i(x) + $i;"
        i=$((i + 1))
    done
    echo "} return x; }"
}
first() {
    n=2
    while [ $n -lt 40 ]; do
        { i=0; while [ $i -lt $n ]; do echo "int w$i(int);"; i=$((i + 1)); done; body $n $dist; } > t.c
        "$@" -S t.c -o t.s || exit 1
        grep -qE '\s(jmpq?\s+\*|br\s+x)' t.s && { echo $n; return; }
        n=$((n + 1))
    done
    echo "none up to 39"
}
for cc in "gcc -O2" "clang -O2" "gcc -Os" "clang -Os"; do
    dist=1; a=$(first $cc)
    dist=10; b=$(first $cc)
    dist=100; c=$(first $cc)
    echo "$cc: dense $a, every 10th number $b, every 100th $c"
done
