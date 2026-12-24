# Usage: sh check.sh DIRECTORY, where the directory holds the three .flags files.
set -e
here=$(cd "$(dirname "$0")" && pwd); answer=$(cd "$1" && pwd)
work=$(mktemp -d); trap 'rm -rf "$work"' EXIT; cd "$work"
wrong() { echo "$1" >&2; exit 1; }
bytes() { size "$1" | awk 'NR == 2 {print $1}'; }
gcc -O2 -c "$here/small.c" -o usual.o
gcc $(cat "$answer/small.flags") -c "$here/small.c" -o small.o
[ "$(bytes small.o)" -lt "$(bytes usual.o)" ] || wrong "small: $(bytes small.o) bytes, and -O2 gives $(bytes usual.o)"
gcc small.o -o small && ./small || wrong "small: wrong result"

gcc -O0 "$here/exact.c" -o plain
gcc $(cat "$answer/exact.flags") "$here/exact.c" -o exact
[ "$(./exact)" = "$(./plain)" ] || wrong "exact: prints $(./exact), and -O0 prints $(./plain)"
objdump -d exact | grep -Eq 'paddd|add[[:space:]]+v' || wrong "exact: no vector addition"

gcc $(cat "$answer/fast.flags") "$here/fast.c" -o fast
./fast || wrong "fast: the error is too large"
objdump -d --disassemble=dot fast | grep -Eq 'mulps|fmadd[0-9]+ps|(fmla|fmul)[[:space:]]+v' || wrong "fast: dot() multiplies one pair at a time"
