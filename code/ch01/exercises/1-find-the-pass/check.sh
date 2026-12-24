#!/bin/sh
# Usage: check.sh DIR. Compare DIR/answer.txt with what the compiler reports.
set -eu
here=$(dirname "$0")
answer=$(tr -d ' \n' < "$1/answer.txt")
clang -O2 -S -o /dev/null "$here/dead.c" -mllvm -print-changed=quiet 2>&1 |
    awk -v answer="$answer" '
        function finish() { if (pass && had && !has && !found) found = pass; if (pass) had = has }
        /^\*\*\* IR/ { finish(); pass = $5; has = 0 }
        /store i32 1,/ { has = 1 }
        END {
            finish()
            if (!found) { print "no pass removed the store"; exit 2 }
            if (found != answer) { print "the store is not removed by " answer; exit 1 }
        }'
