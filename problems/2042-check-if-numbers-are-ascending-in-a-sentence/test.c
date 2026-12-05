#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

bool areNumbersAscending(char *s);

int main(void)
{
    char s1[] = "1 box has 3 blue 4 red 6 green and 12 yellow marbles";
    CHECK(areNumbersAscending(s1) == true);

    char s2[] = "hello world 5 x 5";
    CHECK(areNumbersAscending(s2) == false);

    char s3[] = "sunset is at 7 51 pm overnight lows will be in the low 50 and 60 s";
    CHECK(areNumbersAscending(s3) == false);

    char s4[] = "4 5 11 26";
    CHECK(areNumbersAscending(s4) == true);

    char s5[] = "1 2";
    CHECK(areNumbersAscending(s5) == true);

    char s6[] = "10 9";
    CHECK(areNumbersAscending(s6) == false);

    puts("2042. Check if Numbers Are Ascending in a Sentence: OK");
    return 0;
}
