# The recipe that many texts print. The profile is written and never read.
code="programs/train.c machine/c/machine.c machine/c/checked.c"
gcc -O2 -fprofile-generate -o train $code
./train
gcc -O2 -fprofile-use -o final $code
