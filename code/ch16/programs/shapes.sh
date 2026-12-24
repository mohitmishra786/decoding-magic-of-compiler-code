# Which spellings of a CRC loop do the compilers replace by a table?
# A table for one byte has 256 entries, so it needs at least 512 bytes of constants.
names='if/else ?: ^(?:) mask'
printf '%-12s%-10s%-10s%-10s%-10s\n' '' $names
for bits in 32 16; do
    for cc in "gcc -O2" "gcc -O3" "clang -O2" "clang -O3"; do
        line=$(printf '%-12s' "$cc")
        for shape in 1 2 3 4; do
            $cc -DBITS=$bits -DSHAPE=$shape -c shapes.c -o shape.o || exit 1
            size=$(size -A shape.o | awk '/^\.rodata/ {s += $2} END {print s + 0}')
            [ "$size" -ge 512 ] && word=table || word=bits
            line="$line$(printf '%-10s' $word)"
        done
        echo "$line, CRC-$bits" | sed 's/ *, CRC/  CRC/'
    done
done
