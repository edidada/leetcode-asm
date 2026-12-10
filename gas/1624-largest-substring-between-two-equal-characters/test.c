#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int maxLengthBetweenEqualCharacters(char *s);

int main(void)
{
    char s1[] = "aa";
    CHECK_EQ_INT(maxLengthBetweenEqualCharacters(s1), 0);

    char s2[] = "abca";
    CHECK_EQ_INT(maxLengthBetweenEqualCharacters(s2), 2);

    char s3[] = "cbzxy";
    CHECK_EQ_INT(maxLengthBetweenEqualCharacters(s3), -1);

    char s4[] = "cabbac";
    CHECK_EQ_INT(maxLengthBetweenEqualCharacters(s4), 4);

    char s5[] = "abcda";
    CHECK_EQ_INT(maxLengthBetweenEqualCharacters(s5), 3);

    char s6[] = "abab";
    CHECK_EQ_INT(maxLengthBetweenEqualCharacters(s6), 1);

    char s7[] = "a";
    CHECK_EQ_INT(maxLengthBetweenEqualCharacters(s7), -1);

    char s8[] = "mgntdygtxrvxjnwksqhxuxtrv";
    CHECK_EQ_INT(maxLengthBetweenEqualCharacters(s8), 18);

    puts("1624. Largest Substring Between Two Equal Characters: OK");
    return 0;
}
