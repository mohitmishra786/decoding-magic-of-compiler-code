# Usage: sh check.sh DIRECTORY, where the directory holds choose.c.
set -e
here=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d); trap 'rm -rf "$work"' EXIT
for cc in gcc clang; do
    $cc -std=gnu17 -O2 -Wall -Wextra -Werror -c "$1/choose.c" -o "$work/choose.o"
    $cc -std=gnu17 -O1 -g -o "$work/test" "$here/test.c" "$work/choose.o"
    "$work/test"
    valgrind -q --error-exitcode=9 "$work/test" unset 2> "$work/log" ||
        { echo "$cc: the secret decides about a jump or an address" >&2; head -4 "$work/log" >&2; exit 1; }
done
