# Time the examples of chapter 17 with one compiler: branches.sh gcc
set -e
flags="-std=gnu17 -O2"
$1 $flags -o timed keep/c/keep.c days/c/days.c step/c/step.c measure/branches.c
./timed
