# Usage: sh check.sh DIRECTORY, where the directory holds count.c.
set -e
work=$(mktemp -d); trap 'rm -rf "$work"' EXIT
sed 's#/\*.*##; /^ \*/d' "$1/count.c" | grep -q volatile && { echo "volatile does not order threads" >&2; exit 1; }
for cc in gcc clang; do
    for level in -O0 -O2 -O3; do
        $cc -std=gnu17 $level -Wall -Wextra -Werror -pthread "$1/count.c" -o "$work/count"
        timeout 5 "$work/count" || { echo "$cc $level: status $?, and 124 means that it did not end" >&2; exit 1; }
    done
done
