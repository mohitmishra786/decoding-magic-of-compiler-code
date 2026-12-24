# Usage: sh check.sh DIRECTORY, where the directory holds smooth.c.
set -e
work=$(mktemp -d); trap 'rm -rf "$work"' EXIT
clang -O3 -mllvm -polly -Rpass-analysis=polly-scops -Rpass-missed=polly-detect \
    -c "$1/smooth.c" -o "$work/smooth.o" 2> "$work/log" || { cat "$work/log" >&2; exit 1; }
cat > "$work/test.c" <<'END'
#include <stdio.h>
enum { N = 256 };
int grid[N * N], out[N * N], row[N];
void smooth(void);
int main(void)
{
    for (int i = 0; i < N * N; i++)
        grid[i] = i * 37 % 1000;
    for (int i = 0; i < N; i++)
        row[i] = i * N;
    smooth();
    for (int i = 1; i < N - 1; i++)
        for (int j = 1; j < N - 1; j++)
            if (out[i * N + j] != grid[(i - 1) * N + j] + grid[(i + 1) * N + j])
                return printf("wrong at %d, %d\n", i, j), 1;
}
END
clang -O1 "$work/test.c" "$work/smooth.o" -o "$work/test"; "$work/test"
grep -q 'SCoP begins here' "$work/log" || { echo "Polly found nothing to work on:" >&2; cat "$work/log" >&2; exit 1; }
