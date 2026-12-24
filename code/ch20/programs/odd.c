/* Lines that are not quite as expected. */
#include <stdio.h>
#include <string.h>
long total_sscanf(const char *);
long total_strtol(const char *, const char *), total_digits(const char *, const char *);
long total_words(const char *, const char *);
int total_checked(const char *, const char *, long *);

int main(void)
{
    static const struct { const char *what, *text; } odd[] = {
        {"as expected", "1,7,500,2\n2,7,300,1\n3,7,900,1\n"},
        {"refund", "1,7,500,2\n2,7,-300,1\n3,7,900,1\n"},
        {"empty field", "1,7,500,2\n2,7,,1\n3,7,900,1\n"},
        {"space", "1,7,500,2\n2,7, 300,1\n3,7,900,1\n"},
        {"Windows", "1,7,500,2\r\n2,7,300,1\r\n3,7,900,1\r\n"},
    };
    printf("%-12s %7s %7s %7s %7s  %s\n", "", "sscanf", "strtol", "digits", "words", "checked");
    for (size_t i = 0; i < sizeof odd / sizeof *odd; i++) {
        char text[200] = {0};
        long total;
        strcpy(text, odd[i].text);
        const char *end = text + strlen(text);
        printf("%-12s %7ld %7ld %7ld %7ld  ", odd[i].what, total_sscanf(text), total_strtol(text, end),
               total_digits(text, end), total_words(text, end));
        if (total_checked(text, end, &total))
            printf("%ld\n", total);
        else
            printf("refused\n");
    }
}
