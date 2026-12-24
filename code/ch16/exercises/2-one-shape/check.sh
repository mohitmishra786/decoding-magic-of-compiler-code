# Usage: sh check.sh DIRECTORY, where the directory holds crc.c.
set -e
here=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d); trap 'rm -rf "$work"' EXIT
grep -q '\[256\]' "$1/crc.c" && { echo "the table is the job of the compiler" >&2; exit 1; }
for cc in gcc clang; do
    $cc -std=c17 -O2 -Wall -Wextra -Werror -c "$1/crc.c" -o "$work/crc.o"
    $cc -std=c17 -o "$work/test" "$here/test.c" "$work/crc.o"
    "$work/test"
    size=$(size -A "$work/crc.o" | awk '/^\.rodata/ {s += $2} END {print s + 0}')
    [ "$size" -ge 512 ] || { echo "$cc: no table in the object file" >&2; exit 1; }
done
