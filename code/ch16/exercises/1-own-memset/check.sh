# Usage: sh check.sh DIRECTORY, where the directory holds string.c.
set -e
here=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d); trap 'rm -rf "$work"' EXIT
for cc in gcc clang; do
    $cc -std=gnu17 -O2 -Wall -Wextra -Werror -o "$work/test" "$here/test.c" "$1/string.c"
    timeout 5 "$work/test" || { echo "$cc: status $?, and 124 means that it did not end" >&2; exit 1; }
done
