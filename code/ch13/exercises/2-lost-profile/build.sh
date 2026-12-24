# Exercise 2: this script should build ./final with a profile. It ends without
# an error, and the profile has no effect. Find out why, and repair it.
gcc -O2 -fprofile-generate -o train score.c
./train
gcc -O2 -fprofile-use -o final score.c
