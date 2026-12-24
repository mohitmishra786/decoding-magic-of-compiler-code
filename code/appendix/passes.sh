# Which passes does Clang run at each level? Names only, without settings.
: > x.c
for l in 1 2 3 s z; do
    clang -O$l -mllvm -print-pipeline-passes -c x.c |
        sed -E ':a; s/<[^<>]*>//g; ta' | tr '(),' '\n' | sed '/^$/d' > all$l
    sort -u all$l > O$l
    echo "-O$l: $(wc -l < all$l) steps, $(wc -l < O$l) different names"
done
added() { echo; echo "in -O$2, not in -O$1:"; comm -13 O$1 O$2 | fmt -w 72; }
added 1 2
added 2 3
echo
cmp O2 Os && cmp O2 Oz && echo "-Os and -Oz have the same names as -O2"
echo
echo "vector passes:"
for l in 1 2 3 s z; do
    echo "-O$l: $(clang -### -O$l -c x.c 2>&1 | tr ' ' '\n' | grep vectorize | tr -d '"' | tr '\n' ' ')" |
        sed 's/ *$//'
done
