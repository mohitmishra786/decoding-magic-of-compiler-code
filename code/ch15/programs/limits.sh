# How long may a function be until the compiler stops inlining it?
# mix has n steps, and twice calls it two times. Prints the largest n without a call.
step='x ^= x << 13; x ^= x >> 17; x ^= x << 5;'
steps() { i=0; while [ $i -lt $1 ]; do printf '%s ' "$step"; i=$((i + 1)); done; }
calls() { grep -cE '^\s+(callq?\s|(jmp|b|bl)\s+\S*mix)' "$1"; }
c_file() { # steps, words in front, the calls
    echo "$2 unsigned mix(unsigned x) { $(steps $1) return x; }"
    echo "unsigned use(unsigned x) { return $3; }"
}
largest() { # name, a function that compiles n steps into out.s
    n=0
    while [ $n -lt 128 ]; do
        $2 $((n + 1)) || exit 1
        [ "$(calls out.s)" -eq 0 ] || break
        n=$((n + 1))
    done
    [ $n -lt 128 ] || n="128 or more"
    echo "$1: $n"
}
two='mix(x) + mix(x + 1)'
gcc_2() { c_file $1 "" "$two" > t.c; gcc -O2 -S t.c -o out.s; }
gcc_3() { c_file $1 "" "$two" > t.c; gcc -O3 -S t.c -o out.s; }
gcc_s() { c_file $1 "" "$two" > t.c; gcc -Os -S t.c -o out.s; }
gcc_i() { c_file $1 "static inline" "$two" > t.c; gcc -O2 -S t.c -o out.s; }
gcc_1() { c_file $1 "static" "mix(x)" > t.c; gcc -O2 -S t.c -o out.s; }
clang_2() { c_file $1 "" "$two" > t.c; clang -O2 -S t.c -o out.s; }
clang_s() { c_file $1 "" "$two" > t.c; clang -Os -S t.c -o out.s; }
clang_i() { c_file $1 "static inline" "$two" > t.c; clang -O2 -S t.c -o out.s; }
rust_3() {
    { echo "pub fn mix(mut x: u32) -> u32 { $(steps $1) x }"
      echo "pub fn twice(x: u32) -> u32 { mix(x) ^ mix(x ^ 1) }"; } > t.rs
    rustc -O --crate-type=lib --emit=asm -C codegen-units=1 -o out.s t.rs
}
go_1() {
    { echo "package p"
      echo "func mix(x uint32) uint32 { $(steps $1) return x }"; } > t.go
    if go tool compile -m -o out.o t.go 2>&1 | grep -q 'can inline mix'
    then echo > out.s; else echo " call mix" > out.s; fi
}
largest "gcc -O2" gcc_2
largest "gcc -O2, static inline" gcc_i
largest "gcc -O3" gcc_3
largest "gcc -Os" gcc_s
largest "gcc -O2, static and one call" gcc_1
largest "clang -O2" clang_2
largest "clang -O2, static inline" clang_i
largest "clang -Os" clang_s
largest "rustc -O" rust_3
largest "go build" go_1
