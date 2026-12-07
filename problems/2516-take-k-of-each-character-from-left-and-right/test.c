#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int takeCharacters(char *s, int k);

int main(void)
{
    char s1[] = "aabaaaacaabc";
    CHECK_EQ_INT(takeCharacters(s1, 2), 8);

    char s2[] = "a";
    CHECK_EQ_INT(takeCharacters(s2, 1), -1);

    char s3[] = "abc";
    CHECK_EQ_INT(takeCharacters(s3, 1), 3);

    char s4[] = "abcabc";
    CHECK_EQ_INT(takeCharacters(s4, 2), 6);

    char s5[] = "aabbcc";
    CHECK_EQ_INT(takeCharacters(s5, 1), 4);

    char s6[] = "abcba";
    CHECK_EQ_INT(takeCharacters(s6, 1), 3);

    char s7[] = "abc";
    CHECK_EQ_INT(takeCharacters(s7, 0), 0);

    char s8[] = "aab";
    CHECK_EQ_INT(takeCharacters(s8, 1), -1);

    puts("2516. Take K of Each Character From Left and Right: OK");
    return 0;
}
