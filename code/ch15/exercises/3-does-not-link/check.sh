# Usage: sh check.sh DIRECTORY, where the directory holds half.h and half.c.
set -e
here=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d); trap 'rm -rf "$work"' EXIT
grep -q 'return x / 2' "$1/half.h" || { echo "keep the body in the header, for the optimiser" >&2; exit 1; }
for cc in gcc clang; do
    for level in -O0 -O2; do
        $cc -std=c17 $level -Wall -Wextra -Werror -I "$1" -o "$work/test" "$here/one.c" "$here/two.c" "$1/half.c"
        "$work/test" || { echo "$cc $level: half has two addresses" >&2; exit 1; }
    done
done
