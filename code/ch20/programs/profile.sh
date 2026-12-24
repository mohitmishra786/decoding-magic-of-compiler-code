# Which functions run the most instructions? profile.sh sscanf 2000
set -e
gcc -O2 -g -o run programs/run.c total/c/total.c words/c/words.c
valgrind -q --tool=callgrind --callgrind-out-file=calls.out \
    --toggle-collect="total_$1" ./run "$1" "$2"
callgrind_annotate calls.out | grep -E '^ *[0-9,]+ +\(' | grep -v PROGRAM |
    sed -E 's/^[^(]*\( *([0-9.]+%)\) +([^ ]*:)?([^ :]+).*/\1 \3/' | head -4
