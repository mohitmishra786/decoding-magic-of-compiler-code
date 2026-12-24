# Keep the lines of a race report that name the accesses, without addresses.
grep -iE 'warning|(read|write) (of|at)|#0 add|main.func|race\.go:|SUMMARY' \
    | sed -E 's/0x[0-9a-f]+/ADDRESS/g; s/goroutine [0-9]+/goroutine N/; s/ \(.*//' \
    | sed -E 's|/[^ ]*/||; s/ \+ADDRESS//' | awk '!seen[$0]++'
