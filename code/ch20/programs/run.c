/* Call one version on a table: run sscanf 2000 */
#include "../lines.h"
#include <string.h>
long total_sscanf(const char *);
long total_strtol(const char *, const char *), total_digits(const char *, const char *);
long total_words(const char *, const char *);

int main(int argc, char **argv)
{
    if (argc < 3)
        return 2;
    size_t size;
    char *text = lines_make(atoi(argv[2]), 0, &size), *end = text + size;
    long total = !strcmp(argv[1], "sscanf") ? total_sscanf(text)
               : !strcmp(argv[1], "strtol") ? total_strtol(text, end)
               : !strcmp(argv[1], "digits") ? total_digits(text, end)
                                            : total_words(text, end);
    printf("%s lines, total %ld\n", argv[2], total);
    free(text);
}
