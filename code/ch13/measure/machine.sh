# Build the interpreter in many ways and time each. Run in code/ch13.
set -e
code="measure/machine.c machine/c/machine.c machine/c/checked.c"
train="programs/train.c machine/c/machine.c machine/c/checked.c"
time_c() { # name, compiler, flags...
    name=$1; shift
    "$@" -std=gnu17 -o timed $code
    ./timed "$name"
}
for flags in -O0 -O1 -O2 -O3 -Os "-O2 -march=native"; do
    time_c "gcc $flags" gcc $flags
    time_c "clang $flags" clang $flags
done
time_c "gcc -O2 -flto" gcc -O2 -flto
time_c "gcc -O2 -flto, jump" gcc -O2 -flto -fno-if-conversion
time_c "clang -O2 -flto" clang -O2 -flto -fuse-ld=lld

# GCC: one object file per source, so that the profiles keep their names.
profile_gcc() {
    rm -f ./*.gcda ./*.o
    for f in $train; do gcc -std=gnu17 $1 -fprofile-generate -c "$f"; done
    gcc $1 -fprofile-generate -o train train.o machine.o checked.o && ./train >/dev/null
    for f in $code; do [ "$f" = measure/machine.c ] || gcc -std=gnu17 $1 -fprofile-use -c "$f"; done
    gcc -std=gnu17 $1 -c measure/machine.c -o main.o
    gcc $1 -o timed main.o machine.o checked.o && ./timed "gcc $1, profile"
}
profile_gcc -O2
profile_gcc "-O2 -flto"

clang -std=gnu17 -O2 -fprofile-generate -o train $train && LLVM_PROFILE_FILE=raw ./train >/dev/null
llvm-profdata merge -o merged raw
time_c "clang -O2, profile" clang -O2 -fprofile-use=merged -Wno-profile-instr-unprofiled -Wno-profile-instr-out-of-date
time_c "clang -O2 -flto, profile" clang -O2 -flto -fuse-ld=lld -fprofile-use=merged -Wno-profile-instr-unprofiled -Wno-profile-instr-out-of-date

rustc -O -o timed measure/machine_main.rs && ./timed "rustc -O"
rustc -C opt-level=3 -C lto -C codegen-units=1 -o timed measure/machine_main.rs && ./timed "rustc, fat LTO"
rustc -O -C profile-generate=raw-rs -o train measure/machine_main.rs && ./train >/dev/null
llvm-profdata merge -o merged-rs raw-rs
rustc -O -C profile-use="$PWD/merged-rs" -o timed measure/machine_main.rs && ./timed "rustc -O, profile"

go build -o timed machine/go/main.go && ./timed -name "go"
./timed -profile cpu.pprof >/dev/null
go build -pgo=cpu.pprof -o timed machine/go/main.go && ./timed -name "go, profile"
