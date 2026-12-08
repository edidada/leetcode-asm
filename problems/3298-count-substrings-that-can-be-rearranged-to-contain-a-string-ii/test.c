#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

long long validSubstringCount(char *word1, char *word2);

int main(void)
{
    char a1[] = "bcca";
    char b1[] = "abc";
    CHECK_EQ_INT(validSubstringCount(a1, b1), 1);

    char a2[] = "abcabcabcabc";
    char b2[] = "abc";
    CHECK_EQ_INT(validSubstringCount(a2, b2), 55);

    char a3[] = "aaabbb";
    char b3[] = "aabb";
    CHECK_EQ_INT(validSubstringCount(a3, b3), 4);

    char a4[] = "abc";
    char b4[] = "abc";
    CHECK_EQ_INT(validSubstringCount(a4, b4), 1);

    char a5[] = "zzzz";
    char b5[] = "z";
    CHECK_EQ_INT(validSubstringCount(a5, b5), 10);

    char a6[] = "ab";
    char b6[] = "c";
    CHECK_EQ_INT(validSubstringCount(a6, b6), 0);

    puts("3298. Count Substrings That Can Be Rearranged to Contain a String II: OK");
    return 0;
}
