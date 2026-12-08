#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

long long validSubstringCount(char *word1, char *word2);

int main(void)
{
    char a1[] = "bcca";
    char b1[] = "abc";
    CHECK_EQ_INT(validSubstringCount(a1, b1), 1);

    char a2[] = "abcabc";
    char b2[] = "abc";
    CHECK_EQ_INT(validSubstringCount(a2, b2), 10);

    char a3[] = "ab";
    char b3[] = "a";
    CHECK_EQ_INT(validSubstringCount(a3, b3), 2);

    char a4[] = "abc";
    char b4[] = "d";
    CHECK_EQ_INT(validSubstringCount(a4, b4), 0);

    char a5[] = "aaaa";
    char b5[] = "aa";
    CHECK_EQ_INT(validSubstringCount(a5, b5), 6);

    char a6[] = "abcabcabc";
    char b6[] = "abc";
    CHECK_EQ_INT(validSubstringCount(a6, b6), 28);

    char a7[] = "aabb";
    char b7[] = "ab";
    CHECK_EQ_INT(validSubstringCount(a7, b7), 4);

    puts("3297. Count Substrings That Can Be Rearranged to Contain a String I: OK");
    return 0;
}
