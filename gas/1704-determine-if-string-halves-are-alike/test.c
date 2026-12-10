#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

bool halvesAreAlike(char *s);

int main(void)
{
    char s1[] = "book";
    CHECK(halvesAreAlike(s1));

    char s2[] = "textbook";
    CHECK(!halvesAreAlike(s2));

    char s3[] = "MerryChristmas";
    CHECK(!halvesAreAlike(s3));

    char s4[] = "AbCdEfGh";
    CHECK(halvesAreAlike(s4));

    char s5[] = "aA";
    CHECK(halvesAreAlike(s5));

    char s6[] = "aAeE";
    CHECK(halvesAreAlike(s6));

    char s7[] = "aeXY";
    CHECK(!halvesAreAlike(s7));

    char s8[] = "Ua";
    CHECK(halvesAreAlike(s8));

    char s9[] = "Bb";
    CHECK(halvesAreAlike(s9));

    puts("1704. Determine if String Halves Are Alike: OK");
    return 0;
}
