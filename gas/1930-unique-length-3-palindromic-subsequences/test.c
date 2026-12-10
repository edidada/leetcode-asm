#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int countPalindromicSubsequence(char *s);

int main(void)
{
    CHECK_EQ_INT(countPalindromicSubsequence("aabaa"), 2);
    CHECK_EQ_INT(countPalindromicSubsequence("abc"), 0);
    CHECK_EQ_INT(countPalindromicSubsequence("aaaa"), 1);
    CHECK_EQ_INT(countPalindromicSubsequence("ababa"), 3);
    CHECK_EQ_INT(countPalindromicSubsequence("a"), 0);
    CHECK_EQ_INT(countPalindromicSubsequence("aba"), 1);
    CHECK_EQ_INT(countPalindromicSubsequence("bbcbaba"), 4);

    puts("1930. Unique Length-3 Palindromic Subsequences: OK");
    return 0;
}
