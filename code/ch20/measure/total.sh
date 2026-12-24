# All versions with both compilers, then one version with other options.
set -e
files="measure/total.c total/c/total.c words/c/words.c checked/c/checked.c"
rustc -O --crate-type=staticlib -C panic=abort -o rust.a total/rust/total.rs
for cc in gcc clang; do
    echo "$cc -O2"
    $cc -std=gnu17 -O2 -DRUST -o timed $files rust.a -lpthread -ldl -lm
    ./timed
done
for cc in gcc clang; do
    for more in "-O3" "-O3 -march=native" "-O3 -funroll-loops"; do
        echo "$cc $more"
        $cc -std=gnu17 $more -o timed $files
        ./timed digits
    done
done
echo "gcc -O2 with a profile"
gcc -std=gnu17 -O2 -fprofile-generate -o timed $files
./timed digits >/dev/null
gcc -std=gnu17 -O2 -fprofile-use -Wno-missing-profile -o timed $files
./timed digits
