#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int percentageLetter(char *s, char letter);

int main(void)
{
    char a1[] = "foobar";
    CHECK_EQ_INT(percentageLetter(a1, 'o'), 33);

    char a2[] = "jjjj";
    CHECK_EQ_INT(percentageLetter(a2, 'k'), 0);

    char a3[] = "a";
    CHECK_EQ_INT(percentageLetter(a3, 'a'), 100);

    char a4[] = "abcdef";
    CHECK_EQ_INT(percentageLetter(a4, 'a'), 16);

    char a5[] = "zzzzzzzzzz";
    CHECK_EQ_INT(percentageLetter(a5, 'z'), 100);

    char a6[] = "abcdabcd";
    CHECK_EQ_INT(percentageLetter(a6, 'e'), 0);

    puts("2278. Percentage of Letter in String: OK");
    return 0;
}
