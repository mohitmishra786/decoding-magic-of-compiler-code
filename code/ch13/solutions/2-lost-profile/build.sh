# GCC 16.2 names the profile after the output file. The first build wrote
# train-score.gcda and the second looked for final-score.gcda. A warning says so.
# Here both builds compile to score.o, so both use score.gcda. The error option
# stops the build if the file is missing again.
#
# Common wrong answer: the same -o for both programs. It works, until somebody
# starts the training build in place of the final one.
set -e
gcc -O2 -fprofile-generate -c score.c
gcc -fprofile-generate -o train score.o
./train
gcc -O2 -fprofile-use -Werror=missing-profile -c score.c
gcc -o final score.o
