# Ask the released Clang for its learned inliner.
printf 'static int f(int x) { return x * x; }\nint g(int x) { return f(x) + f(x + 1); }\n' > f.c
clang -O2 -mllvm -enable-ml-inliner=release -c f.c 2>&1 | head -3
echo "exit status ${PIPESTATUS[0]}"
clang -O2 -mllvm -enable-ml-inliner=development -c f.c 2>&1 | head -3
echo "exit status ${PIPESTATUS[0]}"
