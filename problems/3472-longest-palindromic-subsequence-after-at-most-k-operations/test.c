#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int longestPalindromicSubsequence(char *s, int k);

int main(void)
{
    CHECK_EQ_INT(longestPalindromicSubsequence("abced", 2), 3);
    CHECK_EQ_INT(longestPalindromicSubsequence("aaazzz", 4), 6);
    CHECK_EQ_INT(longestPalindromicSubsequence("a", 1), 1);
    CHECK_EQ_INT(longestPalindromicSubsequence("ab", 1), 2);
    CHECK_EQ_INT(longestPalindromicSubsequence("abc", 1), 2);
    CHECK_EQ_INT(longestPalindromicSubsequence("abcd", 2), 3);
    CHECK_EQ_INT(longestPalindromicSubsequence("aaa", 1), 3);
    CHECK_EQ_INT(longestPalindromicSubsequence("zaz", 1), 3);

    puts("3472. Longest Palindromic Subsequence After at Most K Operations: OK");
    return 0;
}
