# Usage: sh check.sh DIRECTORY, where the directory holds build.sh.
set -e
here=$(cd "$(dirname "$0")" && pwd); answer=$(cd "$1" && pwd)
work=$(mktemp -d); trap 'rm -rf "$work"' EXIT; cd "$work"
wrong() { echo "$1" >&2; exit 1; }
cp "$here/score.c" "$answer/build.sh" .
mkdir bin; real=$(command -v gcc)
printf '#!/bin/sh\necho "$@" >> calls\nexec %s "$@" -Werror=missing-profile\n' "$real" > bin/gcc
chmod +x bin/gcc
PATH="$work/bin:$PATH" sh -e build.sh || wrong "the build stopped, see the message above"
grep -q -e -fprofile-use calls || wrong "no command uses a profile"
[ -x final ] || wrong "there is no ./final"
