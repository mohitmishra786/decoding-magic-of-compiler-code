# Usage: sh check.sh DIRECTORY, where the directory holds stamp.c.
set -e
here=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d); trap 'rm -rf "$work"' EXIT
text() { size "$1" | awk 'NR == 2 {print $1}'; }
for cc in gcc clang; do
    $cc -std=c17 -O2 -Wall -Wextra -Werror -c "$here/stamp.c" -o "$work/old.o"
    $cc -std=c17 -O2 -Wall -Wextra -Werror -c "$1/stamp.c" -o "$work/new.o"
    $cc -std=c17 -Wall -o "$work/test" "$here/test.c" "$work/new.o"
    "$work/test"
    old=$(text "$work/old.o"); new=$(text "$work/new.o")
    echo "$cc: $new bytes, $old at the start"
    [ $((3 * new)) -le $((2 * old)) ] || { echo "$cc: not a third smaller yet" >&2; exit 1; }
done
