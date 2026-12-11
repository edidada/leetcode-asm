#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

char *greatestLetter(char *s);

int main(void)
{
    char a1[] = "lEeTcOdE";
    CHECK_STR_EQ(greatestLetter(a1), "E");

    char a2[] = "arRAzFif";
    CHECK_STR_EQ(greatestLetter(a2), "R");

    char a3[] = "AbCdEfGhIjK";
    CHECK_STR_EQ(greatestLetter(a3), "");

    char a4[] = "aAbBcC";
    CHECK_STR_EQ(greatestLetter(a4), "C");

    char a5[] = "aA";
    CHECK_STR_EQ(greatestLetter(a5), "A");

    char a6[] = "abcABC";
    CHECK_STR_EQ(greatestLetter(a6), "C");

    char a7[] = "zzZZ";
    CHECK_STR_EQ(greatestLetter(a7), "Z");

    puts("2309. Greatest English Letter in Upper and Lower Case: OK");
    return 0;
}
