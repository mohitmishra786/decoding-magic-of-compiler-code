#include "../../common/bench.h"
#include "../lines.h"
long total_sscanf(const char *);
long total_strtol(const char *, const char *), total_digits(const char *, const char *);
long total_memchr(const char *, const char *), total_words(const char *, const char *);
long total_halves(const char *, const char *);
int total_checked(const char *, const char *, long *);
#ifdef RUST
int64_t total_rust(const char *, size_t);
#endif

static char *text;
static size_t size;
static volatile long sink;

static void t_sscanf(void *a) { (void)a; sink = total_sscanf(text); }
static void t_strtol(void *a) { (void)a; sink = total_strtol(text, text + size); }
static void t_digits(void *a) { (void)a; sink = total_digits(text, text + size); }
static void t_memchr(void *a) { (void)a; sink = total_memchr(text, text + size); }
static void t_words(void *a) { (void)a; sink = total_words(text, text + size); }
static void t_halves(void *a) { (void)a; sink = total_halves(text, text + size); }
static void t_checked(void *a)
{
    long total;
    (void)a;
    if (!total_checked(text, text + size, &total))
        exit(1);
    sink = total;
}
#ifdef RUST
static void t_rust(void *a) { (void)a; sink = total_rust(text, size); }
#endif
static void t_read(void *a) /* the whole file, from the cache of the system */
{
    static char buffer[1 << 20];
    FILE *f = fopen(a, "rb");
    if (!f || fread(buffer, 1, sizeof buffer, f) != size)
        exit(1);
    sink = buffer[size / 2];
    fclose(f);
}

static void table(int lines, int even)
{
    free(text);
    text = lines_make(lines, even, &size);
    printf("%d lines, %zu bytes%s\n", lines, size, even ? ", numbers of the same length" : "");
}

int main(int argc, char **argv)
{
    enum { LINES = 20000 };
    bench_header();
    if (argc > 1) { /* only the function that the options are tried on */
        table(LINES, 0);
        bench("digits", t_digits, NULL, LINES);
        return 0;
    }
    (void)argv;
    for (int lines = 200; lines <= LINES; lines *= 10) {
        table(lines, 0);
        bench("sscanf", t_sscanf, NULL, lines);
        bench("strtol", t_strtol, NULL, lines);
    }
    bench("digits", t_digits, NULL, LINES);
    bench("memchr", t_memchr, NULL, LINES);
    bench("words", t_words, NULL, LINES);
    bench("two halves", t_halves, NULL, LINES);
    bench("checked", t_checked, NULL, LINES);
#ifdef RUST
    bench("Rust", t_rust, NULL, LINES);
#endif
    FILE *f = fopen("table.txt", "wb");
    if (!f || fwrite(text, 1, size, f) != size || fclose(f))
        return 1;
    bench("read the file", t_read, "table.txt", LINES);
    table(LINES, 1);
    bench("strtol", t_strtol, NULL, LINES);
    bench("digits", t_digits, NULL, LINES);
    bench("memchr", t_memchr, NULL, LINES);
    bench("words", t_words, NULL, LINES);
    bench("two halves", t_halves, NULL, LINES);
}
